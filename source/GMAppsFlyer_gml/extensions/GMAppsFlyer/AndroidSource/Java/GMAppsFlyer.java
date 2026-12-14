package ${YYAndroidPackageName};

import ${YYAndroidPackageName}.GMExtWire.GMFunction;
import ${YYAndroidPackageName}.records.*;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.util.Log;

import com.appsflyer.AppsFlyerLib;
import com.appsflyer.share.AFAdRevenueData;
import com.appsflyer.share.AFPurchaseDetails;
import com.appsflyer.share.AFPurchaseType;
import com.appsflyer.share.AppsFlyerConsent;
import com.appsflyer.share.AppsFlyerConversionListener;
import com.appsflyer.share.AppsFlyerInAppPurchaseValidationCallback;
import com.appsflyer.share.MediationNetwork;
import com.appsflyer.share.attribution.AppsFlyerRequestListener;
import com.appsflyer.share.deeplink.DeepLink;
import com.appsflyer.share.deeplink.DeepLinkListener;
import com.appsflyer.share.deeplink.DeepLinkResult;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

// GMAppsFlyer on Android: AppsFlyer Android SDK 7.0.4. The contract (return values, one callback per call, listeners
// that get what arrived before they were set) is in spec.gmidl. Every entry point runs on GameMaker's thread; the
// SDK's listeners run on its own threads, so shared state is guarded by `lock` and callbacks are called outside it
// (GMFunction.call only queues the call for the next frame).
public class GMAppsFlyer extends GMAppsFlyerInternal {

    private static final String TAG = "GMAppsFlyer";
    private static final String VERSION = "1.0.0";
    private static final String EXT = "GMAppsFlyer";

    private static final int OK = 0, NOT_INITIALIZED = -1, NOT_SUPPORTED = -2, INVALID_ARGUMENT = -3,
        ALREADY_INITIALIZED = -4, NO_ACTIVITY = -5, BUSY = -6, STOPPED = -7, SDK_ERROR = -100;
    private static final int ATT_UNAVAILABLE = -1;

    private final Object lock = new Object();
    private WeakReference<Activity> activityRef = new WeakReference<>(null);
    private String lastError = "";

    private volatile boolean initialized = false;
    private boolean started = false;
    private StartCall pendingStart = null;      // a start whose answer is still to come
    // The SDK's session: a new one each time the game comes to the front (onSessionReady). It takes one start; another
    // one in the same session is dropped without an answer, so the extension answers it.
    private int session = 0;                    // 0 = not ready yet
    private boolean sessionAsked = false;       // the SDK got this session's start
    private AppsFlyerRequestResult sessionResult = null; // and its answer

    // One start: its callback runs exactly once, whoever ends it (the SDK's answer, an error, appsflyer_stop)
    private final class StartCall {
        final GMFunction callback;
        boolean queued = false;                 // the SDK has not been asked yet: the session is not ready
        boolean done = false;

        StartCall(GMFunction callback) { this.callback = callback; }

        void finish(AppsFlyerRequestResult result) {
            synchronized (lock) {
                if (done) return;
                done = true;
                if (pendingStart == this) pendingStart = null;
            }
            callSafe(callback, result);
        }
    }
    private boolean stopped = false;

    private GMFunction conversionListener = null;
    private GMFunction deepLinkListener = null;
    private AppsFlyerConversionData pendingConversion = null; // latest data that arrived with no listener set
    private AppsFlyerDeepLinkData pendingDeepLink = null;

    public GMAppsFlyer() {
        activityRef = new WeakReference<>(RunnerActivity.CurrentActivity);
    }

    // ------------------------------------------------------------------------------------------------ helpers

    private Activity activity() {
        Activity a = activityRef.get();
        if (a == null) {
            a = RunnerActivity.CurrentActivity;
            activityRef = new WeakReference<>(a);
        }
        return a;
    }

    private Context context() {
        Activity a = activity();
        return a != null ? a.getApplicationContext() : null;
    }

    private int fail(int code, String message) {
        synchronized (lock) { lastError = message; }
        Log.w(TAG, message);
        return code;
    }

    private static boolean empty(String s) { return s == null || s.trim().isEmpty(); }
    private static String str(Object o) { return (o == null || o == JSONObject.NULL) ? "" : String.valueOf(o); }

    private static String option(String name) {
        String v = GMExtUtils.GetExtensionOption(EXT, name);
        return v != null ? v.trim() : "";
    }

