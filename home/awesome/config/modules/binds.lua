local awesome = awesome
local client = client
local menubar = require("menubar")
local awful = require("awful")
local gears = require("gears")
local hotkeys_popup = require("awful.hotkeys_popup")

local naughty = require("naughty")

local M = {}

function M.systems()
    return gears.table.join(
        awful.key({ modkey, }, "s",                   hotkeys_popup.show_help,                        { description = "Show Help", group = "System" })
        , awful.key({ modkey, "Control", }, "r",      awesome.restart,                                { description = "Reload awesome", group = "System" })
        , awful.key({ modkey, "Control", }, "q",      awesome.quit,                                   { description = "Quit awesome", group = "System" })
        , awful.key({ modkey, }, "Return",            function() awful.spawn(terminal) end,           { description = "Open a terminal", group = "System" })
        , awful.key({ modkey, }, "p",                 function() menubar.show() end,                  { description = "Show the menubar", group = "System" })
        , awful.key({ modkey, }, "e",                 function() awful.spawn("thunar") end,           { description = "Open filemanager", group = "System" })
        , awful.key({ }, "Print",                     function() awful.spawn("flameshot gui") end,    { description = "Screenshot area", group = "System" })
        , awful.key({ "Control" }, "Print",           function() awful.spawn("flameshot full") end,   { description = "Screenshot full", group = "System" })
    )
end

function M.action_with_tag() 
    return gears.table.join(
        
    ) 
end

function M.actions_with_index()
    return gears.table.join(
        -- movement --
        awful.key({ modkey, }, "j",               function() awful.client.focus.byidx(1) end,                                                            { description = "Focus next by index", group = "Index" })
        , awful.key({ modkey, }, "k",             function() awful.client.focus.byidx(-1) end,                                                           { description = "Focus previous by index", group = "Index" })
        , awful.key({ modkey, "Shift", }, "j",    function() awful.client.swap.byidx(1) end,                                                             { description = "Swap with next client by index", group = "Index" })
        , awful.key({ modkey, "Shift", }, "k",    function() awful.client.swap.byidx(-1) end,                                                            { description = "Swap with previous client by index", group = "Index" })
        , awful.key({ modkey, }, "Tab",           function() awful.client.focus.history.previous() if client.focus then client.focus:raise() end end,    { description="Go back index", group="Index" })
        , awful.key({ modkey, "Control" }, "j",   function() awful.screen.focus_relative(1) end,                                                         { description = "Focus the next screen", group = "Screen" })
        , awful.key({ modkey, "Control" }, "k",   function() awful.screen.focus_relative(-1) end,                                                        { description = "Focus the previous screen", group = "Screen" })

        -- resize --
        , awful.key({ modkey, }, "l",             function() awful.tag.incmwfact(0.05) end,                                                               { description = "increase master width factor", group = "Layout" })
        , awful.key({ modkey, }, "h",             function() awful.tag.incmwfact(-0.05) end,                                                              { description = "decrease master width factor", group = "Layout" })
        
        -- switch --
        , awful.key({ modkey, "Shift" }, "h",     function() awful.tag.incnmaster(1, nil, true) end,                                                      { description = "increase the number of master clients", group = "Layout" })
        , awful.key({ modkey, "Shift" }, "l",     function() awful.tag.incnmaster(-1, nil, true) end,                                                     { description = "decrease the number of master clients", group = "Layout" })
        , awful.key({ modkey, "Control" }, "h",   function() awful.tag.incncol(1, nil, true) end,                                                         { description = "increase the number of columns", group = "Layout" })
        , awful.key({ modkey, "Control" }, "l",   function() awful.tag.incncol(-1, nil, true) end,                                                        { description = "decrease the number of columns", group = "Layout" })
    )
end

function M.tag_navigations()
    local result = gears.table.join(
        awful.key({ modkey, }, "Left", awful.tag.viewprev, { description = "View Previous Tag", group = "Tag" }),
        awful.key({ modkey, }, "Right", awful.tag.viewnext, { description = "View Next Tag", group = "Tag" }),
        awful.key({ modkey, }, "Escape", awful.tag.history.restore, { description = "Go Back", group = "Tag" })
    )

    local keynames = { "1", "2", "3", "4", "5"}

    for i = 1, 5 do
        local idx = i
        result = gears.table.join(result,
            awful.key({ modkey }, keynames[idx],
                function()
                    local s = awful.screen.focused()
                    local tag = s.tags[idx]
                    if tag then tag:view_only() end
                end,
                { description = "Switch on tag #" .. idx, group = "Tag" }
            ),
            awful.key({ modkey, "Shift" }, keynames[idx],
                function()
                    if client.focus then
                        local tag = client.focus.screen.tags[idx]
                        if tag then client.focus:move_to_tag(tag) end
                    end
                end,
                { description = "Move to tag #" .. idx, group = "Tag" }
            )
        )
    end

    return result
end

return M