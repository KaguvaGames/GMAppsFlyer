// GMAppsFlyer demo: small immediate-mode UI (Draw GUI only) and the demo's shared helpers.

#macro AF_COL_BG       make_colour_rgb(24, 26, 32)
#macro AF_COL_PANEL    make_colour_rgb(36, 40, 50)
#macro AF_COL_BTN      make_colour_rgb(52, 58, 72)
#macro AF_COL_BTN_HOT  make_colour_rgb(70, 80, 100)
#macro AF_COL_ACCENT   make_colour_rgb(255, 170, 60)
#macro AF_COL_TEXT     make_colour_rgb(230, 232, 238)
#macro AF_COL_DIM      make_colour_rgb(140, 146, 160)
#macro AF_COL_OK       make_colour_rgb(110, 220, 120)
#macro AF_COL_BAD      make_colour_rgb(255, 100, 90)

/// Text for the demo's built-in font, which only has ASCII glyphs: other characters are shown as \uXXXX.
/// (The data is UTF-8; draw it with a font of your game that has the glyphs you need.)
function af_display(_s)
{
    _s = string(_s);
    var _n = string_length(_s);
    var _ascii = true;
    for (var _i = 1; _i <= _n; _i++) if (ord(string_char_at(_s, _i)) > 126) { _ascii = false; break; }
    if (_ascii) return _s;
    var _b = buffer_create(_n * 2, buffer_grow, 1);
    for (var _i = 1; _i <= _n; _i++)
    {
        var _c = string_char_at(_s, _i);
        var _o = ord(_c);
        if (_o > 126) _c = "\\u" + string_lower(string_copy(string(ptr(_o)), string_length(string(ptr(_o))) - 3, 4));
        buffer_write(_b, buffer_text, _c);
    }
    buffer_write(_b, buffer_u8, 0);
    var _r = buffer_peek(_b, 0, buffer_string);
    buffer_delete(_b);
    return _r;
}

/// Cuts `_s` to fit `_w` pixels, with "..."
function af_fit(_s, _w)
{
    if (string_width(_s) <= _w) return _s;
    var _n = string_length(_s);
    while (_n > 1 && string_width(string_copy(_s, 1, _n) + "...") > _w) _n--;
    return string_copy(_s, 1, _n) + "...";
}

function af_ui_text(_x, _y, _text, _col = AF_COL_TEXT, _halign = fa_left)
{
    draw_set_halign(_halign);
    draw_set_valign(fa_top);
    draw_set_colour(_col);
    draw_text(_x, _y, _text);
    draw_set_halign(fa_left);
}

function af_ui_panel(_x, _y, _w, _h)
{
    draw_set_colour(AF_COL_PANEL);
    draw_set_alpha(0.92);
    draw_rectangle(_x, _y, _x + _w, _y + _h, false);
    draw_set_alpha(1);
}

/// A button; returns true on the frame it is clicked. `_on` draws it highlighted (a selected option).
function af_ui_button(_x, _y, _w, _h, _label, _on = false)
{
    var _mx = device_mouse_x_to_gui(0), _my = device_mouse_y_to_gui(0);
    var _hot = point_in_rectangle(_mx, _my, _x, _y, _x + _w, _y + _h);
    draw_set_colour(_on ? AF_COL_ACCENT : (_hot ? AF_COL_BTN_HOT : AF_COL_BTN));
    draw_roundrect_ext(_x, _y, _x + _w, _y + _h, 8, 8, false);
    af_ui_text(_x + _w / 2, _y + (_h - string_height("A")) / 2, _label, _on ? c_black : AF_COL_TEXT, fa_center);
    return _hot && mouse_check_button_pressed(mb_left);
}

/// A one-line text field fed by keyboard_string while it has the focus (click it). Returns the text.
function af_ui_field(_x, _y, _w, _label, _text, _id)
{
    var _mx = device_mouse_x_to_gui(0), _my = device_mouse_y_to_gui(0);
    var _hot = point_in_rectangle(_mx, _my, _x, _y + 22, _x + _w, _y + 54);
    if (mouse_check_button_pressed(mb_left))
    {
        if (_hot) { global.af_focus = _id; keyboard_string = _text; }
        else if (global.af_focus == _id) global.af_focus = "";
    }
    var _focused = global.af_focus == _id;
    if (_focused) _text = string_copy(keyboard_string, 1, 200);
    af_ui_text(_x, _y, _label, AF_COL_DIM);
    draw_set_colour(_focused ? AF_COL_BTN_HOT : AF_COL_BTN);
    draw_rectangle(_x, _y + 22, _x + _w, _y + 54, false);
    if (_focused) { draw_set_colour(AF_COL_ACCENT); draw_rectangle(_x, _y + 22, _x + _w, _y + 54, true); }
    var _caret = (_focused && (current_time div 500) mod 2 == 0) ? "|" : "";
    af_ui_text(_x + 8, _y + 28, _text + _caret, AF_COL_TEXT);
    return _text;
}

/// Label / value rows; returns the y after the last row. `_rows`: array of [label, value].
function af_ui_rows(_x, _y, _rows, _label_w = 210, _row_h = 22, _value_w = 10000)
{
    for (var _i = 0; _i < array_length(_rows); _i++)
    {
        var _v = _rows[_i][1];
        var _s = is_string(_v) ? _v : string(_v);
        af_ui_text(_x, _y, _rows[_i][0], AF_COL_DIM);
        af_ui_text(_x + _label_w, _y, (_s == "") ? "-" : af_fit(af_display(_s), _value_w), (_s == "") ? AF_COL_DIM : AF_COL_TEXT);
        _y += _row_h;
    }
    return _y;
}

