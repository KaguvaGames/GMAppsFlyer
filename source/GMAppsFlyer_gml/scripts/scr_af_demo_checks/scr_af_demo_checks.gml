// GMAppsFlyer demo: how the demo starts AppsFlyer, its callbacks, and the self-test (used by the Self-test page and
// the autotest). Every check is { name, pass, detail }.
//
// The self-test checks the extension's contract on the platform it runs on, with placeholder keys (AppsFlyer refuses
// them, which is fine: the contract is the same):
//   - every call returns an AppsFlyerStatus, and the reason of a failure is in appsflyer_get_last_error();
//   - calls that need appsflyer_init refuse before it, bad arguments are refused;
//   - every callback runs exactly once (also when the call fails);
//   - Windows, macOS and Linux have no AppsFlyer SDK: every call returns NotSupported and callbacks run once with a
//     failure; HTML5 has AppsFlyer's Web SDK (events, customer user id, measurement on/off).
// Whether AppsFlyer's server accepts the data needs a real key and a real device: see TESTING.md.

/// Conversion data listener: AppsFlyer's attribution of this install (organic or a campaign). Runs on the game's
/// thread, through extgen's callback queue, each time the SDK has new data.
function af_demo_on_conversion(_data)
{
    global.af_cb.conversion++;
    global.af_conversion = _data;
    if (global.af_autotest) global.af_autotest_log($"     conversion data: success={_data.success} status='{_data.af_status}' media_source='{_data.media_source}' error='{_data.error_message}'");
}

/// Deep link listener (Unified Deep Linking): a OneLink that opened the game, or a deferred one after install
function af_demo_on_deep_link(_link)
{
    global.af_cb.deep_link++;
    global.af_deep_link = _link;
    if (global.af_autotest) global.af_autotest_log($"     deep link: status={af_link_status_name(_link.status)} value='{_link.deep_link_value}' deferred={_link.is_deferred} error='{_link.error_message}'");
}

/// The demo's AppsFlyer setup, in the order AppsFlyer wants: listeners and settings, init, then start (after the
/// consent screen, in a real game). Returns the result of appsflyer_init.
function af_demo_init()
{
    appsflyer_set_debug(true);
    af_demo_did("appsflyer_set_conversion_data_listener", appsflyer_set_conversion_data_listener(af_demo_on_conversion));
    af_demo_did("appsflyer_set_deep_link_listener", appsflyer_set_deep_link_listener(af_demo_on_deep_link));
    var _keys = af_demo_keys();
    global.af_real_keys = _keys.real;
    var _r = appsflyer_init(_keys.dev_key, _keys.app_id);
    af_demo_did("appsflyer_init", _r);
    if (_r == AppsFlyerStatus.Ok) appsflyer_set_customer_user_id("demo_player_42");
    return _r;
}

/// Starts AppsFlyer (the start callback says whether AppsFlyer's server answered)
function af_demo_start()
{
    var _r = appsflyer_start(function(_res)
    {
        global.af_cb.start++;
        global.af_start_result = _res;
        global.af_last_message = "start callback: " + (_res.success ? "success" : $"failed ({_res.error_code}) {_res.error_message}");
        global.af_last_ok = _res.success;
        if (global.af_autotest) global.af_autotest_log($"     start callback: success={_res.success} code={_res.error_code} '{_res.error_message}'");
    });
    return af_demo_did("appsflyer_start", _r);
}

function __af_check(_results, _name, _pass, _detail = "")
{
    array_push(_results, { name: _name, pass: _pass, detail: string(_detail) });
}

/// Checks that a call returned `_want`; `_want` is the status for this platform kind (see __af_want)
function __af_check_status(_results, _name, _got, _want)
{
    var _detail = af_status_name(_got) + ((_got == AppsFlyerStatus.Ok) ? "" : ": " + appsflyer_get_last_error());
    if (_got != _want) _detail = "wanted " + af_status_name(_want) + ", got " + _detail;
    __af_check(_results, _name, _got == _want, _detail);
}

/// The expected status by platform kind: mobile (Android, iOS), web (HTML5), desktop (no SDK)
function __af_want(_mobile, _web, _desktop = AppsFlyerStatus.NotSupported)
{
    switch (af_platform_kind())
    {
        case "mobile": return _mobile;
        case "web": return _web;
    }
    return _desktop;
}

