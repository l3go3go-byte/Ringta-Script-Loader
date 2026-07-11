local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")

local function Notify(gameName, text, duration)
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = "Loader | " .. gameName,
            Text = text,
            Duration = duration or 5
        })
    end)
end

local Games = {
    [7018190066] = {
        Name = "Dead Rails",
        Enabled = true,
        URL = "https://raw.githubusercontent.com/erewe23/deadrailsring.github.io/refs/heads/main/ringta.lua",
        Discord = "https://discord.gg/ringta"
    },

    [7008097940] = {
        Name = "Ink Game",
        Enabled = false,
        URL = "https://raw.githubusercontent.com/wefwef34/inkgames.github.io/refs/heads/main/ringta.lua",
        Discord = "https://discord.gg/ringta"
    }
}

local gameConfig = Games[game.GameId]

if not gameConfig then
    Notify("Unknown Game", "No script available for this game.", 5)
    return
end

if gameConfig.Enabled then
    local ok, err = pcall(function()
        loadstring(game:HttpGet(gameConfig.URL))()
    end)

    if not ok then
        Notify(gameConfig.Name, "Failed to load script!", 5)
        warn(err)
    end
else
    if setclipboard then
        pcall(function()
            setclipboard(gameConfig.Discord)
        end)
    end

    Notify(gameConfig.Name, "Script is under maintenance! Discord copied.", 3)

    task.wait(3)

    local player = Players.LocalPlayer
    if player then
        pcall(function()
            player:Kick("This script is under maintenance.\nDiscord invite has been copied to your clipboard to view status.")
        end)
    end
end
