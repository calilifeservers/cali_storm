fx_version 'cerulean'
game 'gta5'

author 'CaliLifeRP'
description 'Server Time-Based Weather Control Script'
version '1.0.0'

server_scripts {
    'config.lua',
	'server.lua',
}

-- Optional dependencies
dependencies {
    'qb-weathersync', -- Ensure qb-weathersync is installed
	'interact-sound'  -- Need to add tornado.ogg file into interact-sound script
}