    private static String[] list(String csv) {
        List<String> out = new ArrayList<>();
        if (csv != null) for (String p : csv.split(",")) { String t = p.trim(); if (!t.isEmpty()) out.add(t); }
        return out.toArray(new String[0]);
    }

    // JSON object text -> Map (nested objects / arrays become Maps / Lists). "" -> empty map. null on bad JSON.
    private static Map<String, Object> jsonToMap(String json) {
        if (empty(json)) return new HashMap<>();
        try {
            return objectToMap(new JSONObject(json));
        } catch (JSONException e) {
            return null;
        }
    }

    private static Map<String, Object> objectToMap(JSONObject o) throws JSONException {
        Map<String, Object> out = new HashMap<>();
        Iterator<String> keys = o.keys();
        while (keys.hasNext()) {
            String k = keys.next();
            out.put(k, unwrap(o.get(k)));
        }
        return out;
    }

    private static Object unwrap(Object v) throws JSONException {
        if (v instanceof JSONObject) return objectToMap((JSONObject) v);
        if (v instanceof JSONArray) {
            JSONArray a = (JSONArray) v;
            List<Object> l = new ArrayList<>();
            for (int i = 0; i < a.length(); i++) l.add(unwrap(a.get(i)));
            return l;
        }
        if (v == JSONObject.NULL) return null;
        return v;
    }

    private static String mapToJson(Map<String, ?> m) {
        if (m == null) return "{}";
        try {
            JSONObject o = new JSONObject();
            for (Map.Entry<String, ?> e : m.entrySet()) o.put(e.getKey(), wrap(e.getValue()));
            return o.toString();
        } catch (Exception e) {
            return "{}";
        }
    }

    private static Object wrap(Object v) {
        if (v == null) return JSONObject.NULL;
        if (v instanceof Map) {
            @SuppressWarnings("unchecked") Map<String, ?> m = (Map<String, ?>) v;
            try { return new JSONObject(mapToJson(m)); } catch (JSONException e) { return JSONObject.NULL; }
        }
        Object w = JSONObject.wrap(v);
        return w != null ? w : String.valueOf(v);
    }

    private static Boolean consent(int v) { return v == 1 ? Boolean.TRUE : (v == 0 ? Boolean.FALSE : null); }

    private static void callSafe(GMFunction cb, Object arg) {
        if (cb == null) return;
        try { cb.call(arg); } catch (Exception e) { Log.e(TAG, "callback failed: " + e); }
    }

    private int needInit(String what) {
        if (!initialized) return fail(NOT_INITIALIZED, what + ": call appsflyer_init first");
        return OK;
    }

    private int guarded(String what, Runnable body) {
        try {
            body.run();
            return OK;
        } catch (Throwable t) {
            return fail(SDK_ERROR, what + ": " + t);
        }
    }

    private static AppsFlyerRequestResult requestFail(int code, String message) {
        return new AppsFlyerRequestResult(false, code, message);
    }

    // ------------------------------------------------------------------------------------------------ lifecycle

    // RunnerActivity forwards onNewIntent to extensions. A OneLink / URI scheme opening the running game arrives
    // here: make it the activity's intent so the SDK reads it when the activity resumes (AppsFlyer's guidance for
    // singleTask activities such as GameMaker's).
    @Override
    public void onNewIntent(Intent intent) {
        Activity a = activity();
        if (a != null && intent != null) a.setIntent(intent);
    }

    @Override
    public void onDestroy() {
        synchronized (lock) {
            conversionListener = null;
            deepLinkListener = null;
        }
        activityRef = new WeakReference<>(null);
    }

    // ------------------------------------------------------------------------------------------------ info

    @Override public boolean appsflyer_is_supported() { return true; }

    @Override public String appsflyer_get_version() { return "GMAppsFlyer " + VERSION + " / android " + appsflyer_get_sdk_version(); }

    @Override
    public String appsflyer_get_sdk_version() {
        try { return str(AppsFlyerLib.getInstance().getSdkVersion()); } catch (Throwable t) { return ""; }
    }

    @Override public String appsflyer_get_last_error() { synchronized (lock) { return lastError; } }

    @Override
    public int appsflyer_set_debug(boolean enabled) {
        return guarded("appsflyer_set_debug", () -> AppsFlyerLib.getInstance().setDebugLog(enabled));
    }

