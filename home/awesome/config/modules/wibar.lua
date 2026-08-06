local awful   = require("awful")
local wibox   = require("wibox")
local gears   = require("gears")
local beautiful = require("beautiful")
local menubar = require("menubar")
local hotkeys_popup = require("awful.hotkeys_popup")

local client = client
local awesome = awesome

local M = {}

-- ── Wallpaper ────────────────────────────────────────────────────────────────
local WALLPAPER = os.getenv("HOME") .. "/Pictures/wallpaper.jpg"

local function set_wallpaper(s)
    if gears.filesystem.file_readable(WALLPAPER) then
        gears.wallpaper.maximized(WALLPAPER, s, true)
    elseif beautiful.wallpaper then
        local wp = beautiful.wallpaper
        if type(wp) == "function" then wp = wp(s) end
        gears.wallpaper.maximized(wp, s, true)
    end
end

-- ── Menu ─────────────────────────────────────────────────────────────────────
local function build_menu()
    local myawesomemenu = {
        { "hotkeys",     function() hotkeys_popup.show_help(nil, awful.screen.focused()) end },
        { "restart",     awesome.restart },
        { "quit",        function() awesome.quit() end },
    }
    return awful.menu({
        items = {
            { "awesome", myawesomemenu, beautiful.awesome_icon },
            { "terminal", terminal },
        }
    })
end

-- ── Taglist buttons ──────────────────────────────────────────────────────────
local taglist_buttons = gears.table.join(
    awful.button({}, 1, function(t) t:view_only() end),
    awful.button({ modkey }, 1, function(t)
        if client.focus then client.focus:move_to_tag(t) end
    end),
    awful.button({}, 3, awful.tag.viewtoggle),
    awful.button({ modkey }, 3, function(t)
        if client.focus then client.focus:toggle_tag(t) end
    end),
    awful.button({}, 4, function(t) awful.tag.viewnext(t.screen) end),
    awful.button({}, 5, function(t) awful.tag.viewprev(t.screen) end)
)

-- ── Tasklist buttons ─────────────────────────────────────────────────────────
local tasklist_buttons = gears.table.join(
    awful.button({}, 1, function(c)
        if c == client.focus then
            c.minimized = true
        else
            c:emit_signal("request::activate", "tasklist", { raise = true })
        end
    end),
    awful.button({}, 3, function()
        awful.menu.client_list({ theme = { width = 250 } })
    end),
    awful.button({}, 4, function() awful.client.focus.byidx(1) end),
    awful.button({}, 5, function() awful.client.focus.byidx(-1) end)
)

-- ── Setup ────────────────────────────────────────────────────────────────────
function M.setup()
    local mymainmenu = build_menu()
    menubar.utils.terminal = terminal

    local mylauncher = awful.widget.launcher({
        image = beautiful.awesome_icon,
        menu  = mymainmenu,
    })

    screen.connect_signal("property::geometry", set_wallpaper)

    awful.screen.connect_for_each_screen(function(s)
        set_wallpaper(s)

        if s.index == 2 then
            local tags = awful.tag({ "1:claude-nix", "2", "3:game" }, s, awful.layout.suit.tile)
            tags[1].selected = false
            tags[2].selected = true
        elseif s.index == 1 then
            local tags = awful.tag({ "1:spotify-telegram", "2:vesktop", "3:kanban", "4:firefox", "5:note" }, s, awful.layout.suit.tile)
            tags[1].selected = false
            tags[3].selected = true
        end

        s.mypromptbox = awful.widget.prompt()

        -- layoutbox
        s.mylayoutbox = awful.widget.layoutbox(s)
        s.mylayoutbox:buttons(gears.table.join(
            awful.button({}, 1, function() awful.layout.inc(1) end),
            awful.button({}, 3, function() awful.layout.inc(-1) end),
            awful.button({}, 4, function() awful.layout.inc(1) end),
            awful.button({}, 5, function() awful.layout.inc(-1) end)
        ))

        -- taglist
        s.mytaglist = awful.widget.taglist {
            screen  = s,
            filter  = awful.widget.taglist.filter.all,
            buttons = taglist_buttons,
        }

        -- tasklist
        s.mytasklist = awful.widget.tasklist {
            screen  = s,
            filter  = awful.widget.tasklist.filter.currenttags,
            buttons = tasklist_buttons,
        }

        -- wibar
        s.mywibox = awful.wibar({
            position = "top",
            screen   = s,
            height   = 28,         -- высота панели
            bg       = "#1e1e2e",  -- цвет фона
            fg       = "#cdd6f4",  -- цвет текста
        })

        s.mywibox:setup {
            layout = wibox.layout.align.horizontal,
            { -- Left
                layout  = wibox.layout.fixed.horizontal,
                spacing = 6,
                mylauncher,
                s.mytaglist,
            },
            s.mytasklist, -- Center
            {             -- Right
                layout  = wibox.layout.fixed.horizontal,
                spacing = 6,
                awful.widget.keyboardlayout(),
                wibox.widget.systray(),
                wibox.widget.textclock(" %H:%M  %d.%m "),
                s.mylayoutbox,
            },
        }
    end)
end

-- {{{ Signals
function M.connect_signals()
    client.connect_signal("manage", function(c)
        if awesome.startup
            and not c.size_hints.user_position
            and not c.size_hints.program_position then
            awful.placement.no_offscreen(c)
        end
    end)

    -- client.connect_signal("request::titlebars", function(c)
    --     local buttons = gears.table.join(
    --         awful.button({}, 1, function()
    --             c:emit_signal("request::activate", "titlebar", { raise = true })
    --             awful.mouse.client.move(c)
    --         end),
    --         awful.button({}, 3, function()
    --             c:emit_signal("request::activate", "titlebar", { raise = true })
    --             awful.mouse.client.resize(c)
    --         end)
    --     )

    --     awful.titlebar(c):setup {
    --         { -- Left
    --             awful.titlebar.widget.iconwidget(c),
    --             buttons = buttons,
    --             layout  = wibox.layout.fixed.horizontal
    --         },
    --         { -- Middle
    --             { align = "center", widget = awful.titlebar.widget.titlewidget(c) },
    --             buttons = buttons,
    --             layout  = wibox.layout.flex.horizontal
    --         },
    --         { -- Right
    --             awful.titlebar.widget.floatingbutton(c),
    --             awful.titlebar.widget.maximizedbutton(c),
    --             awful.titlebar.widget.stickybutton(c),
    --             awful.titlebar.widget.ontopbutton(c),
    --             awful.titlebar.widget.closebutton(c),
    --             layout = wibox.layout.fixed.horizontal()
    --         },
    --         layout = wibox.layout.align.horizontal
    --     }
    -- end)

    client.connect_signal("mouse::enter", function(c)
        c:emit_signal("request::activate", "mouse_enter", { raise = false })
    end)

    client.connect_signal("focus",   function(c) c.border_color = beautiful.border_focus  end)
    client.connect_signal("unfocus", function(c) c.border_color = beautiful.border_normal end)
end
-- }}}

return M
