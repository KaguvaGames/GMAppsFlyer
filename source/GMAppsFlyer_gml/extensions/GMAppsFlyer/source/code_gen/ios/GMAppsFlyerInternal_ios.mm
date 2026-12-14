// ##### extgen :: Auto-generated file do not edit!! #####

#import <objc/runtime.h>
#import "core/GMExtUtils.h"
#import "GMAppsFlyerInternal_ios.h"


extern "C" const char* extOptGetString(char* _ext, char* _opt);

// Adapter: matches const signature expected by the C++ API
static const char* ExtOptGetString(const char* ext, const char* opt)
{
    return extOptGetString(const_cast<char*>(ext), const_cast<char*>(opt));
}

extern "C" const char* extGetVersion(char* _ext);

// Adapter: matches const signature expected by the C++ API
static const char* ExtGetVersion(const char* ext)
{
    return extGetVersion(const_cast<char*>(ext));
}

static BOOL GMIsSubclassOf(Class cls, Class base)
{
    for (Class c = cls; c != Nil; c = class_getSuperclass(c)) {
        if (c == base) return YES;
    }
    return NO;
}

static void GMInjectSelectorsIntoSubclass(Class subclass, Class base)
{
    // Build set of methods already defined on subclass
    unsigned subCount = 0;
    Method *subList = class_copyMethodList(subclass, &subCount);

    CFMutableSetRef owned = CFSetCreateMutable(kCFAllocatorDefault, 0, NULL);
    for (unsigned i = 0; i < subCount; ++i) {
        CFSetAddValue(owned, method_getName(subList[i]));
    }

    // Walk base class methods
    unsigned baseCount = 0;
    Method *baseList = class_copyMethodList(base, &baseCount);

    for (unsigned i = 0; i < baseCount; ++i) {
        SEL sel = method_getName(baseList[i]);
        const char *name = sel_getName(sel);

        // Only inject extension selectors (methods prefixed with __EXT_NATIVE__)
        if (!name || strncmp(name, "__EXT_NATIVE__", 13) != 0) continue;

        // Add only if subclass doesn't already have it
        if (!CFSetContainsValue(owned, sel)) {
            IMP imp = method_getImplementation(baseList[i]);
            const char *types = method_getTypeEncoding(baseList[i]);
            if (class_addMethod(subclass, sel, imp, types)) {
                CFSetAddValue(owned, sel);
            }
        }
    }

    if (subList) free(subList);
    if (baseList) free(baseList);
    if (owned) CFRelease(owned);
}

@interface GMAppsFlyerInternal ()
{
    gm::runtime::DispatchQueue __dispatch_queue;
    id<GMAppsFlyerInterface> __impl;
}@end


@implementation GMAppsFlyerInternal

+ (void)load
{
    // Find all loaded classes
    int num = objc_getClassList(NULL, 0);
    if (num <= 0) return;

    Class *classes = (Class *)malloc(sizeof(Class) * (unsigned)num);
    num = objc_getClassList(classes, num);

    Class base = [GMAppsFlyerInternal class];

    for (int i = 0; i < num; ++i) {
        Class cls = classes[i];
        if (cls == base) continue;

        // We only care about direct or indirect subclasses
        if (GMIsSubclassOf(cls, base)) {
            GMInjectSelectorsIntoSubclass(cls, base);
        }
    }

    free(classes);

    gm::details::GMRTRunnerInterface ri{};
    ri.ExtOptGetString = &ExtOptGetString;
    ri.ExtGetVersion = &ExtGetVersion;
    GMExtensionInitialise(&ri, sizeof(ri));
}

- (instancetype)init
{
    self = [super init];
    if (self)
    {
        __impl = (id<GMAppsFlyerInterface>)self;
    }
    return self;
}
- (double)__EXT_NATIVE__appsflyer_is_supported
{
    bool __result = [__impl appsflyer_is_supported];

    return static_cast<double>(__result);
}

- (char*)__EXT_NATIVE__appsflyer_get_version
{
    static std::string __result;
    __result = [__impl appsflyer_get_version];

    return (char*)__result.c_str();
}

- (char*)__EXT_NATIVE__appsflyer_get_sdk_version
{
    static std::string __result;
    __result = [__impl appsflyer_get_sdk_version];

    return (char*)__result.c_str();
}

- (char*)__EXT_NATIVE__appsflyer_get_last_error
{
    static std::string __result;
    __result = [__impl appsflyer_get_last_error];

    return (char*)__result.c_str();
}

- (double)__EXT_NATIVE__appsflyer_set_debug:(double)enabled
{
    std::int32_t __result = [__impl appsflyer_set_debug:enabled];

    return static_cast<double>(__result);
}

