var _res = global.af_test_results;
var _pass = 0;
for (var _i = 0; _i < array_length(_res); _i++) if (_res[_i].pass) _pass++;
af_draw_header("Self-test", $"{_pass} of {array_length(_res)} checks passed" + ((global.af_async_done_at < 0) ? "  (the callback checks appear once every callback has run, up to 60 s)" : "") + ". Mouse wheel scrolls.");
var _y = 76;
af_ui_panel(24, _y - 8, display_get_gui_width() - 48, 26 * 22 + 16);
for (var _i = scroll; _i < min(array_length(_res), scroll + 26); _i++)
{
    var _c = _res[_i];
    af_ui_text(40, _y, _c.pass ? "PASS" : "FAIL", _c.pass ? AF_COL_OK : AF_COL_BAD);
    af_ui_text(110, _y, af_fit(_c.name, 480), AF_COL_TEXT);
    af_ui_text(600, _y, af_fit(af_display(_c.detail), display_get_gui_width() - 660), AF_COL_DIM);
    _y += 22;
}
