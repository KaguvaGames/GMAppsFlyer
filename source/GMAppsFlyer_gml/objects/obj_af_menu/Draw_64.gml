var _w = display_get_gui_width();
af_ui_text(_w / 2, 60, "GMAppsFlyer", AF_COL_ACCENT, fa_center);
af_ui_text(_w / 2, 88, global.af_ok ? appsflyer_get_version() : "GMAppsFlyer is not running: see the message below", AF_COL_DIM, fa_center);
af_ui_text(_w / 2, 112, "AppsFlyer mobile attribution for GameMaker.", AF_COL_TEXT, fa_center);
af_ui_text(_w / 2, 136, global.af_real_keys ? "The demo uses the keys in the extension's options."
    : "The demo uses placeholder keys, which AppsFlyer refuses: put yours in the extension's options (TESTING.md).", AF_COL_TEXT, fa_center);
if (af_platform_kind() == "desktop") af_ui_text(_w / 2, 160, "AppsFlyer has no SDK for " + af_platform_name() + ": every call returns NotSupported here.", AF_COL_BAD, fa_center);

var _y = 200;
for (var _i = 0; _i < array_length(pages); _i++)
{
    var _p = pages[_i];
    if (af_ui_button(_w / 2 - 330, _y, 280, 52, string(_i + 1) + ".  " + _p[0]) && global.af_ok) room_goto(_p[1]);
    draw_set_colour(AF_COL_DIM);
    draw_text_ext(_w / 2 - 30, _y + 4, _p[2], 20, 600);
    _y += 68;
}
af_ui_text(_w / 2, _y + 16, "ESC: back / quit.  AppsFlyer SDKs (c) AppsFlyer. This extension is not made or endorsed by AppsFlyer.", AF_COL_DIM, fa_center);
