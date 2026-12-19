local wezterm = require 'wezterm'
local config = wezterm.config_builder()

-- Theme
config.color_scheme = 'Catppuccin Mocha'

-- Font
config.font = wezterm.font('JetBrainsMono Nerd Font')
config.font_size = 13.0
config.line_height = 1.1

-- Rendering
config.front_end = 'WebGpu'
config.max_fps = 100
config.animation_fps = 60

-- Window
config.window_background_opacity = 0.94
config.text_background_opacity = 1.0
config.window_decorations = 'TITLE | RESIZE'
config.adjust_window_size_when_changing_font_size = false

config.window_padding = {
    left = 12,
    right = 12,
    top = 10,
    bottom = 10,
}

-- Tab bar
config.enable_tab_bar = true
config.tab_bar_at_bottom = true
config.use_fancy_tab_bar = false
config.hide_tab_bar_if_only_one_tab = false
config.show_new_tab_button_in_tab_bar = true
config.show_tab_index_in_tab_bar = true
config.tab_max_width = 32

-- Cursor
config.default_cursor_style = 'BlinkingBar'
config.cursor_blink_rate = 650

-- Terminal
config.scrollback_lines = 10000
config.enable_scroll_bar = false
config.audible_bell = 'Disabled'
config.automatically_reload_config = true

return config
