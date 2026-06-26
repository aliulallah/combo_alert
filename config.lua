Config = Config or {}
Config.FRL = Config.FRL or {}

Config.FRL.Volume = 0.6
Config.FRL.EnableAutoAnnouncements = true -- oto duyuru açma kapama
Config.FRL.IntervalMinutes = 15 -- oto duyuru atma süresi (dakika)

Config.FRL.AutoAnnouncements = {
    -- useTicker: true ise soldan kayan yazı, false ise klasik duyuru mesajı
    -- saveHistory: true ise /duyurular kısmında kaydeder false ise kaydetmez
    { text = "Discord adresimiz: discord.gg/combo", sender = "SİSTEM", color = "#7289DA", saveHistory = false, useTicker = true },
    { text = "Kuralları okumayı unutmayın!", sender = "YÖNETİM", color = "#f1c40f", saveHistory = false, useTicker = true },
    { text = "Sahipsiz araçlar düzenli olarak çekilmektedir.", sender = "ÇEKİCİ", color = "#e67e22", saveHistory = false, useTicker = true },
    { text = "Sunucumuzda hile kullanımı yasaktır.", sender = "SİSTEM", color = "#c0392b", saveHistory = false, useTicker = true }
}