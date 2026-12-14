// GMAppsFlyer on iOS: AppsFlyer iOS SDK 7.1.0 (AppsFlyerLib.xcframework, linked by the game's Xcode project).
// The contract (return values, one callback per call, listeners that get what arrived before they were set) is in
// spec.gmidl. Entry points run on GameMaker's thread; the SDK's delegates and completion blocks run on other queues,
// so shared state is guarded by @synchronized(self) and callbacks are called outside it (GMFunction::call only
// queues the call for the next frame).
//
// Links that open the game (universal links, URI schemes) reach the app delegate. GameMaker's runner does not hand
// those to extensions, so +load adds two methods to its delegate class (keeping and calling the runner's own ones):
//   application:continueUserActivity:restorationHandler:   application:openURL:options:
// A link that arrives before appsflyer_start is kept and handed to the SDK just before it starts.

#import "GMAppsFlyer_ios.h"
#import "core/GMExtUtils.h"

#import <UIKit/UIKit.h>
#import <objc/runtime.h>
#import <AppsFlyerLib/AppsFlyerLib.h>
#import <AppsFlyerLib/AppsFlyerLib-Swift.h>
#import <AppTrackingTransparency/AppTrackingTransparency.h>

#include <cmath>
#include <initializer_list>
#include <memory>
#include <optional>
#include <string>

using gm::wire::GMFunction;
using namespace gm_structs;

namespace
{
    constexpr const char* kExt = "GMAppsFlyer";
    constexpr const char* kVersion = "1.0.0";

    enum : std::int32_t {
        kOk = 0, kNotInitialized = -1, kNotSupported = -2, kInvalidArgument = -3, kAlreadyInitialized = -4,
        kNoActivity = -5, kBusy = -6, kStopped = -7, kSdkError = -100
    };
    constexpr std::int32_t kAttUnavailable = -1;

    // One appsflyer_start (see finish:with:)
    struct StartCall
    {
        GMFunction callback;
        bool queued = false;  // waits for the session to be ready
        bool asked = false;   // the SDK has it
        bool done = false;
    };

    // Links that arrived before the SDK could take them (see the file comment)
    NSMutableArray* g_pendingLinks = nil;   // NSURL or NSUserActivity
    BOOL g_linksForwarding = NO;            // true once appsflyer_start handed them over

    std::string toStd(NSString* s) { return s ? std::string(([s UTF8String] ? [s UTF8String] : "")) : std::string(); }

    NSString* toNS(std::string_view s)
    {
        NSString* r = [[NSString alloc] initWithBytes:s.data() length:s.size() encoding:NSUTF8StringEncoding];
        return r ? r : @"";
    }