/// Checks before appsflyer_init (no listener set, nothing sent)
function af_checks_before_init()
{
    var _r = [];
    var _kind = af_platform_kind();
    var _ios = (_kind == "mobile") && (os_type == os_ios);
    var _v = appsflyer_get_version();
    __af_check(_r, "get_version names the extension", is_string(_v) && string_pos("GMAppsFlyer", _v) == 1, _v);
    __af_check(_r, "get_sdk_version is a string", is_string(appsflyer_get_sdk_version()), appsflyer_get_sdk_version());
    __af_check(_r, "is_supported", appsflyer_is_supported() == (_kind != "desktop"), $"{appsflyer_is_supported()} on {af_platform_name()}");
    __af_check(_r, "not initialized yet", !appsflyer_is_initialized() && !appsflyer_is_started(), "");

    __af_check_status(_r, "log_event before init", appsflyer_log_event("af_tutorial_completion", "{}"),
        __af_want(AppsFlyerStatus.NotInitialized, AppsFlyerStatus.NotInitialized));
    __af_check_status(_r, "stop before init", appsflyer_stop(true),
        __af_want(AppsFlyerStatus.NotInitialized, AppsFlyerStatus.NotInitialized));
    // start before init: refused, and its callback still runs once (with success = false)
    var _s = appsflyer_start(function(_res)
    {
        global.af_cb.start_early++;
        global.af_start_early_result = _res;
    });
    __af_check_status(_r, "start before init", _s, __af_want(AppsFlyerStatus.NotInitialized, AppsFlyerStatus.NotInitialized));
    __af_check_status(_r, "set_consent refuses 5", appsflyer_set_consent(5, 0, 0, 0),
        __af_want(AppsFlyerStatus.InvalidArgument, AppsFlyerStatus.InvalidArgument));
    __af_check_status(_r, "set_currency_code refuses \"\"", appsflyer_set_currency_code(""),
        __af_want(AppsFlyerStatus.InvalidArgument, AppsFlyerStatus.InvalidArgument));
    __af_check_status(_r, "set_deep_link_timeout refuses -1", appsflyer_set_deep_link_timeout(-1),
        __af_want(AppsFlyerStatus.InvalidArgument, AppsFlyerStatus.NotSupported));
    __af_check_status(_r, "set_consent (not under GDPR)", appsflyer_set_consent(AppsFlyerConsentValue.No, AppsFlyerConsentValue.Unknown, AppsFlyerConsentValue.Unknown, AppsFlyerConsentValue.Unknown),
        __af_want(AppsFlyerStatus.Ok, AppsFlyerStatus.Ok));
    __af_check_status(_r, "set_currency_code USD", appsflyer_set_currency_code("USD"), __af_want(AppsFlyerStatus.Ok, AppsFlyerStatus.Ok));
    if (_kind == "mobile")
    {
        __af_check_status(_r, "set_additional_data refuses a JSON array", appsflyer_set_additional_data("[1,2]"), AppsFlyerStatus.InvalidArgument);
        __af_check_status(_r, "set_min_time_between_sessions refuses -1", appsflyer_set_min_time_between_sessions(-1), AppsFlyerStatus.InvalidArgument);
    }

    // ATT: a status on iOS (the self-test never shows the prompt), Unavailable elsewhere
    var _att = appsflyer_get_tracking_authorization_status();
    if (_ios) __af_check(_r, "ATT status", _att >= AppsFlyerAttStatus.NotDetermined && _att <= AppsFlyerAttStatus.Authorized, af_att_name(_att));
    else
    {
        __af_check(_r, "ATT status is Unavailable", _att == AppsFlyerAttStatus.Unavailable, af_att_name(_att));
        var _q = appsflyer_request_tracking_authorization(function(_status)
        {
            global.af_cb.att++;
            global.af_att_result = _status;
        });
        __af_check_status(_r, "request_tracking_authorization (not iOS)", _q, AppsFlyerStatus.NotSupported);
        __af_check_status(_r, "set_att_wait_timeout (not iOS)", appsflyer_set_att_wait_timeout(10), AppsFlyerStatus.NotSupported);
    }

    // init's own argument checks (only when no real key is in the options: init would then succeed)
    if (!af_demo_keys().real)
    {
        __af_check_status(_r, "init refuses an empty dev key", appsflyer_init("", ""),
            __af_want(AppsFlyerStatus.InvalidArgument, AppsFlyerStatus.InvalidArgument));
        if (_kind == "web") __af_check_status(_r, "init refuses a Web Dev Key that is not a UUID", appsflyer_init("not-a-uuid", ""), AppsFlyerStatus.InvalidArgument);
        if (_ios && af_option("iOSAppId") == "") __af_check_status(_r, "init refuses an empty app id (iOS)", appsflyer_init(AF_DEMO_PLACEHOLDER_DEV_KEY, ""), AppsFlyerStatus.InvalidArgument);
    }
    __af_check(_r, "still not initialized", !appsflyer_is_initialized(), "");
    return _r;
}

