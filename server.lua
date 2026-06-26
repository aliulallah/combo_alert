local QBCore = exports['qb-core']:GetCoreObject()

local lastAnnounce = {}
local lastAlert = {}
local announcementHistory = {} 

local function trim(s)
    if type(s) ~= "string" then return "" end
    return (s:gsub("^%s*(.-)%s*$", "%1"))
end

local function rateLimit(map, src, seconds)
    local now = os.time()
    local last = map[src]
    if last and (now - last) < seconds then
        return false
    end
    map[src] = now
    return true
end

RegisterNetEvent("alert:sv", function(msg, msg2)
    local src = source
    if not IsPlayerAceAllowed(src, "command.duyuru") and not IsPlayerAceAllowed(src, "command") then return end
    if not rateLimit(lastAlert, src, 1) then return end

    msg = trim(msg)
    msg2 = trim(msg2)
    if msg == "" and msg2 == "" then return end

    TriggerClientEvent("SendAlert", -1, msg, msg2)
end)

RegisterNetEvent("duyuru-gonder:sv", function(yazi)
    local src = source

    if not IsPlayerAceAllowed(src, "command.duyuru") and not IsPlayerAceAllowed(src, "command") then
        TriggerClientEvent('QBCore:Notify', src, 'Bu işlemi yapmak için yetkiniz yok!', 'error')
        return
    end

    if not rateLimit(lastAnnounce, src, 2) then
        TriggerClientEvent('QBCore:Notify', src, 'Çok hızlı! 2 saniye bekle.', 'error')
        return
    end

    yazi = trim(yazi)
    if yazi == "" then
        TriggerClientEvent('QBCore:Notify', src, 'Mesaj boş olamaz!', 'error')
        return
    end

    if #yazi > 1000 then
        yazi = yazi:sub(1, 1000)
    end

    local senderName = GetPlayerName(src)

    table.insert(announcementHistory, 1, {
        msg = yazi,
        time = os.date("%d.%m.%Y - %H:%M"),
        sender = senderName 
    })

    if #announcementHistory > 50 then
        table.remove(announcementHistory)
    end

    TriggerClientEvent('duyuru-gonder', -1, yazi, senderName, nil)
end)

local function shuffleTable(tbl)
    local n = #tbl
    while n >= 2 do
        local k = math.random(n)
        tbl[n], tbl[k] = tbl[k], tbl[n]
        n = n - 1
    end
    return tbl
end

CreateThread(function()
    local announcements = {}
    
    while true do
        if Config.FRL.EnableAutoAnnouncements then
            if #announcements == 0 then
                for i=1, #Config.FRL.AutoAnnouncements do
                    announcements[i] = Config.FRL.AutoAnnouncements[i]
                end
                announcements = shuffleTable(announcements)
            end

            local data = table.remove(announcements)
            exports['combo_alert']:SendAnnouncement(data.text, data.sender, data.color, data.saveHistory, data.useTicker)
        end

        Wait(Config.FRL.IntervalMinutes * 60000)
    end
end)

QBCore.Commands.Add("duyuru", "Duyuru Gönder", {}, false, function(source)
    TriggerClientEvent('duyuru-menu', source)
end, "god") 

QBCore.Commands.Add("duyurular", "Geçmiş Duyuruları Göster", {}, false, function(source)
    local src = source
    
    if #announcementHistory == 0 then
        TriggerClientEvent('QBCore:Notify', src, 'Henüz geçmiş bir duyuru bulunmuyor.', 'error')
        return
    end

    TriggerClientEvent('duyuru-gecmisi-ac', src, announcementHistory)
end)

exports("SendAnnouncement", function(message, senderName, customColor, saveHistory, useTicker)
    local sender = senderName or "SİSTEM"
    
    if saveHistory ~= false then
        table.insert(announcementHistory, 1, { msg = message, time = os.date("%d.%m.%Y - %H:%M"), sender = sender })
        if #announcementHistory > 50 then table.remove(announcementHistory) end
    end

    if useTicker then
        TriggerClientEvent('duyuru-ticker', -1, message, sender, customColor)
    else
        TriggerClientEvent('duyuru-gonder', -1, message, sender, customColor)
    end
end)
