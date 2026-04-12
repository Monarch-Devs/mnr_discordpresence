fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'mnr_discordpresence'
description 'Discord Rich Presence for Monarch Framework'
author 'IlMelons'
version '1.0.0'
repository 'https://github.com/Monarch-Devs/mnr_discordpresence'

files {
    'config/*.lua',
}

shared_scripts {
    '@ox_lib/init.lua',
}

client_scripts {
    'client/*.lua',
}

server_scripts {
    'server/*.lua',
}