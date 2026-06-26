var snd = new Audio("alert.m4a");

function alertAudio(volume){
    snd.volume = volume;
    var playPromise = snd.play();
    if (playPromise !== undefined) {
        playPromise.catch(function(error) { console.log("Ses oynatılamadı."); });
    }
    
    setTimeout(function(){
        $("#announcement-container").removeClass("slide-in").addClass("slide-out");
    }, 11200); 

    setTimeout(function(){
        snd.pause();
        snd.currentTime = 0;
        $("#announcement-container").css("display", "none"); 
        $("#announcement-container").removeClass("slide-out").addClass("slide-in");
    }, 12000);
}

function escapeHtml(text) {
    if (!text) return "";
    return text.toString().replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;").replace(/'/g, "&#039;");
}

function formatMessage(text) {
    if (!text) return "";
    var urlRegex = /(https?:\/\/[^\s]+)/g;
    return text.replace(urlRegex, function(url) {
        if(url.match(/\.(jpeg|jpg|gif|png|webp)/i) || url.includes("discord") || url.includes("imgur") || url.includes("hizliresim")) {
            var errorFallback = "this.outerHTML=`<span style='background:rgba(255, 0, 0, 0.2); padding:5px 10px; border-radius:6px; font-size:12px; border: 1px dashed rgba(255,255,255,0.5); font-weight: bold;'>❌ Resim Açılamadı</span>`";
            return '<img src="' + url + '" class="announcement-image" onerror="' + errorFallback + '">';
        }
        return url; 
    });
}

$(document).ready(function() {
    document.body.style.display = "block";

    window.addEventListener('message', function(event) {
        // 1. Ana Duyuru Sistemi (Pankart)
        if (event.data.type == "alert") {
            var safeMessage = escapeHtml(event.data.message);
            var processedMessage = formatMessage(safeMessage);
            var safeSender = escapeHtml(event.data.sender || "YETKİLİ").toUpperCase();
            
            $('.title').html("SERVER ANNOUNCEMENT &middot; " + safeSender);
            $('.frl_alerter').html(processedMessage);
            
            if (event.data.color) {
                $("#announcement-container").css("background", event.data.color);
            } else {
                $("#announcement-container").css("background", "");
            }
            
            if (event.data.enable) {
                $("#announcement-container").css("display", "flex");
                $("#announcement-container").removeClass("slide-out").addClass("slide-in");
            } else {
                $("#announcement-container").css("display", "none");
            }
            alertAudio(event.data.volume);
        }

        // 2. Yeni Otomatik Ticker Sistemi (Kayan Yazı)
        else if (event.data.type == "auto-alert") {
    var ticker = $("#auto-announcement");
    var content = $("#auto-text");
    
    ticker.css("border-left-color", event.data.color || "#fff");
    
    // Küçük ve modern yapı: Üstte sender, altta mesaj
    content.html('<div class="sender-tag">' + escapeHtml(event.data.sender) + '</div>' + escapeHtml(event.data.message));
    
    ticker.css("display", "flex");
    setTimeout(function() { ticker.addClass("show"); }, 50);
    
    setTimeout(function() {
        ticker.removeClass("show");
        setTimeout(function() { ticker.css("display", "none"); }, 500);
    }, 6000); // 6 saniye yeterli, minimal olsun
}
        
        // 3. Geçmiş Duyurular Menüsü
        else if (event.data.type == "showHistory") {
            var history = event.data.history;
            var html = "";
            for (var i = 0; i < history.length; i++) {
                var safeMsg = escapeHtml(history[i].msg);
                var formattedText = formatMessage(safeMsg);
                var safeSender = escapeHtml(history[i].sender || "YETKİLİ");
                html += `
                    <div class="history-item">
                        <span class="history-time">${history[i].time} &middot; ${safeSender}</span>
                        <div class="history-text">${formattedText}</div>
                    </div>
                `;
            }
            $("#history-list").html(html);
            $("#history-menu").css("display", "flex").hide().fadeIn(300);
        }
    });

    // Modal ve Kapatma İşlemleri
    $("#close-history").click(function() {
        $("#history-menu").fadeOut(300);
        $.post(`https://${GetParentResourceName()}/closeHistory`, JSON.stringify({}));
    });

    $(document).on("click", ".history-text img, .frl_alerter img", function() {
        var src = $(this).attr("src");
        $("#full-image").attr("src", src);
        $("#image-modal").css("display", "flex").hide().fadeIn(300);
    });

    $("#close-modal").click(function() {
        $("#image-modal").fadeOut(300);
    });
    
    $(document).keyup(function(e) {
        if (e.key === "Escape") {
            if ($("#image-modal").is(":visible")) {
                $("#image-modal").fadeOut(300);
            } else if ($("#history-menu").is(":visible")) {
                $("#history-menu").fadeOut(300);
                $.post(`https://${GetParentResourceName()}/closeHistory`, JSON.stringify({}));
            }
        }
    });
});