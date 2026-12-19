{config, ...}: let
  colors = config.lib.stylix.colors;
in {
  programs.umbriel.settings.colors = {
    background = "#${colors.base00}FF";
    text_primary = "#${colors.base05}FF";
    text_muted = "#${colors.base04}FF";
    accent_primary = "#${colors.base0D}FF";
    accent_secondary = "#${colors.base0E}FF";
    warning = "#${colors.base0C}FF";
    error = "#${colors.base08}FF";
    insert_hint = "#${colors.base0D}80";
    backdrop = "#${colors.base00}FF";
    shadow = "#${colors.base00}7F";

    border = {
      focused = "#${colors.base0D}FF";
      unfocused = "#${colors.base01}FF";
      outer = "#${colors.base00}FF";
    };

    overview = {
      background_tint = "#${colors.base00}30";
      workspace_background = "#${colors.base00}44";
      badge = "#${colors.base0D}FF";
    };
  };
}
