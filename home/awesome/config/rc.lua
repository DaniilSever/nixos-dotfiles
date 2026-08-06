pcall(require, "luarocks.loader")

-- Standard awesome library
local gears = require("gears")
local awful = require("awful")
require("awful.autofocus")

local beautiful = require("beautiful") -- Theme handling library

-- Notification library
local naughty = require("naughty")
require("awful.hotkeys_popup.keys")

beautiful.useless_gap = 5

--
-- Global Environment --
terminal = "wezterm"
editor = os.getenv("EDITOR") or "nano"
editor_cmd = terminal .. " -e " .. editor

modkey = "Mod4"
--

beautiful.init(gears.filesystem.get_themes_dir() .. "default/theme.lua")
beautiful.useless_gap = 8

--
-- My Modules --
local startup = require("modules.startup")
local rules = require("modules.rules")
local binds = require("modules.binds")
local wibar = require("modules.wibar")
-- 

-- [ Error ]
if awesome.startup_errors then
    naughty.notify({
        preset = naughty.config.presets.critical,
        title = "Oops, there were errors during startup!",
        text = awesome.startup_errors
    })
end

do
    local in_error = false
    awesome.connect_signal("debug::error",function(err)
        if in_error then return end
        in_error = true

        naughty.notify({
            preset = naughty.config.presets.critical,
            title = "Oops, an error happened!",
            text = tostring(err)
        })
        in_error = false
    end)
end

-- [ Init ]
awful.spawn.with_shell("xrandr --output DisplayPort-0 --left-of DisplayPort-2")

-- [ Set Binds ]
root.keys(gears.table.join(
    binds.systems()
    , binds.action_with_tag()
    , binds.actions_with_index()
    , binds.tag_navigations()
))

-- [ Rules ]
awful.rules.rules = awful.util.table.join(
    awful.rules.rules,
    rules.get_all_client_rules(),
    rules.get_all_floating_client_rules(),
    rules.get_titlebars(),
    rules.get_window_rules_on_1_screen(),
    rules.get_window_rules_on_2_screen(),
    rules.get_steam_rules()
)

wibar.setup()
wibar.connect_signals()

-- [ Startup ]
-- startup.autostart()


-- Не изменено:

-- {{{ Key bindings
-- globalkeys = gears.table.join(globalkeys,
--     awful.key({ modkey, }, "w", function() mymainmenu:show() end,
--         { description = "show main menu", group = "awesome" }),
--     awful.key({ modkey, }, "u", awful.client.urgent.jumpto,
--         { description = "jump to urgent client", group = "client" }),

--     -- awful.key({ modkey,           }, "space", function () awful.layout.inc( 1)                end,
--     --           {description = "select next", group = "layout"}),
--     -- awful.key({ modkey, "Shift" }, "space", function() awful.layout.inc(-1) end,
--     --     { description = "select previous", group = "layout" }),

--     awful.key({ modkey, "Control" }, "n",
--         function()
--             local c = awful.client.restore()
--             -- Focus restored client
--             if c then
--                 c:emit_signal(
--                     "request::activate", "key.unminimize", { raise = true }
--                 )
--             end
--         end,
--         { description = "restore minimized", group = "client" }),

--     -- Prompt
--     awful.key({ modkey }, "r", function() awful.screen.focused().mypromptbox:run() end,
--         { description = "run prompt", group = "launcher" }),

--     awful.key({ modkey }, "x",
--         function()
--             awful.prompt.run {
--                 prompt       = "Run Lua code: ",
--                 textbox      = awful.screen.focused().mypromptbox.widget,
--                 exe_callback = awful.util.eval,
--                 history_path = awful.util.get_cache_dir() .. "/history_eval"
--             }
--         end,
--         { description = "lua execute prompt", group = "awesome" })
-- )