/// Checks right after af_demo_init() (`_init` = its result), then starts AppsFlyer and sends the test calls whose
/// callbacks af_checks_async waits for
function af_checks_after_init(_init)
{
    var _r = [];
    var _kind = af_platform_kind();
    __af_check_status(_r, "init", _init, __af_want(AppsFlyerStatus.Ok, AppsFlyerStatus.Ok));
    __af_check(_r, "is_initialized", appsflyer_is_initialized() == (_kind != "desktop"), string(appsflyer_is_initialized()));
    __af_check_status(_r, "second init", appsflyer_init(af_demo_keys().dev_key, af_demo_keys().app_id),
        __af_want(AppsFlyerStatus.AlreadyInitialized, AppsFlyerStatus.AlreadyInitialized));
    __af_check_status(_r, "set_customer_user_id", appsflyer_set_customer_user_id("demo_player_42"), __af_want(AppsFlyerStatus.Ok, AppsFlyerStatus.Ok));

    // events: argument checks, then real ones (before start they wait in the SDK's queue)
    __af_check_status(_r, "log_event refuses an empty name", appsflyer_log_event("", "{}"),
        __af_want(AppsFlyerStatus.InvalidArgument, AppsFlyerStatus.InvalidArgument));
    __af_check_status(_r, "log_event refuses values that are not a JSON object", appsflyer_log_event("af_level_achieved", "[1,2]"),
        __af_want(AppsFlyerStatus.InvalidArgument, AppsFlyerStatus.InvalidArgument));
    __af_check_status(_r, "log_event", appsflyer_log_event("af_level_achieved", json_stringify({ af_level: 3, af_score: 1200 })),
        __af_want(AppsFlyerStatus.Ok, AppsFlyerStatus.Ok));
    __af_check_status(_r, "log_event with no values", appsflyer_log_event("af_tutorial_completion", ""),
        __af_want(AppsFlyerStatus.Ok, AppsFlyerStatus.Ok));
    __af_check_status(_r, "log_revenue_event refuses an empty currency", appsflyer_log_revenue_event("af_purchase", 1.99, "", "{}"),
        __af_want(AppsFlyerStatus.InvalidArgument, AppsFlyerStatus.InvalidArgument));
    __af_check_status(_r, "log_revenue_event", appsflyer_log_revenue_event("af_purchase", 1.99, "USD", json_stringify({ af_content_id: "gems_100", af_quantity: 1 })),
        __af_want(AppsFlyerStatus.Ok, AppsFlyerStatus.Ok));
    __af_check_status(_r, "log_ad_revenue refuses mediation 99", appsflyer_log_ad_revenue("admob", 99, "USD", 0.002, "{}"),
        __af_want(AppsFlyerStatus.InvalidArgument, AppsFlyerStatus.NotSupported));
    __af_check_status(_r, "log_ad_revenue", appsflyer_log_ad_revenue("googleadmob", AppsFlyerMediationNetwork.GoogleAdMob, "USD", 0.002, json_stringify({ ad_unit: "demo_banner", country: "US" })),
        __af_want(AppsFlyerStatus.Ok, AppsFlyerStatus.NotSupported));

    var _id = appsflyer_get_appsflyer_id();
    if (_kind == "mobile") __af_check(_r, "get_appsflyer_id after init", is_string(_id) && _id != "", _id);
    else __af_check(_r, "get_appsflyer_id is a string", is_string(_id), (_id == "") ? "(empty)" : _id);

    // start and the calls whose callbacks must run exactly once (af_checks_async waits for them)
    __af_check_status(_r, "start", af_demo_start(), __af_want(AppsFlyerStatus.Ok, AppsFlyerStatus.Ok));
    __af_check(_r, "is_started", appsflyer_is_started() == (_kind != "desktop"), string(appsflyer_is_started()));
    __af_check_status(_r, "log_event_ex", appsflyer_log_event_ex("af_content_view", json_stringify({ af_content_id: "shop" }), function(_res)
    {
        global.af_cb.event_ex++;
        global.af_event_ex_result = _res;
    }), __af_want(AppsFlyerStatus.Ok, AppsFlyerStatus.Ok));
    __af_check_status(_r, "validate_and_log_purchase", appsflyer_validate_and_log_purchase(AppsFlyerPurchaseType.OneTimePurchase, "demo_gems_100", "demo-purchase-token", "{}", function(_res)
    {
        global.af_cb.validate++;
        global.af_validate_result = _res;
    }), __af_want(AppsFlyerStatus.Ok, AppsFlyerStatus.NotSupported));
    return _r;
}

