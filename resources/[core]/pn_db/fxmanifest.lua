fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'pn_db'
author 'Prestige Network'
version '0.1.0'

server_scripts {
  '@oxmysql/lib/MySQL.lua',
  'server/main.lua',
  'server/migrations.lua',
}