- (double)__EXT_NATIVE__appsflyer_set_conversion_data_listener:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    std::int32_t __result = [__impl appsflyer_set_conversion_data_listener:callback];

    return static_cast<double>(__result);
}

- (double)__EXT_NATIVE__appsflyer_set_deep_link_listener:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    std::int32_t __result = [__impl appsflyer_set_deep_link_listener:callback];

    return static_cast<double>(__result);
}

- (double)__EXT_NATIVE__appsflyer_set_deep_link_timeout:(double)milliseconds
{
    std::int32_t __result = [__impl appsflyer_set_deep_link_timeout:milliseconds];

    return static_cast<double>(__result);
}

- (double)__EXT_NATIVE__appsflyer_set_one_link_custom_domains:(char*)domains
{
    std::int32_t __result = [__impl appsflyer_set_one_link_custom_domains:domains];

    return static_cast<double>(__result);
}

- (double)__EXT_NATIVE__appsflyer_set_resolve_deep_link_urls:(char*)domains
{
    std::int32_t __result = [__impl appsflyer_set_resolve_deep_link_urls:domains];

    return static_cast<double>(__result);
}

- (double)__EXT_NATIVE__appsflyer_set_customer_user_id:(char*)user_id
{
    std::int32_t __result = [__impl appsflyer_set_customer_user_id:user_id];

    return static_cast<double>(__result);
}

- (double)__EXT_NATIVE__appsflyer_set_currency_code:(char*)currency
{
    std::int32_t __result = [__impl appsflyer_set_currency_code:currency];

    return static_cast<double>(__result);
}

- (double)__EXT_NATIVE__appsflyer_set_additional_data:(char*)data_json
{
    std::int32_t __result = [__impl appsflyer_set_additional_data:data_json];

    return static_cast<double>(__result);
}

- (double)__EXT_NATIVE__appsflyer_set_sharing_filter_for_partners:(char*)partners
{
    std::int32_t __result = [__impl appsflyer_set_sharing_filter_for_partners:partners];

    return static_cast<double>(__result);
}

- (double)__EXT_NATIVE__appsflyer_set_min_time_between_sessions:(double)seconds
{
    std::int32_t __result = [__impl appsflyer_set_min_time_between_sessions:seconds];

    return static_cast<double>(__result);
}

- (double)__EXT_NATIVE__appsflyer_set_disable_advertising_identifiers:(double)disabled
{
    std::int32_t __result = [__impl appsflyer_set_disable_advertising_identifiers:disabled];

    return static_cast<double>(__result);
}

- (double)__EXT_NATIVE__appsflyer_set_consent:(double)subject_to_gdpr arg1:(double)data_usage arg2:(double)ads_personalization arg3:(double)ad_storage
{
    std::int32_t __result = [__impl appsflyer_set_consent:subject_to_gdpr data_usage:static_cast<std::int32_t>(data_usage) ads_personalization:static_cast<std::int32_t>(ads_personalization) ad_storage:static_cast<std::int32_t>(ad_storage)];

    return static_cast<double>(__result);
}

- (double)__EXT_NATIVE__appsflyer_enable_tcf_data_collection:(double)enabled
{
    std::int32_t __result = [__impl appsflyer_enable_tcf_data_collection:enabled];

    return static_cast<double>(__result);
}

- (double)__EXT_NATIVE__appsflyer_anonymize_user:(double)enabled
{
    std::int32_t __result = [__impl appsflyer_anonymize_user:enabled];

    return static_cast<double>(__result);
}

- (double)__EXT_NATIVE__appsflyer_stop:(double)stopped
{
    std::int32_t __result = [__impl appsflyer_stop:stopped];

    return static_cast<double>(__result);
}

- (double)__EXT_NATIVE__appsflyer_is_stopped
{
    bool __result = [__impl appsflyer_is_stopped];

    return static_cast<double>(__result);
}

- (double)__EXT_NATIVE__appsflyer_get_tracking_authorization_status
{
    std::int32_t __result = [__impl appsflyer_get_tracking_authorization_status];

    return static_cast<double>(__result);
}

- (double)__EXT_NATIVE__appsflyer_request_tracking_authorization:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    std::int32_t __result = [__impl appsflyer_request_tracking_authorization:callback];

    return static_cast<double>(__result);
}

- (double)__EXT_NATIVE__appsflyer_set_att_wait_timeout:(double)seconds
{
    std::int32_t __result = [__impl appsflyer_set_att_wait_timeout:seconds];

    return static_cast<double>(__result);
}

