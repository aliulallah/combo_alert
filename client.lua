local QBCore = exports['qb-core']:GetCoreObject()

RegisterNetEvent('duyuru-gonder', function(msg, senderName, customColor)
    local volume = (Config and Config.FRL and Config.FRL.Volume) or 0.6

    SendNUIMessage({
        type    = "alert",
        enable  = true,
        issuer  = "DUYURU",
        message = msg or "",
        sender  = senderName or "YETKİLİ",
        color   = customColor,
        volume  = volume
    })
end)

RegisterNetEvent('duyuru-ticker', function(msg, senderName, customColor)
    SendNUIMessage({
        type = "auto-alert",
        message = msg,
        sender = senderName,
        color = customColor
    })
end)

RegisterNetEvent('duyuru-menu', function()
    local input = lib.inputDialog('Duyuru Gönder', {
        {
            type = 'textarea', 
            label = 'Duyuru Mesajı', 
            description = 'Göndermek istediğiniz duyuru metnini ve resim linkini (opsiyonel) buraya girin. (sadece hizliresim.com)',
            required = true,
            min = 1,
            max = 1000
        }
    })

    if not input then return end

    local yazi = input[1] or ""

    if yazi:gsub("%s+", "") == "" then
        return QBCore.Functions.Notify('Mesaj girmelisin!', 'error')
    end

    TriggerServerEvent("duyuru-gonder:sv", yazi)
end)

RegisterNetEvent('duyuru-gecmisi-ac', function(history)
    SetNuiFocus(true, true)
    SendNUIMessage({
        type = "showHistory",
        history = history
    })
end)

RegisterNUICallback("closeHistory", function(data, cb)
    SetNuiFocus(false, false)
    cb("ok")
end)