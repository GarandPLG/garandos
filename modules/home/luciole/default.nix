{
  inputs,
  pkgs,
  ...
}: {
  programs.luciole = {
    enable = true;
    package = pkgs.luciole;
    checkConfig = true;
  };

  imports = [
    inputs.luciole.homeModules.default
    ./colors.nix
    ./settings.nix
  ];
}