/// The callbacks' checks. Returns undefined while it still waits (up to 60 s for AppsFlyer's server, then 3 s more
/// to catch a second call), then the checks.
function af_checks_async(_elapsed_ms)
{
    var _cb = global.af_cb;
    var _ios = (af_platform_kind() == "mobile") && (os_type == os_ios);
    var _all = _cb.start_early >= 1 && _cb.start >= 1 && _cb.event_ex >= 1 && _cb.validate >= 1 && (_ios || _cb.att >= 1);
    if (_all && global.af_async_done_at < 0) global.af_async_done_at = _elapsed_ms;
    var _until = (global.af_async_done_at >= 0) ? global.af_async_done_at + 3000 : 60000;
    if (_elapsed_ms < _until) return undefined;

    var _r = [];
    var _once = function(_r, _name, _count, _detail) { __af_check(_r, _name + " callback ran exactly once", _count == 1, $"{_count} calls; {_detail}"); };
    var _req = function(_res) { return is_undefined(_res) ? "-" : $"success={_res.success} code={_res.error_code} '{_res.error_message}'"; };
    _once(_r, "start before init", _cb.start_early, _req(global.af_start_early_result));
    __af_check(_r, "start before init reported a failure", !is_undefined(global.af_start_early_result) && !global.af_start_early_result.success, _req(global.af_start_early_result));
    _once(_r, "start", _cb.start, _req(global.af_start_result));
    if (af_platform_kind() == "desktop")
        __af_check(_r, "start reported a failure (no SDK)", !is_undefined(global.af_start_result) && !global.af_start_result.success, _req(global.af_start_result));
    _once(_r, "log_event_ex", _cb.event_ex, _req(global.af_event_ex_result));
    _once(_r, "validate_and_log_purchase", _cb.validate, is_undefined(global.af_validate_result) ? "-" : $"success={global.af_validate_result.success} code={global.af_validate_result.error_code} '{global.af_validate_result.error_message}'");
    if (af_platform_kind() != "mobile")
        __af_check(_r, "validate_and_log_purchase reported a failure", !is_undefined(global.af_validate_result) && !global.af_validate_result.success, "");
    if (!_ios)
    {
        _once(_r, "request_tracking_authorization", _cb.att, $"status {global.af_att_result}");
        __af_check(_r, "request_tracking_authorization gave Unavailable", global.af_att_result == AppsFlyerAttStatus.Unavailable, string(global.af_att_result));
    }
    // listeners: may run any number of times (not with placeholder keys on desktop / web)
    if (af_platform_kind() != "mobile") __af_check(_r, "listeners never ran (no attribution here)", _cb.conversion == 0 && _cb.deep_link == 0, $"conversion {_cb.conversion}, deep link {_cb.deep_link}");
    else __af_check(_r, "listeners (information)", true, $"conversion data {_cb.conversion}x, deep link {_cb.deep_link}x (placeholder keys: AppsFlyer may answer with an error or not at all)");

    // stop / resume, last (stopping while start runs could swallow its answer)
    var _kind = af_platform_kind();
    __af_check_status(_r, "stop(true)", appsflyer_stop(true), __af_want(AppsFlyerStatus.Ok, AppsFlyerStatus.Ok));
    __af_check(_r, "is_stopped after stop(true)", appsflyer_is_stopped() == (_kind != "desktop"), string(appsflyer_is_stopped()));
    __af_check_status(_r, "log_event while stopped", appsflyer_log_event("af_level_achieved", "{}"), __af_want(AppsFlyerStatus.Stopped, AppsFlyerStatus.Stopped));
    __af_check_status(_r, "stop(false)", appsflyer_stop(false), __af_want(AppsFlyerStatus.Ok, AppsFlyerStatus.Ok));
    __af_check(_r, "not stopped after stop(false)", !appsflyer_is_stopped(), string(appsflyer_is_stopped()));
    return _r;
}