    // ------------------------------------------------------------------------------------------------ listeners

    @Override
    public int appsflyer_set_conversion_data_listener(GMFunction callback) {
        AppsFlyerConversionData pending;
        synchronized (lock) {
            conversionListener = callback;
            pending = pendingConversion;
            pendingConversion = null;
        }
        if (pending != null) callSafe(callback, pending);
        return OK;
    }

    @Override
    public int appsflyer_set_deep_link_listener(GMFunction callback) {
        AppsFlyerDeepLinkData pending;
        synchronized (lock) {
            deepLinkListener = callback;
            pending = pendingDeepLink;
            pendingDeepLink = null;
        }
        if (pending != null) callSafe(callback, pending);
        return OK;
    }

    private void deliverConversion(AppsFlyerConversionData data) {
        GMFunction cb;
        synchronized (lock) {
            cb = conversionListener;
            if (cb == null) pendingConversion = data;
        }
        callSafe(cb, data);
    }

    private void deliverDeepLink(AppsFlyerDeepLinkData data) {
        GMFunction cb;
        synchronized (lock) {
            cb = deepLinkListener;
            if (cb == null) pendingDeepLink = data;
        }
        callSafe(cb, data);
    }

    private final AppsFlyerConversionListener sdkConversionListener = new AppsFlyerConversionListener() {
        @Override
        public void onConversionDataSuccess(Map<String, Object> data) {
            Object first = data != null ? data.get("is_first_launch") : null;
            boolean isFirst = (first instanceof Boolean) ? (Boolean) first : "true".equalsIgnoreCase(str(first));
            deliverConversion(new AppsFlyerConversionData(true, "", isFirst,
                str(data != null ? data.get("af_status") : null), str(data != null ? data.get("media_source") : null),
                str(data != null ? data.get("campaign") : null), mapToJson(data)));
        }

        @Override
        public void onConversionDataFail(String error) {
            deliverConversion(new AppsFlyerConversionData(false, str(error), false, "", "", "", "{}"));
        }
    };

    private final DeepLinkListener sdkDeepLinkListener = new DeepLinkListener() {
        @Override
        public void onDeepLinking(DeepLinkResult result) {
            int status = 0;
            String error = "";
            DeepLink dl = null;
            if (result != null) {
                DeepLinkResult.Status s = result.getStatus();
                if (s == DeepLinkResult.Status.FOUND) { status = 1; dl = result.getDeepLink(); }
                else if (s == DeepLinkResult.Status.ERROR) {
                    status = 2;
                    error = result.getError() != null ? result.getError().toString() : "error";
                }
            }
            if (dl == null) {
                deliverDeepLink(new AppsFlyerDeepLinkData(status, error, false, "", "", "", "", "", "", "", "", "", "", "{}"));
                return;
            }
            Boolean deferred = dl.isDeferred();
            JSONObject click = dl.getClickEvent();
            deliverDeepLink(new AppsFlyerDeepLinkData(status, error, deferred != null && deferred,
                str(dl.getDeepLinkValue()), str(dl.getMediaSource()), str(dl.getCampaign()), str(dl.getCampaignId()),
                str(dl.getMatchType()), str(dl.getAfSub1()), str(dl.getAfSub2()), str(dl.getAfSub3()),
                str(dl.getAfSub4()), str(dl.getAfSub5()), click != null ? click.toString() : "{}"));
        }
    };

    // ------------------------------------------------------------------------------------------------ settings

    @Override
    public int appsflyer_set_deep_link_timeout(double milliseconds) {
        if (!(milliseconds >= 0)) return fail(INVALID_ARGUMENT, "appsflyer_set_deep_link_timeout: milliseconds must be >= 0");
        return guarded("appsflyer_set_deep_link_timeout", () -> AppsFlyerLib.getInstance().setDeepLinkTimeout((long) milliseconds));
    }

    @Override
    public int appsflyer_set_one_link_custom_domains(String domains) {
        return guarded("appsflyer_set_one_link_custom_domains", () -> AppsFlyerLib.getInstance().setOneLinkCustomDomain(list(domains)));
    }

    @Override
    public int appsflyer_set_resolve_deep_link_urls(String domains) {
        return guarded("appsflyer_set_resolve_deep_link_urls", () -> AppsFlyerLib.getInstance().setResolveDeepLinkURLs(list(domains)));
    }

