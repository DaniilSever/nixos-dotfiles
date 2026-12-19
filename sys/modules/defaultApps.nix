{
    # Установка дефолтных приложений для системы (xdg-mime)
  xdg.mime.defaultApplications = {
    # --- ZenBrowser (Ссылки и PDF) ---
    "text/html" = "app.zen_browser.zen.desktop";
    "x-scheme-handler/http" = "app.zen_browser.zen.desktop";
    "x-scheme-handler/https" = "app.zen_browser.zen.desktop";
    "x-scheme-handler/ftp" = "app.zen_browser.zen.desktop";
    "x-scheme-handler/chrome" = "app.zen_browser.zen.desktop";
    "application/x-extension-htm" = "app.zen_browser.zen.desktop";
    "application/x-extension-html" = "app.zen_browser.zen.desktop";
    "application/x-extension-shtml" = "app.zen_browser.zen.desktop";
    "application/xhtml+xml" = "app.zen_browser.zen.desktop";
    "text/xml" = "app.zen_browser.zen.desktop";
    "application/rss+xml" = "app.zen_browser.zen.desktop";
    "application/atom+xml" = "app.zen_browser.zen.desktop";

    # PDF
    "application/doc" = "ai.storyteller.wordcraft";
    "application/docx" = "ai.storyteller.wordcraft";
    "application/pdf" = "ai.storyteller.pdfcraft";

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