    NSString* trimmed(std::string_view s)
    {
        return [toNS(s) stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    }

    NSString* option(const char* name)
    {
        return trimmed(gm::ExtUtils::GetExtensionOption(kExt, name));
    }

    NSArray<NSString*>* csv(std::string_view s)
    {
        NSMutableArray* out = [NSMutableArray array];
        for (NSString* p in [toNS(s) componentsSeparatedByString:@","])
        {
            NSString* t = [p stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
            if (t.length) [out addObject:t];
        }
        return out;
    }

    // JSON object text -> NSDictionary. "" -> empty dictionary. nil on bad JSON or a JSON value that is not an object.
    NSDictionary* parseObject(std::string_view s)
    {
        NSString* text = trimmed(s);
        if (!text.length) return @{};
        NSData* data = [text dataUsingEncoding:NSUTF8StringEncoding];
        id obj = [NSJSONSerialization JSONObjectWithData:data options:0 error:nil];
        return [obj isKindOfClass:[NSDictionary class]] ? obj : nil;
    }

    // Anything the SDK gives -> something NSJSONSerialization accepts
    id jsonSafe(id v)
    {
        if (v == nil || v == [NSNull null]) return [NSNull null];
        if ([v isKindOfClass:[NSString class]] || [v isKindOfClass:[NSNumber class]]) return v;
        if ([v isKindOfClass:[NSDictionary class]])
        {
            NSMutableDictionary* d = [NSMutableDictionary dictionary];
            [(NSDictionary*)v enumerateKeysAndObjectsUsingBlock:^(id k, id o, BOOL*) { d[[k description]] = jsonSafe(o); }];
            return d;
        }
        if ([v isKindOfClass:[NSArray class]])
        {
            NSMutableArray* a = [NSMutableArray array];
            for (id o in (NSArray*)v) [a addObject:jsonSafe(o)];
            return a;
        }
        if ([v isKindOfClass:[NSDate class]]) return @([(NSDate*)v timeIntervalSince1970]);
        { NSString* d = [v description]; return d ? d : @""; }
    }

    std::string toJson(NSDictionary* d)
    {
        if (!d) return "{}";
        NSData* data = [NSJSONSerialization dataWithJSONObject:jsonSafe(d) options:0 error:nil];
        if (!data) return "{}";
        return toStd([[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding]);
    }

    std::string str(id v)
    {
        if (v == nil || v == [NSNull null]) return "";
        return toStd([v description]);
    }

    NSNumber* consentValue(std::int32_t v) { return v == 1 ? @YES : (v == 0 ? @NO : nil); }

    std::int32_t attStatusNow()
    {
        if (@available(iOS 14, *)) return (std::int32_t)[ATTrackingManager trackingAuthorizationStatus];
        return kAttUnavailable;
    }

    void forwardLink(id link)
    {
        AppsFlyerLib* af = [AppsFlyerLib shared];
        if ([link isKindOfClass:[NSUserActivity class]])
            [af continueUserActivity:link restorationHandler:nil];
        else if ([link isKindOfClass:[NSURL class]])
            [af handleOpenUrl:link options:@{}];
    }

    // Called on the main thread by the app delegate methods added in +load
    void takeLink(id link)
    {
        if (!link) return;
        BOOL now = NO;
        @synchronized([GMAppsFlyer class])
        {
            if (g_linksForwarding) now = YES;
            else
            {
                if (!g_pendingLinks) g_pendingLinks = [[NSMutableArray alloc] init];
                if (g_pendingLinks.count < 16) [g_pendingLinks addObject:link];
            }
        }
        if (now) forwardLink(link);
    }

    void forwardPendingLinks()
    {
        NSMutableArray* links = [[NSMutableArray alloc] init];
        @synchronized([GMAppsFlyer class])
        {
            g_linksForwarding = YES;
            if (g_pendingLinks)
            {
                [links addObjectsFromArray:g_pendingLinks];
                [g_pendingLinks removeAllObjects];
            }
        }
        for (id l in links) forwardLink(l);
    }

    // Puts `replacement` on the app delegate class; the original implementation (if any) is kept in *original.
    void hookDelegate(Class cls, SEL selector, IMP replacement, IMP* original, const char* types)
    {
        Method m = class_getInstanceMethod(cls, selector);
        if (m)
        {
            *original = method_getImplementation(m);
            method_setImplementation(m, replacement);
        }
        else
        {
            *original = nullptr;
            class_addMethod(cls, selector, replacement, types);
        }
    }

    IMP g_origContinue = nullptr;
    IMP g_origOpenURL = nullptr;

    BOOL hookedContinue(id self, SEL cmd, UIApplication* app, NSUserActivity* activity, void (^handler)(NSArray*))
    {
        BOOL handled = NO;
        if (g_origContinue)
            handled = ((BOOL (*)(id, SEL, UIApplication*, NSUserActivity*, void (^)(NSArray*)))(void (*)(void))g_origContinue)(self, cmd, app, activity, handler);
        if ([activity.activityType isEqualToString:NSUserActivityTypeBrowsingWeb])
        {
            takeLink(activity);
            handled = YES;
        }
        return handled;
    }

    BOOL hookedOpenURL(id self, SEL cmd, UIApplication* app, NSURL* url, NSDictionary* options)
    {
        BOOL handled = NO;
        if (g_origOpenURL)
            handled = ((BOOL (*)(id, SEL, UIApplication*, NSURL*, NSDictionary*))(void (*)(void))g_origOpenURL)(self, cmd, app, url, options);
        takeLink(url);
        return handled || url != nil;
    }
}

@interface GMAppsFlyer () <AppsFlyerLibDelegate, AppsFlyerDeepLinkDelegate>
@end

@implementation GMAppsFlyer
{
    std::string _lastError;
    BOOL _initialized;
    BOOL _started;
    std::shared_ptr<StartCall> _pendingStart;  // a start whose answer is still to come
    // The SDK's session: a new one each time the game comes to the front (onSessionReady). It takes one start; the
    // extension answers another one in the same session itself (on Android the SDK drops it without an answer).
    int _session;                              // 0 = not ready yet
    BOOL _sessionAsked;                        // the SDK got this session's start
    std::optional<AppsFlyerRequestResult> _sessionResult;  // and its answer
    BOOL _attPending;
    double _attWaitSeconds;

    GMFunction _conversionListener;
    GMFunction _deepLinkListener;
    std::optional<AppsFlyerConversionData> _pendingConversion;
    std::optional<AppsFlyerDeepLinkData> _pendingDeepLink;
}

+ (void)load
{
    Class cls = NSClassFromString(@"iPad_RunnerAppDelegate");
    if (!cls) return;
    hookDelegate(cls, @selector(application:continueUserActivity:restorationHandler:), (IMP)(void (*)(void))hookedContinue,
                 &g_origContinue, "B@:@@@?");
    hookDelegate(cls, @selector(application:openURL:options:), (IMP)(void (*)(void))hookedOpenURL, &g_origOpenURL, "B@:@@@");
}

// ------------------------------------------------------------------------------------------------------------ helpers

- (std::int32_t)fail:(std::int32_t)code message:(NSString*)message
{
    @synchronized(self) { _lastError = toStd(message); }
    NSLog(@"GMAppsFlyer: %@", message);
    return code;
}

- (std::int32_t)needInit:(NSString*)what
{
    if (!_initialized) return [self fail:kNotInitialized message:[what stringByAppendingString:@": call appsflyer_init first"]];
    return kOk;
}

- (std::int32_t)guarded:(NSString*)what body:(void (^)(void))body
{
    @try
    {
        body();
        return kOk;
    }
    @catch (NSException* e)
    {
        return [self fail:kSdkError message:[NSString stringWithFormat:@"%@: %@", what, (e.reason ? e.reason : e.name)]];
    }
}

- (AppsFlyerRequestResult)requestFail:(std::int32_t)code
{
    std::string msg;
    @synchronized(self) { msg = _lastError; }
    return AppsFlyerRequestResult{ false, code, msg };
}

// ------------------------------------------------------------------------------------------------------------ info

- (bool)appsflyer_is_supported { return true; }

- (std::string)appsflyer_get_version
{
    return std::string("GMAppsFlyer ") + kVersion + " / ios " + [self appsflyer_get_sdk_version];
}

- (std::string)appsflyer_get_sdk_version { return toStd([[AppsFlyerLib shared] getSdkVersion]); }

- (std::string)appsflyer_get_last_error { @synchronized(self) { return _lastError; } }

- (std::int32_t)appsflyer_set_debug:(bool)enabled
{
    return [self guarded:@"appsflyer_set_debug" body:^{ [AppsFlyerLib shared].isDebug = enabled; }];
}

// ------------------------------------------------------------------------------------------------------------ listeners

- (std::int32_t)appsflyer_set_conversion_data_listener:(GMFunction)callback
{
    std::optional<AppsFlyerConversionData> pending;
    @synchronized(self)
    {
        _conversionListener = callback;
        pending.swap(_pendingConversion);
    }
    if (pending && callback) callback.call(*pending);
    return kOk;
}

- (std::int32_t)appsflyer_set_deep_link_listener:(GMFunction)callback
{
    std::optional<AppsFlyerDeepLinkData> pending;
    @synchronized(self)
    {
        _deepLinkListener = callback;
        pending.swap(_pendingDeepLink);
    }
    if (pending && callback) callback.call(*pending);
    return kOk;
}

- (void)deliverConversion:(const AppsFlyerConversionData&)data
{
    GMFunction cb;
    @synchronized(self)
    {
        cb = _conversionListener;
        if (!cb) _pendingConversion = data;
    }
    if (cb) cb.call(data);
}

- (void)deliverDeepLink:(const AppsFlyerDeepLinkData&)data
{
    GMFunction cb;
    @synchronized(self)
    {
        cb = _deepLinkListener;
        if (!cb) _pendingDeepLink = data;
    }
    if (cb) cb.call(data);
}

// AppsFlyerLibDelegate
- (void)onConversionDataSuccess:(NSDictionary*)info
{
    id first = info[@"is_first_launch"];
    bool isFirst = [first respondsToSelector:@selector(boolValue)] ? [first boolValue] : false;
    [self deliverConversion:AppsFlyerConversionData{ true, "", isFirst, str(info[@"af_status"]),
                                                      str(info[@"media_source"]), str(info[@"campaign"]), toJson(info) }];
}

- (void)onConversionDataFail:(NSError*)error
{
    [self deliverConversion:AppsFlyerConversionData{ false, toStd(error.localizedDescription), false, "", "", "", "{}" }];
}

// AppsFlyerDeepLinkDelegate
- (void)didResolveDeepLink:(AppsFlyerDeepLinkResult*)result
{
    AppsFlyerDeepLinkData d{};
    d.data_json = "{}";
    switch (result.status)
    {
        case AFSDKDeepLinkResultStatusFound: d.status = 1; break;
        case AFSDKDeepLinkResultStatusFailure:
            d.status = 2;
            d.error_message = result.error ? toStd(result.error.localizedDescription) : "error";
            break;
        default: d.status = 0; break;
    }
    AppsFlyerDeepLink* dl = result.deepLink;
    if (d.status == 1 && dl)
    {
        d.is_deferred = dl.isDeferred;
        d.deep_link_value = toStd(dl.deeplinkValue);
        d.media_source = toStd(dl.mediaSource);
        d.campaign = toStd(dl.campaign);
        d.campaign_id = toStd(dl.campaignId);
        d.match_type = toStd(dl.matchType);
        d.af_sub1 = toStd(dl.afSub1);
        d.af_sub2 = toStd(dl.afSub2);
        d.af_sub3 = toStd(dl.afSub3);
        d.af_sub4 = toStd(dl.afSub4);
        d.af_sub5 = toStd(dl.afSub5);
        d.data_json = toJson(dl.clickEvent);
    }
    [self deliverDeepLink:d];
}

// ------------------------------------------------------------------------------------------------------------ settings

- (std::int32_t)appsflyer_set_deep_link_timeout:(double)milliseconds
{
    if (!(milliseconds >= 0)) return [self fail:kInvalidArgument message:@"appsflyer_set_deep_link_timeout: milliseconds must be >= 0"];
    return [self guarded:@"appsflyer_set_deep_link_timeout" body:^{ [AppsFlyerLib shared].deepLinkTimeout = (NSUInteger)milliseconds; }];
}

- (std::int32_t)appsflyer_set_one_link_custom_domains:(std::string_view)domains
{
    NSArray* list = csv(domains);
    return [self guarded:@"appsflyer_set_one_link_custom_domains" body:^{ [AppsFlyerLib shared].oneLinkCustomDomains = list; }];
}

- (std::int32_t)appsflyer_set_resolve_deep_link_urls:(std::string_view)domains
{
    NSArray* list = csv(domains);
    return [self guarded:@"appsflyer_set_resolve_deep_link_urls" body:^{ [AppsFlyerLib shared].resolveDeepLinkURLs = list; }];
}

- (std::int32_t)appsflyer_set_customer_user_id:(std::string_view)user_id
{
    NSString* uid = trimmed(user_id);
    return [self guarded:@"appsflyer_set_customer_user_id" body:^{ [AppsFlyerLib shared].customerUserID = uid.length ? uid : nil; }];
}

- (std::int32_t)appsflyer_set_currency_code:(std::string_view)currency
{
    NSString* c = trimmed(currency);
    if (!c.length) return [self fail:kInvalidArgument message:@"appsflyer_set_currency_code: empty currency"];
    return [self guarded:@"appsflyer_set_currency_code" body:^{ [AppsFlyerLib shared].currencyCode = c; }];
}

- (std::int32_t)appsflyer_set_additional_data:(std::string_view)data_json
{
    NSDictionary* d = parseObject(data_json);
    if (!d) return [self fail:kInvalidArgument message:@"appsflyer_set_additional_data: not a JSON object"];
    return [self guarded:@"appsflyer_set_additional_data" body:^{ [AppsFlyerLib shared].customData = d.count ? d : nil; }];
}

- (std::int32_t)appsflyer_set_sharing_filter_for_partners:(std::string_view)partners
{
    NSArray* list = csv(partners);
    return [self guarded:@"appsflyer_set_sharing_filter_for_partners" body:^{
        [[AppsFlyerLib shared] setSharingFilterForPartners:list.count ? list : nil];
    }];
}

- (std::int32_t)appsflyer_set_min_time_between_sessions:(std::int32_t)seconds
{
    if (seconds < 0) return [self fail:kInvalidArgument message:@"appsflyer_set_min_time_between_sessions: seconds must be >= 0"];
    return [self guarded:@"appsflyer_set_min_time_between_sessions" body:^{ [AppsFlyerLib shared].minTimeBetweenSessions = (NSUInteger)seconds; }];
}

- (std::int32_t)appsflyer_set_disable_advertising_identifiers:(bool)disabled
{
    return [self guarded:@"appsflyer_set_disable_advertising_identifiers" body:^{ [AppsFlyerLib shared].disableAdvertisingIdentifier = disabled; }];
}

// ------------------------------------------------------------------------------------------------------------ consent

- (std::int32_t)appsflyer_set_consent:(std::int32_t)subject_to_gdpr data_usage:(std::int32_t)data_usage ads_personalization:(std::int32_t)ads_personalization ad_storage:(std::int32_t)ad_storage
{
    for (std::int32_t v : { subject_to_gdpr, data_usage, ads_personalization, ad_storage })
        if (v < -1 || v > 1) return [self fail:kInvalidArgument message:@"appsflyer_set_consent: values are AppsFlyerConsentValue (-1, 0, 1)"];
    return [self guarded:@"appsflyer_set_consent" body:^{
        AppsFlyerConsent* c = [[AppsFlyerConsent alloc] initWithIsUserSubjectToGDPR:consentValue(subject_to_gdpr)
                                                             hasConsentForDataUsage:consentValue(data_usage)
                                                    hasConsentForAdsPersonalization:consentValue(ads_personalization)
                                                             hasConsentForAdStorage:consentValue(ad_storage)];
        [[AppsFlyerLib shared] setConsentData:c];
    }];
}

- (std::int32_t)appsflyer_enable_tcf_data_collection:(bool)enabled
{
    return [self guarded:@"appsflyer_enable_tcf_data_collection" body:^{ [[AppsFlyerLib shared] enableTCFDataCollection:enabled]; }];
}

- (std::int32_t)appsflyer_anonymize_user:(bool)enabled
{
    return [self guarded:@"appsflyer_anonymize_user" body:^{ [AppsFlyerLib shared].anonymizeUser = enabled; }];
}

- (std::int32_t)appsflyer_stop:(bool)stopped
{
    std::int32_t r = [self needInit:@"appsflyer_stop"];
    if (r != kOk) return r;
    r = [self guarded:@"appsflyer_stop" body:^{ [AppsFlyerLib shared].isStopped = stopped; }];
    if (r != kOk) return r;
    std::shared_ptr<StartCall> waiting;
    @synchronized(self)
    {
        if (!stopped) _started = NO;
        waiting = _pendingStart;
    }
    // a start that was still waiting is over: the stopped SDK may never answer it
    if (stopped && waiting) [self finish:waiting with:AppsFlyerRequestResult{ false, kStopped, "appsflyer_start: appsflyer_stop(true) was called" }];
    return r;
}

- (bool)appsflyer_is_stopped { return _initialized && [AppsFlyerLib shared].isStopped; }

// ------------------------------------------------------------------------------------------------------------ ATT / SKAN

- (std::int32_t)appsflyer_get_tracking_authorization_status { return attStatusNow(); }

- (std::int32_t)appsflyer_request_tracking_authorization:(GMFunction)callback
{
    if (@available(iOS 14, *))
    {
        @synchronized(self)
        {
            if (_attPending)
            {
                _lastError = "appsflyer_request_tracking_authorization: the prompt is already showing";
                if (callback) callback.call((double)attStatusNow());
                return kBusy;
            }
            _attPending = YES;
        }
        GMFunction cb = callback;
        // The prompt only shows while the app is active; the runner is, when GML calls this.
        dispatch_async(dispatch_get_main_queue(), ^{
            [ATTrackingManager requestTrackingAuthorizationWithCompletionHandler:^(ATTrackingManagerAuthorizationStatus status) {
                @synchronized(self) { self->_attPending = NO; }
                if (cb) cb.call((double)status);
            }];
        });
        return kOk;
    }
    if (callback) callback.call((double)kAttUnavailable);
    return [self fail:kNotSupported message:@"appsflyer_request_tracking_authorization: needs iOS 14"];
}

- (std::int32_t)appsflyer_set_att_wait_timeout:(double)seconds
{
    if (!(seconds >= 0)) return [self fail:kInvalidArgument message:@"appsflyer_set_att_wait_timeout: seconds must be >= 0"];
    @synchronized(self) { _attWaitSeconds = seconds; }
    return kOk;
}

- (std::int32_t)appsflyer_set_disable_skadnetwork:(bool)disabled
{
    return [self guarded:@"appsflyer_set_disable_skadnetwork" body:^{ [AppsFlyerLib shared].disableSKAdNetwork = disabled; }];
}

// ------------------------------------------------------------------------------------------------------------ start

- (std::int32_t)appsflyer_init:(std::string_view)dev_key app_id:(std::string_view)app_id
{
    if (_initialized) return [self fail:kAlreadyInitialized message:@"appsflyer_init: already initialized"];
    NSString* key = trimmed(dev_key);
    if (!key.length) key = option("DevKey");
    NSString* appId = trimmed(app_id);
    if (!appId.length) appId = option("iOSAppId");
    if ([appId hasPrefix:@"id"]) appId = [appId substringFromIndex:2];
    if (!key.length) return [self fail:kInvalidArgument message:@"appsflyer_init: no dev key (argument and extension option DevKey are empty)"];
    if (!appId.length) return [self fail:kInvalidArgument message:@"appsflyer_init: no Apple app id (argument and extension option iOSAppId are empty)"];
    std::int32_t r = [self guarded:@"appsflyer_init" body:^{
        AppsFlyerLib* af = [AppsFlyerLib shared];
        af.delegate = self;
        af.deepLinkDelegate = self;
        [af initWithDevKey:key appleAppId:appId];
        // SDK 7: start sends nothing reliable before this block ran (once each time the game comes to the front)
        [af registerSessionReadyListener:^{ [self onSessionReady]; }];
    }];
    if (r == kOk) _initialized = YES;
    return r;
}

- (bool)appsflyer_is_initialized { return _initialized; }

// Ends a start: its callback runs exactly once, whoever ends it (the SDK's answer, an error, appsflyer_stop)
- (void)finish:(std::shared_ptr<StartCall>)call with:(AppsFlyerRequestResult)result
{
    @synchronized(self)
    {
        if (call->done) return;
        call->done = true;
        if (_pendingStart == call) _pendingStart.reset();
    }
    if (call->callback) call->callback.call(result);
}

- (void)startNow:(std::shared_ptr<StartCall>)call
{
    std::optional<AppsFlyerRequestResult> repeated;
    int mySession = 0;
    @synchronized(self)
    {
        mySession = _session;
        if (_sessionAsked)
            repeated = _sessionResult ? *_sessionResult
                                      : AppsFlyerRequestResult{ false, kBusy, "appsflyer_start: AppsFlyer has not answered this session's start yet" };
        _sessionAsked = YES;
        call->asked = true;
    }
    if (repeated)
    {
        [self finish:call with:*repeated];
        return;
    }
    forwardPendingLinks();
    [[AppsFlyerLib shared] startWithCompletionHandler:^(NSDictionary<NSString*, id>* __unused dictionary, NSError* error) {
        AppsFlyerRequestResult result = error ? AppsFlyerRequestResult{ false, (std::int32_t)error.code, toStd(error.localizedDescription) }
                                              : AppsFlyerRequestResult{ true, 0, "" };
        @synchronized(self) { if (self->_session == mySession) self->_sessionResult = result; }
        [self finish:call with:result];
    }];
}

// Waits on the main queue while the ATT status is NotDetermined, up to `remaining` seconds, then starts.
- (void)startAfterAtt:(std::shared_ptr<StartCall>)call remaining:(double)remaining
{
    if (call->done) return;  // appsflyer_stop(true) ended it
    if (remaining > 0 && attStatusNow() == 0)
    {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.25 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [self startAfterAtt:call remaining:remaining - 0.25];
        });
        return;
    }
    @try { [self startNow:call]; }
    @catch (NSException* e)
    {
        std::int32_t code = [self fail:kSdkError message:[NSString stringWithFormat:@"appsflyer_start: %@", e.reason]];
        [self finish:call with:[self requestFail:code]];
    }
}

// Main queue, once each time the game comes to the front. The SDK never starts a session by itself: run the start
// that waited for this, or, when the game already started AppsFlyer, start the new session.
- (void)onSessionReady
{
    std::shared_ptr<StartCall> call;
    double wait = 0;
    @synchronized(self)
    {
        _session++;
        _sessionAsked = NO;
        _sessionResult.reset();
        if (!_started || [AppsFlyerLib shared].isStopped) return;
        if (_pendingStart && _pendingStart->queued) wait = _attWaitSeconds;
        else if (_pendingStart && !_pendingStart->asked) return;  // still waiting for the ATT answer: it starts this session
        else _pendingStart = std::make_shared<StartCall>();
        call = _pendingStart;
        call->queued = false;
    }
    [self startAfterAtt:call remaining:wait];
}

- (std::int32_t)appsflyer_start:(GMFunction)callback
{
    std::int32_t r = [self needInit:@"appsflyer_start"];
    if (r == kOk && [self appsflyer_is_stopped]) r = [self fail:kStopped message:@"appsflyer_start: appsflyer_stop(true) is on"];
    if (r != kOk)
    {
        if (callback) callback.call([self requestFail:r]);
        return r;
    }
    auto call = std::make_shared<StartCall>();
    call->callback = callback;
    double wait = 0;
    bool busy = false;
    @synchronized(self)
    {
        busy = _pendingStart != nullptr;
        if (!busy) { _pendingStart = call; _started = YES; }
        wait = _attWaitSeconds;
    }
    if (busy)
    {
        r = [self fail:kBusy message:@"appsflyer_start: a start is still running"];
        if (callback) callback.call([self requestFail:r]);
        return r;
    }
    dispatch_async(dispatch_get_main_queue(), ^{
        // the session-ready block runs on this queue too, so it cannot slip in between the check and the queueing
        bool ready = false;
        @synchronized(self) { ready = self->_session > 0; call->queued = !ready; }
        if (ready) [self startAfterAtt:call remaining:wait];
    });
    return kOk;
}

- (bool)appsflyer_is_started { @synchronized(self) { return _started; } }

- (std::string)appsflyer_get_appsflyer_id
{
    if (!_initialized) return "";
    return toStd([[AppsFlyerLib shared] getAppsFlyerUID]);
}

// ------------------------------------------------------------------------------------------------------------ events

- (std::int32_t)logEvent:(NSString*)what name:(std::string_view)name values:(NSDictionary*)values callback:(const GMFunction*)callback
{
    std::int32_t r = [self needInit:what];
    NSString* n = trimmed(name);
    if (r == kOk && !n.length) r = [self fail:kInvalidArgument message:[what stringByAppendingString:@": empty event name"]];
    if (r == kOk && !values) r = [self fail:kInvalidArgument message:[what stringByAppendingString:@": values_json is not a JSON object"]];
    if (r == kOk && [self appsflyer_is_stopped]) r = [self fail:kStopped message:[what stringByAppendingString:@": appsflyer_stop(true) is on"]];
    GMFunction cb = callback ? *callback : GMFunction();
    if (r != kOk)
    {
        if (cb) cb.call([self requestFail:r]);
        return r;
    }
    r = [self guarded:what body:^{
        if (!cb)
        {
            [[AppsFlyerLib shared] logEvent:n withValues:values.count ? values : nil];
            return;
        }
        [[AppsFlyerLib shared] logEventWithEventName:n eventValues:values.count ? values : nil
                                   completionHandler:^(NSDictionary<NSString*, id>* __unused dictionary, NSError* error) {
            if (error) cb.call(AppsFlyerRequestResult{ false, (std::int32_t)error.code, toStd(error.localizedDescription) });
            else cb.call(AppsFlyerRequestResult{ true, 0, "" });
        }];
    }];
    if (r != kOk && cb) cb.call([self requestFail:r]);
    return r;
}

- (std::int32_t)appsflyer_log_event:(std::string_view)name values_json:(std::string_view)values_json
{
    return [self logEvent:@"appsflyer_log_event" name:name values:parseObject(values_json) callback:nullptr];
}

- (std::int32_t)appsflyer_log_event_ex:(std::string_view)name values_json:(std::string_view)values_json callback:(GMFunction)callback
{
    return [self logEvent:@"appsflyer_log_event_ex" name:name values:parseObject(values_json) callback:&callback];
}

- (std::int32_t)appsflyer_log_revenue_event:(std::string_view)name revenue:(double)revenue currency:(std::string_view)currency values_json:(std::string_view)values_json
{
    NSString* c = trimmed(currency);
    if (!c.length) return [self fail:kInvalidArgument message:@"appsflyer_log_revenue_event: empty currency"];
    if (!std::isfinite(revenue)) return [self fail:kInvalidArgument message:@"appsflyer_log_revenue_event: revenue is not a number"];
    NSDictionary* parsed = parseObject(values_json);
    NSMutableDictionary* values = nil;
    if (parsed)
    {
        values = [NSMutableDictionary dictionaryWithDictionary:parsed];
        values[AFEventParamRevenue] = @(revenue);
        values[AFEventParamCurrency] = c;
    }
    return [self logEvent:@"appsflyer_log_revenue_event" name:name values:values callback:nullptr];
}

- (std::int32_t)appsflyer_log_ad_revenue:(std::string_view)monetization_network mediation_network:(std::int32_t)mediation_network currency:(std::string_view)currency revenue:(double)revenue extra_json:(std::string_view)extra_json
{
    NSString* what = @"appsflyer_log_ad_revenue";
    std::int32_t r = [self needInit:what];
    if (r != kOk) return r;
    if (mediation_network < 1 || mediation_network > 16)
        return [self fail:kInvalidArgument message:@"appsflyer_log_ad_revenue: mediation_network is not an AppsFlyerMediationNetwork"];
    NSString* network = trimmed(monetization_network);
    NSString* c = trimmed(currency);
    if (!network.length) return [self fail:kInvalidArgument message:@"appsflyer_log_ad_revenue: empty monetization_network"];
    if (!c.length) return [self fail:kInvalidArgument message:@"appsflyer_log_ad_revenue: empty currency"];
    if (!std::isfinite(revenue)) return [self fail:kInvalidArgument message:@"appsflyer_log_ad_revenue: revenue is not a number"];
    NSDictionary* extra = parseObject(extra_json);
    if (!extra) return [self fail:kInvalidArgument message:@"appsflyer_log_ad_revenue: extra_json is not a JSON object"];
    if ([self appsflyer_is_stopped]) return [self fail:kStopped message:@"appsflyer_log_ad_revenue: appsflyer_stop(true) is on"];
    return [self guarded:what body:^{
        AFAdRevenueData* data = [[AFAdRevenueData alloc] initWithMonetizationNetwork:network
                                                                    mediationNetwork:(AppsFlyerAdRevenueMediationNetworkType)mediation_network
                                                                 currencyIso4217Code:c
                                                                        eventRevenue:@(revenue)];
        [[AppsFlyerLib shared] logAdRevenue:data additionalParameters:extra.count ? extra : nil];
    }];
}

- (std::int32_t)appsflyer_validate_and_log_purchase:(std::int32_t)purchase_type product_id:(std::string_view)product_id purchase_token:(std::string_view)purchase_token extra_json:(std::string_view)extra_json callback:(GMFunction)callback
{
    NSString* what = @"appsflyer_validate_and_log_purchase";
    std::int32_t r = [self needInit:what];
    NSString* product = trimmed(product_id);
    NSString* transaction = trimmed(purchase_token);
    NSDictionary* extra = parseObject(extra_json);
    if (r == kOk && purchase_type != 0 && purchase_type != 1)
        r = [self fail:kInvalidArgument message:@"appsflyer_validate_and_log_purchase: purchase_type is not an AppsFlyerPurchaseType"];
    if (r == kOk && (!product.length || !transaction.length))
        r = [self fail:kInvalidArgument message:@"appsflyer_validate_and_log_purchase: empty product_id or purchase_token"];
    if (r == kOk && !extra) r = [self fail:kInvalidArgument message:@"appsflyer_validate_and_log_purchase: extra_json is not a JSON object"];
    if (r == kOk && [self appsflyer_is_stopped]) r = [self fail:kStopped message:@"appsflyer_validate_and_log_purchase: appsflyer_stop(true) is on"];
    if (r != kOk)
    {
        if (callback) callback.call(AppsFlyerValidationResult{ false, r, [self appsflyer_get_last_error], "{}" });
        return r;
    }
    GMFunction cb = callback;
    r = [self guarded:what body:^{
        AFSDKPurchaseDetails* details = [[AFSDKPurchaseDetails alloc]
            initWithProductId:product transactionId:transaction
                 purchaseType:purchase_type == 0 ? AFSDKPurchaseTypeSubscription : AFSDKPurchaseTypeOneTimePurchase];
        [[AppsFlyerLib shared] validateAndLogInAppPurchase:details purchaseAdditionalDetails:extra.count ? extra : nil
                                                completion:^(NSDictionary* response, NSError* error) {
            if (!cb) return;
            if (error)
            {
                cb.call(AppsFlyerValidationResult{ false, (std::int32_t)error.code, toStd(error.localizedDescription), toJson(response) });
                return;
            }
            id v = response[@"result"];
            bool ok = !([v isKindOfClass:[NSNumber class]] && ![v boolValue]);
            cb.call(AppsFlyerValidationResult{ ok, 0, ok ? "" : "the store did not validate the purchase", toJson(response) });
        }];
    }];
    if (r != kOk && cb) cb.call(AppsFlyerValidationResult{ false, r, [self appsflyer_get_last_error], "{}" });
    return r;
}

// ------------------------------------------------------------------------------------------------------------ uninstall

- (std::int32_t)appsflyer_set_uninstall_token:(std::string_view)token
{
    std::int32_t r = [self needInit:@"appsflyer_set_uninstall_token"];
    if (r != kOk) return r;
    NSString* hex = [[trimmed(token) stringByReplacingOccurrencesOfString:@" " withString:@""]
                     stringByTrimmingCharactersInSet:[NSCharacterSet characterSetWithCharactersInString:@"<>"]];
    if (hex.length < 2 || hex.length % 2 != 0)
        return [self fail:kInvalidArgument message:@"appsflyer_set_uninstall_token: the APNs token must be hex text"];
    NSMutableData* data = [NSMutableData dataWithCapacity:hex.length / 2];
    for (NSUInteger i = 0; i < hex.length; i += 2)
    {
        unsigned int byte = 0;
        NSScanner* sc = [NSScanner scannerWithString:[hex substringWithRange:NSMakeRange(i, 2)]];
        if (![sc scanHexInt:&byte] || !sc.isAtEnd)
            return [self fail:kInvalidArgument message:@"appsflyer_set_uninstall_token: the APNs token must be hex text"];
        uint8_t b = (uint8_t)byte;
        [data appendBytes:&b length:1];
    }
    return [self guarded:@"appsflyer_set_uninstall_token" body:^{ [[AppsFlyerLib shared] registerUninstall:data]; }];
}

- (std::int32_t)appsflyer_set_use_uninstall_sandbox:(bool)enabled
{
    return [self guarded:@"appsflyer_set_use_uninstall_sandbox" body:^{ [AppsFlyerLib shared].useUninstallSandbox = enabled; }];
}

@end
