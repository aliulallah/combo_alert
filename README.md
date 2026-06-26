# Combo Alert - Modern Duyuru Scripti

QBCore altyapılı, txAdmin tarzı modern bir duyuru sistemidir. Dikeyde az yer kaplar, yatay olarak genişler ve ox_lib ile yetkililere temiz bir arayüz sunar.

## Özellikler

- **Modern UI:** Ekranı boğmayan, txAdmin'den ilham alınmış şık tasarım.
- **Otomatik Resim Algılama:** Mesajın içine koyulan Hizliresim.com linklerini otomatik olarak resme çevirir.
- **Geçmiş Duyurular Sistemi:** Oyuncular `/duyurular` yazarak eski duyurulara ulaşabilir ve atılan resimlere tıklayıp büyütebilir.
- **Otomatik Duyuru Sistemi:** Config üzerinden ayarlanan sürede, random ve tekrarsız duyurular atar.
- **Dikey Kart Modu:** Özellikle otomatik duyurular için ekranın solunda minimal ve şık dikey duyuru kutusu.
- **XSS ve Link Koruması:** Kırık resim linklerinde hata kutusu çıkarır, zararlı kod enjeksiyonlarına karşı tam korumalıdır.
- **Optimize:** 0.00ms değerinde çalışır, sistemi yormaz.

## Gereksinimler

- [qb-core](https://github.com/qbcore-framework/qb-core)
- [ox_lib](https://github.com/overextended/ox_lib)

## Kurulum

1. Klasörü indirin ve sunucunuzun `resources` dizinine atın.
2. `server.cfg` dosyanıza şu satırı ekleyin:
   `ensure combo_alert`
3. Sunucuyu yeniden başlatın veya F8 üzerinden start verin.

## Komutlar

- `/duyuru` - Duyuru gönderme menüsünü açar. (Sadece `god` yetkisine sahip kişiler kullanabilir).
- `/duyurular` - Geçmiş duyurular menüsünü açar. (Tüm oyuncular kullanabilir).

## Developerlar İçin Export Kullanımı

Başka scriptlerin otomasyon duyuru atmasını istiyorsanız aşağıdaki exportu kullanabilirsiniz. Duyurulara özel isim, arka plan rengi verebilir, geçmişe kaydedilip kaydedilmeyeceğini seçebilir ve görseldeki gibi dikey kart modunu açabilirsiniz.

```lua
-- Parametreler: (message, senderName, customColor, saveHistory, useTicker)

-- Basit Kullanım (Klasik modda, geçmişe kaydeder. Gönderen "Sistem" olarak gözükür.)
exports['combo_alert']:SendAnnouncement("Sunucu 10 dakika içerisinde yeniden başlatılacaktır.")

-- Özel Renk ve İsimle Kullanım (Klasik modda, geçmişe kaydeder. Renk "darkred" olur ve Gönderen "LSPD" olarak gözükür.)
exports['combo_alert']:SendAnnouncement("Bölgeyi Boşaltın!", "LSPD", "darkred")

-- Dikey Kart Modunda Kullanım (5. parametre true: Ekranın solunda minimal dikey kutu açar.)
exports['combo_alert']:SendAnnouncement("30 saniye sonra sahipsiz araçlar çekilecektir!", "SİSTEM", "#e67e22", false, true)

-- Geçmişe KAYDETMEMEK İçin
exports['combo_alert']:SendAnnouncement("Spam mesajı", "SİSTEM", "#ffffff", false, false)

-- Geçmişe KAYDETMEK İçin
exports['combo_alert']:SendAnnouncement("Önemli duyuru", "SİSTEM", "#ffffff", true, false)

-- !!!! Dikey Kart Modunda (useTicket) Fotoğraf Atamazsınız.
```
### Normal Duyuru Görünüşü
<img src="https://i.hizliresim.com/r51re75.png" width="800" alt="Duyuru Sistemi">

### Fotoğraflı Duyuru Görünüşü
<img src="https://i.hizliresim.com/9irz61j.png" width="800" alt="Duyuru Sistemi">

### Dikey Kart Modu Görünüşü
<img src="https://i.hizliresim.com/9vjvewv.png" width="800" alt="Duyuru Sistemi">

### Duyuru Geçmişi Görünüşü
<img src="https://i.hizliresim.com/lopcv3d.png" width="800" alt="Duyuru Sistemi">