    @Override
    public int appsflyer_set_customer_user_id(String user_id) {
        return guarded("appsflyer_set_customer_user_id",
            () -> AppsFlyerLib.getInstance().setCustomerUserId(empty(user_id) ? null : user_id));
    }

    @Override
    public int appsflyer_set_currency_code(String currency) {
        if (empty(currency)) return fail(INVALID_ARGUMENT, "appsflyer_set_currency_code: empty currency");
        return guarded("appsflyer_set_currency_code", () -> AppsFlyerLib.getInstance().setCurrencyCode(currency));
    }

    @Override
    public int appsflyer_set_additional_data(String data_json) {
        Map<String, Object> m = jsonToMap(data_json);
        if (m == null) return fail(INVALID_ARGUMENT, "appsflyer_set_additional_data: not a JSON object");
        return guarded("appsflyer_set_additional_data", () -> AppsFlyerLib.getInstance().setAdditionalData(m));
    }

    @Override
    public int appsflyer_set_sharing_filter_for_partners(String partners) {
        return guarded("appsflyer_set_sharing_filter_for_partners",
            () -> AppsFlyerLib.getInstance().setSharingFilterForPartners(list(partners)));
    }

    @Override
    public int appsflyer_set_min_time_between_sessions(int seconds) {
        if (seconds < 0) return fail(INVALID_ARGUMENT, "appsflyer_set_min_time_between_sessions: seconds must be >= 0");
        return guarded("appsflyer_set_min_time_between_sessions", () -> AppsFlyerLib.getInstance().setMinTimeBetweenSessions(seconds));
    }

    @Override
    public int appsflyer_set_disable_advertising_identifiers(boolean disabled) {
        return guarded("appsflyer_set_disable_advertising_identifiers",
            () -> AppsFlyerLib.getInstance().setDisableAdvertisingIdentifiers(disabled));
    }

    // ------------------------------------------------------------------------------------------------ consent

    @Override
    public int appsflyer_set_consent(int subject_to_gdpr, int data_usage, int ads_personalization, int ad_storage) {
        for (int v : new int[] { subject_to_gdpr, data_usage, ads_personalization, ad_storage })
            if (v < -1 || v > 1) return fail(INVALID_ARGUMENT, "appsflyer_set_consent: values are AppsFlyerConsentValue (-1, 0, 1)");
        return guarded("appsflyer_set_consent", () -> AppsFlyerLib.getInstance().setConsentData(new AppsFlyerConsent(
            consent(subject_to_gdpr), consent(data_usage), consent(ads_personalization), consent(ad_storage))));
    }

    @Override
    public int appsflyer_enable_tcf_data_collection(boolean enabled) {
        return guarded("appsflyer_enable_tcf_data_collection", () -> AppsFlyerLib.getInstance().enableTCFDataCollection(enabled));
    }

    @Override
    public int appsflyer_anonymize_user(boolean enabled) {
        return guarded("appsflyer_anonymize_user", () -> AppsFlyerLib.getInstance().anonymizeUser(enabled));
    }

    @Override
    public int appsflyer_stop(boolean stop) {
        int r = needInit("appsflyer_stop");
        if (r != OK) return r;
        Context ctx = context();
        if (ctx == null) return fail(NO_ACTIVITY, "appsflyer_stop: no activity");
        r = guarded("appsflyer_stop", () -> AppsFlyerLib.getInstance().stop(stop, ctx));
        if (r != OK) return r;
        StartCall waiting;
        synchronized (lock) {
            stopped = stop;
            if (!stop) started = false;
            waiting = pendingStart;
        }
        // a start that was still waiting is over: the stopped SDK may never answer it
        if (stop && waiting != null) waiting.finish(requestFail(STOPPED, "appsflyer_start: appsflyer_stop(true) was called"));
        return r;
    }

    @Override
    public boolean appsflyer_is_stopped() {
        if (!initialized) return false;
        try { return AppsFlyerLib.getInstance().isStopped(); } catch (Throwable t) { synchronized (lock) { return stopped; } }
    }

    // ------------------------------------------------------------------------------------------------ iOS only

    @Override public int appsflyer_get_tracking_authorization_status() { return ATT_UNAVAILABLE; }

    @Override
    public int appsflyer_request_tracking_authorization(GMFunction callback) {
        callSafe(callback, (double) ATT_UNAVAILABLE);
        return fail(NOT_SUPPORTED, "appsflyer_request_tracking_authorization: iOS only");
    }

