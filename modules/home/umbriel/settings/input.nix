{keyboardLayout, ...}: {
  programs.umbriel.settings.input = {
    tiled_edge_resize = true;
    window_drag_toggle = "floating";
    mod_right_double_click = "maximize";

    mouse.accel_profile = "flat";

    focus = {
      follows_mouse = "sloppy";
      hover_raise_delay_ms = 250;
    };

    cursor = {
      hide_when_typing = true;
      # hardware_cursor = false;
    };

    keyboard = {
      layout = keyboardLayout;
      repeat_delay = 150;
      repeat_rate = 25;
    };

    touchpad = {
      disable_while_typing = true;
      natural_scroll = true;
    };
  };
}
