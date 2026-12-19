{monitorOutput, ...}: {
  programs.umbriel.settings.output = {
    "${monitorOutput}" = {
      mode = "highest_refresh";
      position = [0 0];
      scale = 1.0;
      focus_at_startup = true;
      workspaces = 10;
      direct_scanout = false;
      # vrr = "disabled";
    };
  };
}
