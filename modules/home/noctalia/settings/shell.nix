{username, ...}: {
  programs.noctalia.settings.shell = {
    avatar_path = "/home/${username}/.config/face.jpg";
    corner_radius_scale = 2.0;
    lang = "pl";
    launch_apps_as_systemd_services = true;
    screen_time_enabled = true;
    time_format = "{:%H:%M:%S}";
    panel.open_near_click_control_center = true;
    screen_corners.enabled = true;
    screenshot.confirm_region = true;
    polkit_agent = true;
    umbriel_overview_type_to_launch_enabled = true;
    umbriel_overview_close_on_launch_enabled = true;
    umbriel_audio_provider_enabled = true;
  };
}
