local awful = require("awful")
local M = {}

function M.autostart()
    awful.spawn.with_shell("picom --backend glx --daemon")
    awful.spawn.with_shell("pgrep -u $USER -x v2rayN >/dev/null || v2rayN")

    -- local apps = {
    --     { cmd = "firefox",  check = "firefox-bin" },
    --     { cmd = "steam",    check = "steam" },
    --     { cmd = "spotify",  check = ".spotify-wrappe" },
    --     { cmd = "vesktop",  check = "electron" },
    --     { cmd = "obsidian", check = "obsidian" },
    --     { cmd = "code",     check = "code" },
    --     { cmd = "Telegram", check = "Telegram"}
    -- }

    -- for _, app in ipairs(apps) do
    --     awful.spawn.with_shell("sleep 3 && " .. app.cmd)
    -- end
end

return M