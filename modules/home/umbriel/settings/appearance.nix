_: {
  programs.umbriel.settings.appearance = {
    border_width = 2;
    corner_radius = 10;

    blur = {
      enabled = true;
      optimized = true;
      radius = 5;
      passes = 3;
    };

    shadow = {
      enabled = true;
      softness = 4;
      offset_x = 0;
      offset_y = 0;
    };
  };
}
