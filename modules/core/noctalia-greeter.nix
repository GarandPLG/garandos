{
  inputs,
  pkgs,
  username,
  config,
  monitorOutput,
  keyboardLayout,
  ...
}: let
  colors = config.lib.stylix.colors;
in {
  services.displayManager = {
    noctalia-greeter = {
      enable = true;
      package = pkgs.noctalia-greeter;
      passwordless-sync-users = [username];

      settings = {
        session.default = "Umbriel";
        user.default = username;

        appearance = {
          hide_logo = true;
          corner_radius_scale = 2.0;
          font_family = "FiraCode Nerd Font Propo";
          scheme = "Synced";
          theme_mode = "dark";

          palette = {
            error = "#${colors.base08}";
            hover = "#${colors.base0C}";
            on_error = "#${colors.base00}";
            on_hover = "#${colors.base00}";
            on_primary = "#${colors.base00}";
            on_secondary = "#${colors.base00}";
            on_surface = "#${colors.base05}";
            on_surface_variant = "#${colors.base04}";
            on_tertiary = "#${colors.base00}";
            outline = "#${colors.base03}";
            primary = "#${colors.base0D}";
            secondary = "#${colors.base0E}";
            shadow = "#000000";
            surface = "#${colors.base00}";
            surface_variant = "#${colors.base01}";
            tertiary = "#${colors.base0C}";
          };

          clock.enable = true;

          wallpaper = {
            fill_mode = "crop";
            path = "${config.stylix.image}";
          };
        };

        output = {
          use_synced_settings = false;
          scales = "${monitorOutput}:1.000";
          transforms = "${monitorOutput}:normal";
        };

        keyboard.layout = keyboardLayout;
      };
    };
  };

  imports = [
    inputs.noctalia-greeter.nixosModules.default
  ];
}
