local awful = require("awful")
local beautiful = require("beautiful")

local cbinds = require("modules.cbinds")

local M = {}

function M.get_all_client_rules()
    return {
        {
            rule = {},
            properties = {
                border_width = beautiful.border_width,
                border_color = beautiful.border_normal,
                focus = awful.client.focus.filter,
                raise = true,
                keys = cbinds.get_keys(),
                buttons = cbinds.get_buttons(),
                screen = awful.screen.preferred,
                placement = awful.placement.no_overlap + awful.placement.no_offscreen
            }
        },
    }
end

function M.get_all_floating_client_rules()
    return {
        {
            rule_any = {
                instance = {
                    "DTA",   -- Firefox addon DownThemAll.
                    "copyq", -- Includes session name in class.
                    "pinentry",
                },
                class = {
                    "Arandr",
                    "Blueman-manager",
                    "Gpick",
                    "Kruler",
                    "MessageWin",  -- kalarm.
                    "Sxiv",
                    "Tor Browser", -- Needs a fixed window size to avoid fingerprinting by screen size.
                    "Wpa_gui",
                    "veromix",
                    "xtightvncviewer"
                },

                -- Note that the name property shown in xprop might be set slightly after creation of the client
                -- and the name shown there might not match defined rules here.
                name = {
                    "Event Tester", -- xev.
                },
                role = {
                    "AlarmWindow",   -- Thunderbird's calendar.
                    "ConfigManager", -- Thunderbird's about:config.
                    "pop-up",        -- e.g. Google Chrome's (detached) Developer Tools.
                }
            },
            properties = { floating = true }
        },
    }
end

function M.get_titlebars()
    return {
        {
            rule_any = { type = { "normal", "dialog" }
            },
            properties = { titlebars_enabled = true }
        },
    }
end

function M.get_window_rules_on_2_screen()
    return {
        { rule = { instance = "claude.ai" },
            properties = {
                tag = "1:claude-nix",
                screen = 2,
                floating = false,
                width = 542,
            }
        }
        , {
            rule = { class = "Code" },
            properties = {
                tag = "1:claude-nix",
                screen = 2,
                floating = false,
            }
        }

        , { rule = { class = "steam" },
            properties = {
                tag = "3:game",
                screen = 2,
                floating = true,
                width = 1460,
                height = 860,
                x = 2143,
                y = 126,
            }
        }
    }
end

function M.get_window_rules_on_1_screen()
    return {
        { rule = { class = "Spotify" },
            properties = {
                tag = "1:spotify-telegram",
                screen = 1,
                floating = true,
                width = 858,
                height = 835,
                x = 38,
                y = 142,
            }
        }
        , { rule = { class = "TelegramDesktop" },
            properties = {
                tag = "1:spotify-telegram",
                screen = 1,
                floating = true,
                width = 899,
                height = 790,
                x = 954,
                y = 127,
            }
        }

        , { rule = { class = "vesktop" },                   properties = { tag = "2:vesktop", screen = 1, floating = false } }
        , { rule = { instance = "kanban.sagenet.info" },    properties = { tag = "3:kanban", screen = 1, floating = false } }
        , { rule = { class = "firefox" },                   properties = { tag = "4:firefox", screen = 1, floating = false } }
    , { rule = { class = "obsidian" },                      properties = { tag = "5:note", screen = 1, floating = false} }
        
        
    }
end

function M.get_steam_rules()
    return {
        {
            rule = {},
            properties = {},
            callback = function(c)
                if c.class and (
                        c.class:match("^steam_app_*") or
                        c.class:match("^Steam") or
                        c.class == "steam_default"
                    ) then
                    c:move_to_tag(screen[2].tags[3])
                    c.fullscreen = true
                end
            end
        }
    }
end


return M