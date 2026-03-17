fx_version 'cerulean'
game 'gta5'

author 'Dellie Code'
description 'Système de revente avec PNJ - multi points'
version '1.0.0'

lua54 'yes'

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua'
}

client_scripts {
    'client/*.lua'
}

server_scripts {
    'server/*.lua'
}

dependencies {
    'es_extended',
    'ox_target',
    'ox_lib'
}
