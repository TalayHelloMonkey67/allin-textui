local isVisible = false
local currentId = nil
local currentText = nil
local currentKey = nil

local function ShowTextUI(text, key, id)
    local keyLabel = tostring(key or Config.DefaultKey or 'E')
    local textStr = tostring(text or '')
    local uid = id or 'default'

    if isVisible and currentId == uid and currentText == textStr and currentKey == keyLabel then
        return
    end

    isVisible = true
    currentId = uid
    currentText = textStr
    currentKey = keyLabel

    if Config.PlaySound then
        PlaySoundFrontend(-1, 'NAV_UP_DOWN', 'HUD_FRONTEND_DEFAULT_SOUNDSET', false)
    end

    SendNUIMessage({
        action = 'show',
        text = textStr,
        key = keyLabel,
        position = Config.Position or 'bottom-center',
        accent = Config.AccentColor or '#38bdf8'
    })
end

local function HideTextUI(id)
    if not isVisible then return end
    if id ~= nil and currentId ~= nil and id ~= currentId then return end

    isVisible = false
    currentId = nil
    currentText = nil
    currentKey = nil

    SendNUIMessage({
        action = 'hide'
    })
end

local function PulseTextUI()
    if not isVisible then return end
    SendNUIMessage({
        action = 'pulse'
    })
end

local function IsOpen()
    return isVisible
end

exports('Show', ShowTextUI)
exports('ShowTextUI', ShowTextUI)
exports('Hide', HideTextUI)
exports('HideTextUI', HideTextUI)
exports('Pulse', PulseTextUI)
exports('IsOpen', IsOpen)

RegisterNetEvent('allin_textui:show', function(text, key, id)
    ShowTextUI(text, key, id)
end)

RegisterNetEvent('allin_textui:hide', function(id)
    HideTextUI(id)
end)

AddEventHandler('onResourceStop', function(resName)
    if resName == GetCurrentResourceName() and isVisible then
        SendNUIMessage({ action = 'hide' })
    end
end)
