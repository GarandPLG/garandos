{
  lib,
  appimageTools,
  fetchurl,
}: let
  pname = "sonora";
  version = "0.55.1";
  hash = "sha256-oEe4G+ATzIPZqAd0cVTJTiIlauz01O1wyy4dCTDvE/s=";

  src = fetchurl {
    url = "https://github.com/sonorahq/sonora/releases/download/v${version}/sonora-v${version}-x86_64.AppImage";
    sha256 = hash;
  };
  appimageContents = appimageTools.extract {inherit pname version src;};

  iconSize = "256x256";
in
  appimageTools.wrapType2 {
    inherit pname version src;

    extraInstallCommands = ''
      # mv $out/bin/${pname}-${version} $out/bin/${pname}
      install -m 444 -D ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
      install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/${iconSize}/apps/${pname}.png \
        $out/share/icons/hicolor/${iconSize}/apps/${pname}.png
      # substituteInPlace $out/share/applications/${pname}.desktop \
      #   --replace-fail 'Exec=AppRun' 'Exec=${pname}'
    '';

    meta = with lib; {
      description = "A native, familiar music streaming client";
      homepage = "https://github.com/sonorahq/sonora";
      license = licenses.agpl3Plus;
      platforms = ["x86_64-linux"];
      sourceProvenance = with lib.sourceTypes; [binaryNativeCode];
      maintainers = with lib.maintainers; [garand_plg];
    };
  }
