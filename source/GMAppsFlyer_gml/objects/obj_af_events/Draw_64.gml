af_draw_header("Events and revenue", "AppsFlyer's predefined event names (af_*) and values; values are JSON text (json_stringify of a struct).");
var _x = 40, _y = 80, _w = 560;
var _send = function(_label, _code) { last_event = _label; return af_demo_did(_label, _code); };

if (af_ui_button(_x, _y, _w, 40, "af_level_achieved {af_level: 3, af_score: 1200}"))
    _send("log_event af_level_achieved", appsflyer_log_event("af_level_achieved", json_stringify({ af_level: 3, af_score: 1200 })));
_y += 52;
if (af_ui_button(_x, _y, _w, 40, "af_tutorial_completion (no values)"))
    _send("log_event af_tutorial_completion", appsflyer_log_event("af_tutorial_completion", ""));
_y += 52;
if (af_ui_button(_x, _y, _w, 40, "af_content_view, with a callback for AppsFlyer's answer"))
{
    _send("log_event_ex af_content_view", appsflyer_log_event_ex("af_content_view", json_stringify({ af_content_id: "shop" }), function(_res)
    {
        global.af_last_message = "af_content_view answer: " + (_res.success ? "accepted" : $"failed ({_res.error_code}) {_res.error_message}");
        global.af_last_ok = _res.success;
    }));
}
_y += 52;
if (af_ui_button(_x, _y, _w, 40, "Revenue: af_purchase 1.99 USD (gems_100)"))
    _send("log_revenue_event af_purchase", appsflyer_log_revenue_event("af_purchase", 1.99, "USD", json_stringify({ af_content_id: "gems_100", af_quantity: 1 })));
_y += 52;
if (af_ui_button(_x, _y, _w, 40, "Bad values: \"[1,2]\" (refused)"))
    _send("log_event with a JSON array", appsflyer_log_event("af_level_achieved", "[1,2]"));

var _bx = 660, _by = 80;
af_ui_text(_bx, _by, "Ad revenue (ROI360 ad revenue connector)", AF_COL_DIM); _by += 26;
if (af_ui_button(_bx, _by, _w, 40, "Banner impression: AdMob, 0.002 USD"))
    _send("log_ad_revenue", appsflyer_log_ad_revenue("googleadmob", AppsFlyerMediationNetwork.GoogleAdMob, "USD", 0.002, json_stringify({ ad_unit: "demo_banner", ad_type: "banner", country: "US" })));
_by += 52;
if (af_ui_button(_bx, _by, _w, 40, "Rewarded: AppLovin MAX via Unity, 0.015 USD"))
    _send("log_ad_revenue", appsflyer_log_ad_revenue("unity", AppsFlyerMediationNetwork.ApplovinMax, "USD", 0.015, json_stringify({ ad_unit: "demo_rewarded", ad_type: "rewarded" })));
_by += 64;
af_ui_text(_bx, _by, "Purchase validation (ROI360): needs a real purchase token", AF_COL_DIM); _by += 26;
if (af_ui_button(_bx, _by, _w, 40, "Validate a demo purchase (AppsFlyer refuses it)"))
{
    _send("validate_and_log_purchase", appsflyer_validate_and_log_purchase(AppsFlyerPurchaseType.OneTimePurchase, "demo_gems_100", "demo-purchase-token", "{}", function(_res)
    {
        global.af_last_message = "validation: " + (_res.success ? "valid" : $"failed ({_res.error_code}) {_res.error_message}");
        global.af_last_ok = _res.success;
    }));
}
_by += 60;
af_ui_panel(_bx - 12, _by, _w + 24, 120);
af_ui_text(_bx, _by + 10, "Last call: " + last_event, AF_COL_TEXT);
af_ui_text(_bx, _by + 36, af_fit(global.af_last_message, _w), global.af_last_ok ? AF_COL_OK : AF_COL_BAD);
af_ui_text(_bx, _by + 70, "Events wait in the SDK until appsflyer_start.", AF_COL_DIM);
af_ui_text(_bx, _by + 92, "appsflyer_stop(true) refuses them.", AF_COL_DIM);
