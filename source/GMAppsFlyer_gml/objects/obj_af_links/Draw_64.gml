af_draw_header("Attribution and deep links", "The listeners keep the latest data: a listener set late still gets what arrived before it.");
var _x = 40, _y = 80;
af_ui_panel(_x - 16, _y - 12, 580, 330);
af_ui_text(_x, _y, $"Conversion data ({global.af_cb.conversion} calls)", AF_COL_ACCENT); _y += 30;
var _c = global.af_conversion;
if (is_undefined(_c)) af_ui_text(_x, _y, "(none yet: AppsFlyer sends it after the first start)", AF_COL_DIM);
else _y = af_ui_rows(_x, _y, [
    ["success", _c.success ? "yes" : "no: " + _c.error_message],
    ["first launch", _c.is_first_launch ? "yes" : "no"],
    ["af_status", _c.af_status],
    ["media source", _c.media_source],
    ["campaign", _c.campaign],
    ["all data (JSON)", _c.data_json],
], 160, 26, 380);

var _bx = 660, _by = 80;
af_ui_panel(_bx - 16, _by - 12, 600, 470);
af_ui_text(_bx, _by, $"Deep link ({global.af_cb.deep_link} calls)", AF_COL_ACCENT); _by += 30;
var _l = global.af_deep_link;
if (is_undefined(_l)) af_ui_text(_bx, _by, "(none yet: open the game from a OneLink, see TESTING.md)", AF_COL_DIM);
else _by = af_ui_rows(_bx, _by, [
    ["status", af_link_status_name(_l.status) + ((_l.error_message != "") ? ": " + _l.error_message : "")],
    ["deferred", _l.is_deferred ? "yes (first launch after install)" : "no"],
    ["deep_link_value", _l.deep_link_value],
    ["media source", _l.media_source],
    ["campaign", _l.campaign + " " + _l.campaign_id],
    ["match type", _l.match_type],
    ["af_sub1..5", string_join(", ", _l.af_sub1, _l.af_sub2, _l.af_sub3, _l.af_sub4, _l.af_sub5)],
    ["all data (JSON)", _l.data_json],
], 160, 26, 420);
