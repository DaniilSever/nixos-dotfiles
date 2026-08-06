{
    # Установка дефолтных приложений для системы (xdg-mime)
  xdg.mime.defaultApplications = {
    # --- Firefox (Ссылки и PDF) ---
    "text/html" = "firefox.desktop";
    "x-scheme-handler/http" = "firefox.desktop";
    "x-scheme-handler/https" = "firefox.desktop";
    "x-scheme-handler/ftp" = "firefox.desktop";
    "x-scheme-handler/chrome" = "firefox.desktop";
    "application/x-extension-htm" = "firefox.desktop";
    "application/x-extension-html" = "firefox.desktop";
    "application/x-extension-shtml" = "firefox.desktop";
    "application/xhtml+xml" = "firefox.desktop";
    "text/xml" = "firefox.desktop";
    "application/rss+xml" = "firefox.desktop";
    "application/atom+xml" = "firefox.desktop";
    
    # PDF (открывать прямо в браузере)
    "application/pdf" = "firefox.desktop";

    # --- VLC (Видео) ---
    "video/mp4" = "vlc.desktop";
    "video/mpeg" = "vlc.desktop";
    "video/x-msvideo" = "vlc.desktop";          # .avi
    "video/x-matroska" = "vlc.desktop";         # .mkv
    "video/webm" = "vlc.desktop";
    "video/quicktime" = "vlc.desktop";          # .mov
    "video/x-ms-wmv" = "vlc.desktop";           # .wmv
    "application/x-mpegURL" = "vlc.desktop";    # .m3u8
    "video/MP2T" = "vlc.desktop";               # .ts

    # --- qView (Картинки) ---
    "image/jpg" = "qview.desktop";
    "image/jpeg" = "qview.desktop";
    "image/png" = "qview.desktop";
    "image/gif" = "qview.desktop";
    "image/webp" = "qview.desktop";
    "image/bmp" = "qview.desktop";
    "image/svg+xml" = "qview.desktop";
    "image/tiff" = "qview.desktop";
  };
}