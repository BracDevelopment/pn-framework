fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'pn_core'
author 'Prestige Network'
version '0.1.0'

shared_scripts {
  'shared/config.lua',
  'shared/util.lua',
  'shared/types.lua',
}

server_scripts {
  'server/main.lua',
  'server/callbacks.lua',
  'server/players.lua',
  'server/characters.lua',
}

client_scripts {
  'client/main.lua',
  'client/callbacks.lua',
}