/// Title and help line, common to every demo page
function af_draw_header(_title, _help)
{
    af_ui_text(24, 14, _title, AF_COL_ACCENT);
    af_ui_text(24, 38, _help, AF_COL_DIM);
    if (os_type == os_ios || os_type == os_android)   // no ESC key there: a button
    {
        var _bx = display_get_gui_width() - 190;
        draw_set_alpha(0.25);
        draw_roundrect(_bx, 4, _bx + 182, 50, false);
        draw_set_alpha(1);
        af_ui_text(_bx + 91, 14, "Back to menu", AF_COL_DIM, fa_center);
        if (mouse_check_button_pressed(mb_left) && point_in_rectangle(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), _bx, 0, _bx + 190, 54)) room_goto(rm_af_menu);
    }
    else af_ui_text(display_get_gui_width() - 24, 14, "ESC: back to the menu", AF_COL_DIM, fa_right);
}



// ---------------------------------------------------------------------------------------------------------------------
// AppsFlyer demo helpers
// ---------------------------------------------------------------------------------------------------------------------

// PLACEHOLDER keys: AppsFlyer refuses them, so the demo can show every call and every callback without sending
// anything to a real app. For real tests put your own keys in the extension's options (GMAppsFlyer > DevKey,
// iOSAppId, WebDevKey): the demo uses them when they are set (see TESTING.md). Never commit a real key.
#macro AF_DEMO_PLACEHOLDER_DEV_KEY     "GMAppsFlyerPlaceholderKey"
#macro AF_DEMO_PLACEHOLDER_IOS_APP_ID  "000000000"
#macro AF_DEMO_PLACEHOLDER_WEB_DEV_KEY "00000000-0000-4000-8000-000000000000"

/// The extension option `_name` as a string ("" when not set)
function af_option(_name)
{
    var _v = extension_get_option_value("GMAppsFlyer", _name);
    return is_string(_v) ? string_trim(_v) : "";
}

/// true on HTML5
function af_is_web() { return os_browser != browser_not_a_browser; }

/// The dev key and app id the demo passes to appsflyer_init: the extension options when set, else the placeholders.
/// Returns { dev_key, app_id, real } (real = the keys came from the options).
function af_demo_keys()
{
    if (af_is_web())
    {
        var _w = af_option("WebDevKey");
        return { dev_key: (_w != "") ? _w : AF_DEMO_PLACEHOLDER_WEB_DEV_KEY, app_id: "", real: _w != "" };
    }
    var _k = af_option("DevKey"), _a = af_option("iOSAppId");
    return { dev_key: (_k != "") ? _k : AF_DEMO_PLACEHOLDER_DEV_KEY,
             app_id: (os_type == os_ios) ? ((_a != "") ? _a : AF_DEMO_PLACEHOLDER_IOS_APP_ID) : "",
             real: _k != "" };
}

/// AppsFlyerStatus value -> its name
function af_status_name(_code)
{
    switch (_code)
    {
        case AppsFlyerStatus.Ok: return "Ok";
        case AppsFlyerStatus.NotInitialized: return "NotInitialized";
        case AppsFlyerStatus.NotSupported: return "NotSupported";
        case AppsFlyerStatus.InvalidArgument: return "InvalidArgument";
        case AppsFlyerStatus.AlreadyInitialized: return "AlreadyInitialized";
        case AppsFlyerStatus.NoActivity: return "NoActivity";
        case AppsFlyerStatus.Busy: return "Busy";
        case AppsFlyerStatus.Stopped: return "Stopped";
        case AppsFlyerStatus.SdkError: return "SdkError";
    }
    return is_undefined(_code) ? "undefined (extension not available)" : "status " + string(_code);
}

/// AppsFlyerAttStatus value -> its name
function af_att_name(_s)
{
    switch (_s)
    {
        case AppsFlyerAttStatus.Unavailable: return "Unavailable";
        case AppsFlyerAttStatus.NotDetermined: return "NotDetermined";
        case AppsFlyerAttStatus.Restricted: return "Restricted";
        case AppsFlyerAttStatus.Denied: return "Denied";
        case AppsFlyerAttStatus.Authorized: return "Authorized";
    }
    return string(_s);
}

/// AppsFlyerDeepLinkStatus value -> its name
function af_link_status_name(_s)
{
    switch (_s)
    {
        case AppsFlyerDeepLinkStatus.NotFound: return "NotFound";
        case AppsFlyerDeepLinkStatus.Found: return "Found";
        case AppsFlyerDeepLinkStatus.Error: return "Error";
    }
    return string(_s);
}

/// Shows the result of a call in the footer and returns it
function af_demo_did(_what, _code)
{
    global.af_last_message = _what + " -> " + af_status_name(_code) + ((_code == AppsFlyerStatus.Ok) ? "" : ": " + appsflyer_get_last_error());
    global.af_last_ok = (_code == AppsFlyerStatus.Ok);
    return _code;
}

/// The platform name, for the demo's texts
function af_platform_name()
{
    if (af_is_web()) return "HTML5";
    switch (os_type)
    {
        case os_windows: return "Windows";
        case os_macosx: return "macOS";
        case os_linux: return "Linux";
        case os_android: return "Android";
        case os_ios: return "iOS";
    }
    return "os " + string(os_type);
}

/// "mobile" (Android, iOS: the full SDK), "web" (AppsFlyer's Web SDK) or "desktop" (no SDK: every call NotSupported)
function af_platform_kind()
{
    if (af_is_web()) return "web";
    if (os_type == os_android || os_type == os_ios) return "mobile";
    return "desktop";
}
