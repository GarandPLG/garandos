_: let
  iamge = ["org.gnome.Loupe.desktop"];
  video = ["io.github.diegopvlk.Cine.desktop"];
  audio = ["org.gnome.Decibels.desktop"];
  zed = ["dev.zed.Zed.desktop"];
  office = ["onlyoffice-desktopeditors.desktop"];
in {
  xdg = {
    mime.enable = true;
    configFile."mimeapps.list".force = true;
    mimeApps = {
      enable = true;
      defaultApplications = {
        # File Manager
        "inode/directory" = ["dev.noctalia.luciole.desktop"];

        # Web Browser
        "x-scheme-handler/http" = ["helium.desktop"];
        "x-scheme-handler/https" = ["helium.desktop"];

        # Image
        "image/apng" = iamge;
        "image/avif" = iamge;
        "image/bmp" = iamge;
        "image/gif" = iamge;
        "image/heic" = iamge;
        "image/heif" = iamge;
        "image/jp2" = iamge;
        "image/jpeg" = iamge;
        "image/jxl" = iamge;
        "image/png" = iamge;
        "image/qoi" = iamge;
        "image/svg+xml" = iamge;
        "image/svg+xml-compressed" = iamge;
        "image/tiff" = iamge;
        "image/vnd.microsoft.icon" = iamge;
        "image/webp" = iamge;
        "image/x-dds" = iamge;
        "image/x-exr" = iamge;
        "image/x-jp2-codestream" = iamge;
        "image/x-portable-anymap" = iamge;
        "image/x-portable-bitmap" = iamge;
        "image/x-portable-graymap" = iamge;
        "image/x-portable-pixmap" = iamge;
        "image/x-qoi" = iamge;
        "image/x-tga" = iamge;
        "image/x-win-bitmap" = iamge;
        "image/x-xbitmap" = iamge;
        "image/x-xpixmap" = iamge;

        # Video
        "video/3gpp" = video;
        "video/mp2t" = video;
        "video/mp4" = video;
        "video/mpeg" = video;
        "video/ogg" = video;
        "video/quicktime" = video;
        "video/vnd.avi" = video;
        "video/webm" = video;
        "video/x-flv" = video;
        "video/x-m4v" = video;
        "video/x-matroska" = video;
        "video/x-ms-wmv" = video;
        "video/x-msvideo" = video;

        # Audio
        "audio/aac" = audio;
        "audio/flac" = audio;
        "audio/mp4" = audio;
        "audio/mpeg" = audio;
        "audio/ogg" = audio;
        "audio/opus" = audio;
        "audio/vnd.wave" = audio;
        "audio/wav" = audio;
        "audio/webm" = audio;
        "audio/x-m4a" = audio;
        "audio/x-opus+ogg" = audio;
        "audio/x-vorbis+ogg" = audio;
        "audio/x-wav" = audio;

        # Text and source code
        "application/json" = zed;
        "application/toml" = zed;
        "application/typescript" = zed;
        "application/xhtml+xml" = zed;
        "application/xml" = zed;
        "application/yaml" = zed;
        "text/css" = zed;
        "text/html" = zed;
        "text/javascript" = zed;
        "text/markdown" = zed;
        "text/plain" = zed;
        "text/rust" = zed;
        "text/x-c++hdr" = zed;
        "text/x-c++src" = zed;
        "text/x-chdr" = zed;
        "text/x-csrc" = zed;
        "text/x-ini" = zed;
        "text/x-java" = zed;
        "text/x-log" = zed;
        "text/x-lua" = zed;
        "text/x-nix" = zed;
        "text/x-python" = zed;
        "text/x-python3" = zed;
        "text/x-rust" = zed;
        "text/x-shellscript" = zed;

        # Documents
        "application/msword" = office;
        "application/pdf" = office;
        "application/rtf" = office;
        "application/vnd.ms-excel" = office;
        "application/vnd.ms-powerpoint" = office;
        "application/vnd.oasis.opendocument.presentation" = office;
        "application/vnd.oasis.opendocument.spreadsheet" = office;
        "application/vnd.oasis.opendocument.text" = office;
        "application/vnd.openxmlformats-officedocument.presentationml.presentation" = office;
        "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet" = office;
        "application/vnd.openxmlformats-officedocument.wordprocessingml.document" = office;
        "text/csv" = office;
      };
    };
  };
}