    @Override public int appsflyer_set_att_wait_timeout(double seconds) { return fail(NOT_SUPPORTED, "appsflyer_set_att_wait_timeout: iOS only"); }
    @Override public int appsflyer_set_disable_skadnetwork(boolean disabled) { return fail(NOT_SUPPORTED, "appsflyer_set_disable_skadnetwork: iOS only"); }
    @Override public int appsflyer_set_use_uninstall_sandbox(boolean enabled) { return fail(NOT_SUPPORTED, "appsflyer_set_use_uninstall_sandbox: iOS only"); }

    // ------------------------------------------------------------------------------------------------ start

    @Override
    public int appsflyer_init(String dev_key, String app_id) {
        if (initialized) return fail(ALREADY_INITIALIZED, "appsflyer_init: already initialized");
        String key = empty(dev_key) ? option("DevKey") : dev_key.trim();
        if (empty(key)) return fail(INVALID_ARGUMENT, "appsflyer_init: no dev key (argument and extension option DevKey are empty)");
        // The activity itself, not the application context: the game's activity resumed long before this call, and the SDK
        // only learns that it is on screen (its session gets ready) when the context it gets here is an Activity.
        Activity ctx = activity();
        if (ctx == null) return fail(NO_ACTIVITY, "appsflyer_init: no activity");
        int r = guarded("appsflyer_init", () -> {
            AppsFlyerLib af = AppsFlyerLib.getInstance();
            af.subscribeForDeepLink(sdkDeepLinkListener);
            af.init(key, sdkConversionListener, ctx);
            // SDK 7: start() sends nothing without this listener, and only once the session is ready
            af.registerSessionReadyListener(this::onSessionReady);
        });
        if (r == OK) initialized = true;
        return r;
    }

    @Override public boolean appsflyer_is_initialized() { return initialized; }

    @Override
    public int appsflyer_start(GMFunction callback) {
        int r = needInit("appsflyer_start");
        if (r == OK && appsflyer_is_stopped()) r = fail(STOPPED, "appsflyer_start: appsflyer_stop(true) is on");
        if (r != OK) { callSafe(callback, requestFail(r, appsflyer_get_last_error())); return r; }
        boolean busy;
        synchronized (lock) { busy = pendingStart != null; }
        if (busy) {
            r = fail(BUSY, "appsflyer_start: a start is still running");
            callSafe(callback, requestFail(r, "appsflyer_start: a start is still running"));
            return r;
        }
        StartCall call = new StartCall(callback);
        AppsFlyerRequestResult repeated = null;
        synchronized (lock) {
            started = true;
            if (session == 0) { call.queued = true; pendingStart = call; return OK; }  // onSessionReady runs it
            if (sessionAsked) {
                repeated = sessionResult != null ? sessionResult
                    : requestFail(BUSY, "appsflyer_start: AppsFlyer has not answered this session's start yet");
            } else {
                sessionAsked = true;
                pendingStart = call;
            }
        }
        if (repeated == null) return runStart(call);
        callSafe(callback, repeated);
        return OK;
    }

    // Runs on the SDK's thread, once each time the game comes to the front. The SDK never starts a session by itself:
    // run the start that waited for this, or, when the game already started AppsFlyer, start the new session.
    private void onSessionReady() {
        StartCall call;
        synchronized (lock) {
            session++;
            sessionAsked = false;
            sessionResult = null;
            if (!started || stopped) return;
            call = (pendingStart != null && pendingStart.queued) ? pendingStart : new StartCall(null);
            call.queued = false;
            pendingStart = call;
            sessionAsked = true;
        }
        runStart(call);
    }

    private int runStart(StartCall call) {
        Activity a = activity();
        int mySession;
        synchronized (lock) { mySession = session; }
        int r = guarded("appsflyer_start", () -> {
            AppsFlyerLib af = AppsFlyerLib.getInstance();
            // The game's activity resumed before appsflyer_init: hand it over so the SDK reads the launch intent
            // (a OneLink or URI scheme that opened the game).
            if (a != null) af.collectDataFromLauncherActivity(a);
            af.start(new AppsFlyerRequestListener() {
                @Override public void onSuccess() { answer(new AppsFlyerRequestResult(true, 0, "")); }
                @Override public void onError(int code, String message) { answer(requestFail(code, str(message))); }

                private void answer(AppsFlyerRequestResult result) {
                    synchronized (lock) { if (session == mySession) sessionResult = result; }
                    call.finish(result);
                }
            });
        });
        if (r != OK) call.finish(requestFail(r, appsflyer_get_last_error()));
        return r;
    }

