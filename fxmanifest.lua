fx_version 'cerulean'
game 'gta5'

author 'Combo'
description 'Modern Sunucu Duyuru Sistemi'
version '1.0.0'

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua'
}

client_scripts {
    'client.lua'
}

server_scripts {
    'server.lua'
}

ui_page 'ui/index.html'

files {
    'ui/index.html',
    'ui/main.css',
    'ui/main.js',
    'ui/alert.m4a'
}

server_export 'SendAnnouncement'