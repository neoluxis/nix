hs.hotkey.bind({ "ctrl", "cmd" }, "t", function()
    local appName = "iTerm"
    local app = hs.application.find(appName)

    if not app then
        -- iTerm2 未运行时直接启动（默认通常会带出一个窗口）
        hs.application.launchOrFocus(appName)
        return
    end

    -- iTerm2 已在运行时：切到前台并新建窗口
    local script = [[
        tell application "iTerm"
            activate
            if (count of windows) = 0 then
                create window with default profile
            else
                create window with default profile
            end if
        end tell
    ]]
    local ok, _, rawErr = hs.osascript.applescript(script)
    if not ok then
        -- 兜底：若 AppleScript 失败，切到前台后模拟 Cmd+N
        app:activate()
        hs.timer.doAfter(0.15, function()
            hs.eventtap.keyStroke({ "cmd" }, "n")
        end)
        hs.alert.show("iTerm AppleScript 失败，已回退 Cmd+N")
    end
end)

-- 使用 Ctrl + Cmd + R 手动重载 Hammerspoon 配置
hs.hotkey.bind({ "ctrl", "cmd" }, "r", function()
    hs.reload()
end)

-- 配置加载完成后的提示（可放在文件最末尾）
hs.alert.show("Hammerspoon 配置已重载")