    @Override public boolean appsflyer_is_started() { synchronized (lock) { return started; } }

    @Override
    public String appsflyer_get_appsflyer_id() {
        Context ctx = context();
        if (!initialized || ctx == null) return "";
        try { return str(AppsFlyerLib.getInstance().getAppsFlyerUID(ctx)); } catch (Throwable t) { return ""; }
    }

    // ------------------------------------------------------------------------------------------------ events

    private int logEvent(String what, String name, Map<String, Object> values, GMFunction callback) {
        int r = needInit(what);
        if (r == OK && empty(name)) r = fail(INVALID_ARGUMENT, what + ": empty event name");
        if (r == OK && values == null) r = fail(INVALID_ARGUMENT, what + ": values_json is not a JSON object");
        if (r == OK && appsflyer_is_stopped()) r = fail(STOPPED, what + ": appsflyer_stop(true) is on");
        Context ctx = context();
        if (r == OK && ctx == null) r = fail(NO_ACTIVITY, what + ": no activity");
        if (r != OK) {
            if (callback != null) callSafe(callback, requestFail(r, appsflyer_get_last_error()));
            return r;
        }
        r = guarded(what, () -> {
            if (callback == null) {
                AppsFlyerLib.getInstance().logEvent(ctx, name, values);
            } else {
                AppsFlyerLib.getInstance().logEvent(ctx, name, values, new AppsFlyerRequestListener() {
                    @Override public void onSuccess() { callSafe(callback, new AppsFlyerRequestResult(true, 0, "")); }
                    @Override public void onError(int code, String message) {
                        callSafe(callback, new AppsFlyerRequestResult(false, code, str(message)));
                    }
                });
            }
        });
        if (r != OK && callback != null) callSafe(callback, requestFail(r, appsflyer_get_last_error()));
        return r;
    }

    @Override
    public int appsflyer_log_event(String name, String values_json) {
        return logEvent("appsflyer_log_event", name, jsonToMap(values_json), null);
    }

    @Override
    public int appsflyer_log_event_ex(String name, String values_json, GMFunction callback) {
        return logEvent("appsflyer_log_event_ex", name, jsonToMap(values_json), callback);
    }

    @Override
    public int appsflyer_log_revenue_event(String name, double revenue, String currency, String values_json) {
        if (empty(currency)) return fail(INVALID_ARGUMENT, "appsflyer_log_revenue_event: empty currency");
        if (Double.isNaN(revenue) || Double.isInfinite(revenue)) return fail(INVALID_ARGUMENT, "appsflyer_log_revenue_event: revenue is not a number");
        Map<String, Object> values = jsonToMap(values_json);
        if (values != null) {
            values.put("af_revenue", revenue);
            values.put("af_currency", currency);
        }
        return logEvent("appsflyer_log_revenue_event", name, values, null);
    }

    private static MediationNetwork mediation(int v) {
        switch (v) {
            case 1: return MediationNetwork.GOOGLE_ADMOB;
            case 2: return MediationNetwork.IRONSOURCE;
            case 3: return MediationNetwork.APPLOVIN_MAX;
            case 4: return MediationNetwork.FYBER;
            case 5: return MediationNetwork.APPODEAL;
            case 6: return MediationNetwork.ADMOST;
            case 7: return MediationNetwork.TOPON;
            case 8: return MediationNetwork.TRADPLUS;
            case 9: return MediationNetwork.YANDEX;
            case 10: return MediationNetwork.CHARTBOOST;
            case 11: return MediationNetwork.UNITY;
            case 12: return MediationNetwork.TOPON_PTE;
            case 13: return MediationNetwork.CUSTOM_MEDIATION;
            case 14: return MediationNetwork.DIRECT_MONETIZATION_NETWORK;
            case 15: return MediationNetwork.GOOGLE_AD_MANAGER;
            case 16: return MediationNetwork.CLOUD_X;
            default: return null;
        }
    }

