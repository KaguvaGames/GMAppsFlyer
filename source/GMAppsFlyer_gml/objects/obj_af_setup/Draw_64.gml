af_draw_header("Setup and privacy", "The demo calls af_demo_init() (scr_af_demo_checks) when it starts: listeners, init; then start. A game starts after its consent screen.");
var _x = 40, _y = 80;
af_ui_panel(_x - 16, _y - 12, 700, 470);
var _keys = af_demo_keys();
var _att = appsflyer_get_tracking_authorization_status();
_y = af_ui_rows(_x, _y, [
    ["platform", af_platform_name()],
    ["version", appsflyer_get_version()],
    ["SDK", appsflyer_get_sdk_version()],
    ["keys", _keys.real ? "from the extension's options" : "placeholders (AppsFlyer refuses them)"],
    ["dev key", (string_length(_keys.dev_key) > 6) ? string_copy(_keys.dev_key, 1, 4) + "..." : _keys.dev_key],
    ["app id (iOS)", _keys.app_id],
    ["initialized", appsflyer_is_initialized() ? "yes" : "no"],
    ["started", appsflyer_is_started() ? "yes" : "no"],
    ["stopped", appsflyer_is_stopped() ? "yes" : "no"],
    ["AppsFlyer id", appsflyer_get_appsflyer_id()],
    ["start callback", is_undefined(global.af_start_result) ? "(not yet)" : (global.af_start_result.success ? "success" : $"failed ({global.af_start_result.error_code}) {global.af_start_result.error_message}")],
    ["ATT status", af_att_name(_att)],
    ["consent", $"gdpr {consent[0]}, data usage {consent[1]}, ads personalization {consent[2]}, ad storage {consent[3]}  (-1 unknown)"],
], 180, 26, 500);

user_id = af_ui_field(_x, _y + 10, 400, "Customer user id", user_id, "uid");
if (af_ui_button(_x + 420, _y + 32, 220, 32, "Set customer user id")) af_demo_did("appsflyer_set_customer_user_id", appsflyer_set_customer_user_id(user_id));

var _bx = 780, _by = 80, _bw = 440;
if (af_ui_button(_bx, _by, _bw, 40, "Start again (appsflyer_start)")) af_demo_start();
_by += 52;
if (af_ui_button(_bx, _by, _bw / 2 - 6, 40, "Stop (stop(true))")) af_demo_did("appsflyer_stop(true)", appsflyer_stop(true));
if (af_ui_button(_bx + _bw / 2 + 6, _by, _bw / 2 - 6, 40, "Resume (stop(false))")) af_demo_did("appsflyer_stop(false)", appsflyer_stop(false));
_by += 52;
if (af_ui_button(_bx, _by, _bw / 2 - 6, 40, "Anonymize on")) af_demo_did("appsflyer_anonymize_user(true)", appsflyer_anonymize_user(true));
if (af_ui_button(_bx + _bw / 2 + 6, _by, _bw / 2 - 6, 40, "Anonymize off")) af_demo_did("appsflyer_anonymize_user(false)", appsflyer_anonymize_user(false));
_by += 60;
af_ui_text(_bx, _by, "Consent (DMA) of a player under GDPR", AF_COL_DIM); _by += 26;
if (af_ui_button(_bx, _by, _bw / 2 - 6, 40, "GDPR: agreed"))
{
    consent = [AppsFlyerConsentValue.Yes, AppsFlyerConsentValue.Yes, AppsFlyerConsentValue.Yes, AppsFlyerConsentValue.Yes];
    af_demo_did("appsflyer_set_consent", appsflyer_set_consent(consent[0], consent[1], consent[2], consent[3]));
}
if (af_ui_button(_bx + _bw / 2 + 6, _by, _bw / 2 - 6, 40, "GDPR: refused"))
{
    consent = [AppsFlyerConsentValue.Yes, AppsFlyerConsentValue.No, AppsFlyerConsentValue.No, AppsFlyerConsentValue.No];
    af_demo_did("appsflyer_set_consent", appsflyer_set_consent(consent[0], consent[1], consent[2], consent[3]));
}
_by += 52;
if (af_ui_button(_bx, _by, _bw, 40, "Read the TCF string of the game's CMP")) af_demo_did("appsflyer_enable_tcf_data_collection(true)", appsflyer_enable_tcf_data_collection(true));
_by += 60;
af_ui_text(_bx, _by, "iOS: App Tracking Transparency", AF_COL_DIM); _by += 26;
if (af_ui_button(_bx, _by, _bw, 40, "Ask for tracking (ATT prompt)"))
{
    af_demo_did("appsflyer_request_tracking_authorization", appsflyer_request_tracking_authorization(function(_status)
    {
        global.af_last_message = "ATT answer: " + af_att_name(_status);
        global.af_last_ok = (_status == AppsFlyerAttStatus.Authorized);
    }));
}
