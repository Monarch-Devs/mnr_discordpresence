fx_version 'cerulean'
game 'gta5'

name 'mnr_discordpresence'
description 'Discord Rich Presence for Monarch Framework'
author 'IlMelons'
version '1.0.0'
repository 'https://github.com/Monarch-Devs/mnr_discordpresence'
checker 'https://raw.githubusercontent.com/Monarch-Devs/mnr_discordpresence/refs/heads/main/version.json'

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