    @Override
    public int appsflyer_log_ad_revenue(String monetization_network, int mediation_network, String currency, double revenue, String extra_json) {
        String what = "appsflyer_log_ad_revenue";
        int r = needInit(what);
        if (r != OK) return r;
        MediationNetwork mn = mediation(mediation_network);
        if (mn == null) return fail(INVALID_ARGUMENT, what + ": mediation_network is not an AppsFlyerMediationNetwork");
        if (empty(monetization_network)) return fail(INVALID_ARGUMENT, what + ": empty monetization_network");
        if (empty(currency)) return fail(INVALID_ARGUMENT, what + ": empty currency");
        if (Double.isNaN(revenue) || Double.isInfinite(revenue)) return fail(INVALID_ARGUMENT, what + ": revenue is not a number");
        Map<String, Object> extra = jsonToMap(extra_json);
        if (extra == null) return fail(INVALID_ARGUMENT, what + ": extra_json is not a JSON object");
        if (appsflyer_is_stopped()) return fail(STOPPED, what + ": appsflyer_stop(true) is on");
        return guarded(what, () -> AppsFlyerLib.getInstance().logAdRevenue(
            new AFAdRevenueData(monetization_network, mn, currency, revenue), extra.isEmpty() ? null : extra));
    }

    @Override
    public int appsflyer_validate_and_log_purchase(int purchase_type, String product_id, String purchase_token, String extra_json, GMFunction callback) {
        String what = "appsflyer_validate_and_log_purchase";
        int r = needInit(what);
        AFPurchaseType type = purchase_type == 0 ? AFPurchaseType.SUBSCRIPTION : (purchase_type == 1 ? AFPurchaseType.ONE_TIME_PURCHASE : null);
        if (r == OK && type == null) r = fail(INVALID_ARGUMENT, what + ": purchase_type is not an AppsFlyerPurchaseType");
        if (r == OK && (empty(product_id) || empty(purchase_token))) r = fail(INVALID_ARGUMENT, what + ": empty product_id or purchase_token");
        Map<String, Object> extra = jsonToMap(extra_json);
        if (r == OK && extra == null) r = fail(INVALID_ARGUMENT, what + ": extra_json is not a JSON object");
        if (r == OK && appsflyer_is_stopped()) r = fail(STOPPED, what + ": appsflyer_stop(true) is on");
        if (r != OK) {
            callSafe(callback, new AppsFlyerValidationResult(false, r, appsflyer_get_last_error(), "{}"));
            return r;
        }
        Map<String, String> additional = new HashMap<>();
        for (Map.Entry<String, Object> e : extra.entrySet()) additional.put(e.getKey(), str(e.getValue()));
        r = guarded(what, () -> AppsFlyerLib.getInstance().validateAndLogInAppPurchase(
            new AFPurchaseDetails(type, purchase_token, product_id), additional.isEmpty() ? null : additional,
            new AppsFlyerInAppPurchaseValidationCallback() {
                @Override public void onInAppPurchaseValidationFinished(Map<String, ?> result) {
                    Object v = result != null ? result.get("result") : null;
                    boolean ok = !(v instanceof Boolean) || (Boolean) v;
                    callSafe(callback, new AppsFlyerValidationResult(ok, 0, ok ? "" : "the store did not validate the purchase", mapToJson(result)));
                }
                @Override public void onInAppPurchaseValidationError(Map<String, ?> error) {
                    Object code = error != null ? error.get("error_code") : null;
                    int c = (code instanceof Number) ? ((Number) code).intValue() : -1;
                    Object msg = error != null ? (error.get("error_message") != null ? error.get("error_message") : error.get("error")) : null;
                    callSafe(callback, new AppsFlyerValidationResult(false, c, msg != null ? str(msg) : mapToJson(error), mapToJson(error)));
                }
            }));
        if (r != OK) callSafe(callback, new AppsFlyerValidationResult(false, r, appsflyer_get_last_error(), "{}"));
        return r;
    }

    // ------------------------------------------------------------------------------------------------ uninstall

    @Override
    public int appsflyer_set_uninstall_token(String token) {
        int r = needInit("appsflyer_set_uninstall_token");
        if (r != OK) return r;
        if (empty(token)) return fail(INVALID_ARGUMENT, "appsflyer_set_uninstall_token: empty token");
        Context ctx = context();
        if (ctx == null) return fail(NO_ACTIVITY, "appsflyer_set_uninstall_token: no activity");
        return guarded("appsflyer_set_uninstall_token", () -> AppsFlyerLib.getInstance().updateServerUninstallToken(ctx, token));
    }
}
