{
  inputs,
  system,
  lib,
  config,
  ...
}: {
  options.vice.enable = lib.mkEnableOption "Enable Vice";

  config.services.vice = lib.mkIf config.vice.enable {
    enable = true;
    package = inputs.vice.packages.${system}.default;
    autoStart = false;
  };

  imports = [inputs.vice.nixosModules.default];
}
