/// GMAppsFlyer demo app: sets AppsFlyer up, keeps the shared state, draws the footer, runs the autotest.
/// Persistent: lives across every demo room.

global.af_last_message = "";
global.af_last_ok = true;
global.af_focus = "";               // which text field has the keyboard
global.af_test_results = [];        // every self-test check of this run (Self-test page)
global.af_cb = { start_early: 0, start: 0, event_ex: 0, validate: 0, att: 0, conversion: 0, deep_link: 0 };
global.af_start_early_result = undefined;
global.af_start_result = undefined;
global.af_event_ex_result = undefined;
global.af_validate_result = undefined;
global.af_att_result = undefined;
global.af_conversion = undefined;   // the last AppsFlyerConversionData
global.af_deep_link = undefined;    // the last AppsFlyerDeepLinkData
global.af_async_done_at = -1;
global.af_real_keys = false;
global.af_ok = extension_exists("GMAppsFlyer") && is_string(appsflyer_get_version());
window_set_caption("GMAppsFlyer demo");

// Unattended run (CI / test machines): GMAF_AUTOTEST=1, the command-line argument -autotest (HTML5: ?autotest=1 in the
// URL), or AF_DEMO_FORCE_AUTOTEST (set by the Android / iOS test builds, which have no command line) runs the
// self-test, waits for the callbacks, visits every page, saves a screenshot of each to the save folder (desktop),
// writes gmappsflyer_autotest_log.txt there and quits (desktop).
#macro AF_DEMO_FORCE_AUTOTEST false
autotest = AF_DEMO_FORCE_AUTOTEST || environment_get_variable("GMAF_AUTOTEST") != "";
for (var _i = 0; _i <= parameter_count(); _i++) if (string_pos("autotest", string(parameter_string(_i))) > 0) autotest = true;
global.af_autotest = autotest;
autotest_rooms = [rm_af_setup, rm_af_events, rm_af_links, rm_af_tests];
autotest_index = -1;
autotest_timer = 30;
autotest_failed = 0;
autotest_phase = 0;                 // 0 = waiting for the callbacks, 1 = visiting pages, 2 = done
init_time = current_time;

/// Appends a line to <save folder>/gmappsflyer_autotest_log.txt (show_debug_message does not reach -debugoutput)
global.af_autotest_log = function(_line)
{
    show_debug_message("[GMAppsFlyer autotest] " + _line);
    var _f = file_text_open_append(game_save_id + "gmappsflyer_autotest_log.txt");
    file_text_write_string(_f, _line);
    file_text_writeln(_f);
    file_text_close(_f);
};

/// Logs a list of checks; returns how many failed
log_checks = function(_title, _res)
{
    var _failed = 0;
    for (var _i = 0; _i < array_length(_res); _i++)
    {
        var _c = _res[_i];
        array_push(global.af_test_results, _c);
        if (!_c.pass) _failed++;
        if (global.af_autotest) global.af_autotest_log((_c.pass ? "PASS " : "FAIL ") + _title + ": " + _c.name + "  (" + _c.detail + ")");
    }
    return _failed;
};

if (autotest && file_exists(game_save_id + "gmappsflyer_autotest_log.txt")) file_delete(game_save_id + "gmappsflyer_autotest_log.txt");
if (autotest) global.af_autotest_log("start " + af_platform_name() + " ok=" + string(global.af_ok) + " " + (global.af_ok ? appsflyer_get_version() : "extension not available"));

if (global.af_ok)
{
    // The checks that need AppsFlyer not initialized run first (invalid values and pre-init calls only)
    autotest_failed += log_checks("before init", af_checks_before_init());
    var _init = af_demo_init();
    init_time = current_time;
    autotest_failed += log_checks("after init", af_checks_after_init(_init));
    if (autotest) global.af_autotest_log($"sync checks done, {autotest_failed} failed; waiting for the callbacks...");
}
else
{
    global.af_last_message = "GMAppsFlyer is not available on this platform";
    autotest_failed++;
    autotest_phase = 1;
}
