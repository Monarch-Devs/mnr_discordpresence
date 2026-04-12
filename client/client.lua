local config = require 'config.client'

local _customPresence = nil

local function updatePresence()
    local presenceState = ''

    if _customPresence then
        presenceState = _customPresence
    else
        presenceState = ('Players: %d/%d'):format(GlobalState.OnlinePlayers, GlobalState.MaxClients)
    end

    if presenceState == '' then
        return
    end

    SetRichPresence(presenceState)
end

SetDiscordAppId(config.appId)
SetDiscordRichPresenceAsset(config.assets.normal.name)
SetDiscordRichPresenceAssetText(config.assets.normal.text)
SetDiscordRichPresenceAssetSmall(config.assets.small.name)
SetDiscordRichPresenceAssetSmallText(config.assets.small.text)

for _, action in ipairs(config.actions) do
    SetDiscordRichPresenceAction(action.index, action.label, action.url)
end

AddStateBagChangeHandler('OnlinePlayers', 'global', function(_, _, value)
    if not _customPresence and value then
        SetRichPresence(('Players: %d/%d'):format(value, GlobalState.MaxClients or 0))
    end
end)

updatePresence()

-- Sets a custom string instead of player count
---@param message string
exports('EnableCustomPresence', function(message)
    if type(message) ~= 'string' or message == '' then return end

    _customPresence = message

    updatePresence()
end)

-- Removes the custom string and shows back the player count
exports('ResetCustomPresence', function()
    if not _customPresence then return end

    _customPresence = nil

    updatePresence()
end)