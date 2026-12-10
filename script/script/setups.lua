local errorhandler = require "script.lib.layer3.errorhandler"
vanilla_model.PLAYER:setVisible(false)
local olderrs = -1
local ping = require("script.requires")["layer2"].ping
local lang = require("script.i18n").get
events.TICK:register(function()
    if _G.errors.handler.count + _G.errors.errorTotal ~= olderrs then
        local lastmsg = {}
        local hoverdmsg = ""
        if player:getName() == "ikurakorogaru" or player:getName() == "tarakotodomaru" then
            hoverdmsg = hoverdmsg ..
                [=[
§8-- my data
§5local §faccounts = §5{§b"ikurakorogaru" §f, §b"tarakotodomaru"§5}
§5local §fpronouns = §b"any"
§5local §flanguages = §5{§b"Japanese(native)" §8--[[, "English(partial <=1%)"]]§5}
§5local §ftimezone = §b"UTC+9"

§8-- licenses
]=]
        else
            hoverdmsg = hoverdmsg ..
                [=[
§5local §foriginal_creator = §5{§b"ikurakorogaru" §f, §b"tarakotodomaru"§5}
]=]
        end
        hoverdmsg = hoverdmsg .. [=[
§5local §flicense = §b"MIT"

§8-- others
§5local §favatar_repo = §b"https://github.com/ikurakorogaru/ikurakorogaru_v2"
]=]
        if _G.errors.errorTotal + _G.errors.handler.count == 0 then
            if player:getName() == "tarakotodomaru" or player:getName() == "ikurakorogaru" then
                lastmsg = { text = " iCantEngrish", color = "dark_gray" }
            else
                lastmsg = { text = "" }
            end
        else
            lastmsg = {
                text = " ScriptErrs: " .. _G.errors.errorTotal + _G.errors.handler.count,
                color =
                "dark_red",
            }
        end
        renderer:setShadowRadius(0)
        nameplate.LIST:setText(toJson({
            {
                text = player:getName() .. ":banana_rotata_z:",
                hoverEvent = {
                    action = "show_text",
                    contents = {
                        text = hoverdmsg,
                    },
                },
            }, lastmsg,
        }))
        nameplate.CHAT:setText(toJson({
            {
                text = player:getName(),
                hoverEvent = {
                    action = "show_text",
                    contents = {
                        text = hoverdmsg,
                    },
                },
            },
        }))
        olderrs = _G.errors.handler.count + _G.errors.errorTotal
    end


    errorhandler.errorhandler("command.run", true, false, function()
        if ping.get("commanddata.run.ping") ~= nil then
            local runstr = ping.get("commanddata.run.ping")
            ping.set("commanddata.run.ping", nil, true)
            (load(runstr))()
        end
    end)
end)

ping.set("command.run", (function(...)
    local args = { ... }
    if #args <= 1 then
        return lang().command.not_enough_args
    end
    if args[1] == "true" then
        table.remove(args, 1)
        ping.set("commanddata.run.ping", table.concat(args, " "), true)
    elseif args[1] == "false" then
        table.remove(args, 1)
        (load(table.concat(args, " ")))()
    end
end), true)
ping.set("command.time", (function()
    local time = client.getDate()
    return "\n" ..
        string.format(lang().command.time, time.year, time.month, time.day, time.hour, time.minute,
            time.second, time.millisecond)
end), true)
ping.set("command.getpinglog", (function(...)
    return ping.debug.getPingLog()
end), true)
