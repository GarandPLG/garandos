{
  config,
  username,
  ...
}: let
  colors = config.lib.stylix.colors;
in {
  home.file."/home/${username}/.config/luciole/colors.toml".text = ''
    # Automatic
    [colors]
    primary = "#${colors.base0D}"
    on_primary = "#${colors.base00}"
    primary_container = "#${colors.base09}"
    on_primary_container = "#${colors.base00}"

    secondary = "#${colors.base0E}"
    on_secondary = "#${colors.base00}"
    secondary_container = "#${colors.base01}"
    on_secondary_container = "#${colors.base04}"

    tertiary = "#${colors.base0C}"
    on_tertiary = "#${colors.base00}"
    tertiary_container = "#${colors.base03}"
    on_tertiary_container = "#${colors.base00}"

    error = "#${colors.base08}"
    on_error = "#${colors.base00}"
    error_container = "#${colors.base04}"
    on_error_container = "#${colors.base00}"

    surface = "#${colors.base00}"
    surface_container_low = "#${colors.base00}"
    surface_container = "#${colors.base01}"
    surface_container_high = "#${colors.base01}"
    surface_container_highest = "#${colors.base01}"
    on_surface = "#${colors.base05}"
    on_surface_variant = "#${colors.base04}"

    outline_variant = "#${colors.base03}"
    hover = "#${colors.base0C}"
    on_hover = "#${colors.base00}"
    shadow = "#${colors.base00}"
    scrim = "#${colors.base00}"

    # Dark
    [dark]
    primary = "#${colors.base0D}"
    on_primary = "#${colors.base00}"
    primary_container = "#${colors.base09}"
    on_primary_container = "#${colors.base00}"

    secondary = "#${colors.base0E}"
    on_secondary = "#${colors.base00}"
    secondary_container = "#${colors.base01}"
    on_secondary_container = "#${colors.base04}"

    tertiary = "#${colors.base0C}"
    on_tertiary = "#${colors.base00}"
    tertiary_container = "#${colors.base03}"
    on_tertiary_container = "#${colors.base00}"

    error = "#${colors.base08}"
    on_error = "#${colors.base00}"
    error_container = "#${colors.base04}"
    on_error_container = "#${colors.base00}"

    surface = "#${colors.base00}"
    surface_container_low = "#${colors.base00}"
    surface_container = "#${colors.base01}"
    surface_container_high = "#${colors.base01}"
    surface_container_highest = "#${colors.base01}"
    on_surface = "#${colors.base05}"
    on_surface_variant = "#${colors.base04}"

    outline_variant = "#${colors.base03}"
    hover = "#${colors.base0C}"
    on_hover = "#${colors.base00}"
    shadow = "#${colors.base00}"
    scrim = "#${colors.base00}"

    # Light
    [light]
    primary = "#373f97"
    on_primary = "#ffffff"
    primary_container = "#5058b1"
    on_primary_container = "#d8d9ff"

    secondary = "#595c80"
    on_secondary = "#ffffff"
    secondary_container = "#d2d4fe"
    on_secondary_container = "#585a7f"

    tertiary = "#732b70"
    on_tertiary = "#ffffff"
    tertiary_container = "#8f448a"
    on_tertiary_container = "#ffcdf5"

    error = "#ba1a1a"
    on_error = "#ffffff"
    error_container = "#ffdad6"
    on_error_container = "#93000a"

    surface = "#fbf8ff"
    surface_container_low = "#f5f2fb"
    surface_container = "#efecf5"
    surface_container_high = "#eae7ef"
    surface_container_highest = "#e4e1e9"
    on_surface = "#1b1b21"
    on_surface_variant = "#464652"

    outline_variant = "#c6c5d3"
    hover = "#732b70"
    on_hover = "#ffffff"
    shadow = "#000000"
    scrim = "#000000"
  '';
}