- (double)__EXT_NATIVE__appsflyer_set_disable_skadnetwork:(double)disabled
{
    std::int32_t __result = [__impl appsflyer_set_disable_skadnetwork:disabled];

    return static_cast<double>(__result);
}

- (double)__EXT_NATIVE__appsflyer_init:(char*)dev_key arg1:(char*)app_id
{
    std::int32_t __result = [__impl appsflyer_init:dev_key app_id:app_id];

    return static_cast<double>(__result);
}

- (double)__EXT_NATIVE__appsflyer_is_initialized
{
    bool __result = [__impl appsflyer_is_initialized];

    return static_cast<double>(__result);
}

- (double)__EXT_NATIVE__appsflyer_start:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    std::int32_t __result = [__impl appsflyer_start:callback];

    return static_cast<double>(__result);
}

- (double)__EXT_NATIVE__appsflyer_is_started
{
    bool __result = [__impl appsflyer_is_started];

    return static_cast<double>(__result);
}

- (char*)__EXT_NATIVE__appsflyer_get_appsflyer_id
{
    static std::string __result;
    __result = [__impl appsflyer_get_appsflyer_id];

    return (char*)__result.c_str();
}

- (double)__EXT_NATIVE__appsflyer_log_event:(char*)name arg1:(char*)values_json
{
    std::int32_t __result = [__impl appsflyer_log_event:name values_json:values_json];

    return static_cast<double>(__result);
}

- (double)__EXT_NATIVE__appsflyer_log_event_ex:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: name, type: String
    std::string_view name = gm::wire::codec::readValue<std::string_view>(__br);

    // field: values_json, type: String
    std::string_view values_json = gm::wire::codec::readValue<std::string_view>(__br);

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    std::int32_t __result = [__impl appsflyer_log_event_ex:name values_json:values_json callback:callback];

    return static_cast<double>(__result);
}

- (double)__EXT_NATIVE__appsflyer_log_revenue_event:(char*)name arg1:(double)revenue arg2:(char*)currency arg3:(char*)values_json
{
    std::int32_t __result = [__impl appsflyer_log_revenue_event:name revenue:static_cast<double>(revenue) currency:currency values_json:values_json];

    return static_cast<double>(__result);
}

- (double)__EXT_NATIVE__appsflyer_log_ad_revenue:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: monetization_network, type: String
    std::string_view monetization_network = gm::wire::codec::readValue<std::string_view>(__br);

    // field: mediation_network, type: Int32
    std::int32_t mediation_network = gm::wire::codec::readValue<std::int32_t>(__br);

    // field: currency, type: String
    std::string_view currency = gm::wire::codec::readValue<std::string_view>(__br);

    // field: revenue, type: Float64
    double revenue = gm::wire::codec::readValue<double>(__br);

    // field: extra_json, type: String
    std::string_view extra_json = gm::wire::codec::readValue<std::string_view>(__br);

    std::int32_t __result = [__impl appsflyer_log_ad_revenue:monetization_network mediation_network:mediation_network currency:currency revenue:revenue extra_json:extra_json];

    return static_cast<double>(__result);
}

- (double)__EXT_NATIVE__appsflyer_validate_and_log_purchase:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: purchase_type, type: Int32
    std::int32_t purchase_type = gm::wire::codec::readValue<std::int32_t>(__br);

    // field: product_id, type: String
    std::string_view product_id = gm::wire::codec::readValue<std::string_view>(__br);

    // field: purchase_token, type: String
    std::string_view purchase_token = gm::wire::codec::readValue<std::string_view>(__br);

    // field: extra_json, type: String
    std::string_view extra_json = gm::wire::codec::readValue<std::string_view>(__br);

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    std::int32_t __result = [__impl appsflyer_validate_and_log_purchase:purchase_type product_id:product_id purchase_token:purchase_token extra_json:extra_json callback:callback];

    return static_cast<double>(__result);
}

- (double)__EXT_NATIVE__appsflyer_set_uninstall_token:(char*)token
{
    std::int32_t __result = [__impl appsflyer_set_uninstall_token:token];

    return static_cast<double>(__result);
}

- (double)__EXT_NATIVE__appsflyer_set_use_uninstall_sandbox:(double)enabled
{
    std::int32_t __result = [__impl appsflyer_set_use_uninstall_sandbox:enabled];

    return static_cast<double>(__result);
}

// Internal function used for fetching dispatched function calls to GML
- (double)__EXT_NATIVE__GMAppsFlyer_invocation_handler:(char*)__ret_buffer arg1:(double)__ret_buffer_length
{
    gm::byteio::BufferWriter __bw{ __ret_buffer, static_cast<size_t>(__ret_buffer_length) };
    return __dispatch_queue.fetch(__bw);
}

@end

