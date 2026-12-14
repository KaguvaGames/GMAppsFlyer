// Footer: version, state, the last call's result
var _w = display_get_gui_width(), _h = display_get_gui_height();
draw_set_colour(c_black);
draw_set_alpha(0.6);
draw_rectangle(0, _h - 30, _w, _h, false);
draw_set_alpha(1);
var _left = "";
if (global.af_ok)
{
    var _state = appsflyer_is_started() ? (appsflyer_is_stopped() ? "stopped" : "started") : (appsflyer_is_initialized() ? "initialized" : "not initialized");
    _left = af_platform_name() + "  |  " + _state + (global.af_real_keys ? "  |  your keys" : "  |  placeholder keys");
    af_ui_text(12, _h - 25, _left, AF_COL_DIM);
}
if (global.af_last_message != "") af_ui_text(_w - 12, _h - 25, af_fit(global.af_last_message, _w - string_width(_left) - 60), global.af_last_ok ? AF_COL_OK : AF_COL_BAD, fa_right);
