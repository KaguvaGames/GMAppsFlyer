if (mouse_wheel_down()) scroll = min(scroll + 3, max(0, array_length(global.af_test_results) - 26));
if (mouse_wheel_up()) scroll = max(scroll - 3, 0);
// touch: drag to scroll
if (device_mouse_check_button_pressed(0, mb_left)) drag_y = device_mouse_y_to_gui(0);
if (device_mouse_check_button(0, mb_left) && variable_instance_exists(id, "drag_y"))
{
    var _d = (drag_y - device_mouse_y_to_gui(0)) div 22;
    if (_d != 0) { scroll = clamp(scroll + _d, 0, max(0, array_length(global.af_test_results) - 26)); drag_y = device_mouse_y_to_gui(0); }
}
