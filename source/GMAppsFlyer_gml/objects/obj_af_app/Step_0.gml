if (keyboard_check_pressed(vk_escape) || (keyboard_check_pressed(vk_backspace) && global.af_focus == ""))
{
    global.af_focus = "";
    if (room != rm_af_menu) room_goto(rm_af_menu);
    else if (af_platform_kind() == "desktop") game_end();
}

// The callback checks run in every session (the Self-test page shows them), not only in the autotest
if (autotest_phase == 0 && global.af_ok)
{
    var _res = af_checks_async(current_time - init_time);
    if (!is_undefined(_res))
    {
        autotest_failed += log_checks("callbacks", _res);
        autotest_phase = 1;
        if (autotest) global.af_autotest_log($"callback checks done after {current_time - init_time} ms");
    }
}

if (autotest && autotest_phase == 1 && --autotest_timer <= 0)
{
    if (autotest_index >= 0)
    {
        var _name = room_get_name(room);
        if (af_platform_kind() == "desktop") screen_save(game_save_id + "gmappsflyer_autotest_" + _name + ".png");
        global.af_autotest_log($"page {_name}: footer='{global.af_last_message}'");
    }
    autotest_index++;
    if (autotest_index < array_length(autotest_rooms))
    {
        room_goto(autotest_rooms[autotest_index]);
        autotest_timer = 45;
    }
    else
    {
        var _total = array_length(global.af_test_results);
        global.af_autotest_log($"checks: {_total - autotest_failed} passed, {autotest_failed} failed, {_total} total");
        global.af_autotest_log(autotest_failed == 0 ? "done RESULT=PASS" : $"done RESULT=FAIL ({autotest_failed} failed)");
        autotest_phase = 2;
        room_goto(rm_af_tests);
        if (af_platform_kind() == "desktop") game_end();
    }
}
