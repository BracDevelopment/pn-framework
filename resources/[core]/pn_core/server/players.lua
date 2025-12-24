local DB = exports.pn_db:DB()

local function makePlayer(src, license)
  local p = {
    source = src,
    license = license,
    name = GetPlayerName(src) or ("Player_%d"):format(src),
    char = nil,
    Functions = {}
  }

  function p.Functions.SetCharacter(char)
    p.char = char
  end

  function p.Functions.GetChar()
    return p.char
  end

  return p
end

function PNCore.GetPlayer(src)
  return PNCore.Players[src]
end

AddEventHandler('playerJoining', function()
  local src = source
  local license = PN.GetIdentifier(src)
  if not license then
    PN.Debug("No license identifier for", src)
    return
  end

  DB.update([[
    INSERT INTO pn_players (license, last_seen)
    VALUES (?, NOW())
    ON DUPLICATE KEY UPDATE last_seen = NOW()
  ]], { license })

  local p = makePlayer(src, license)
  PNCore.Players[src] = p
  PNCore.ByLicense[license] = src

  TriggerEvent('pn:server:playerLoaded', src, p)
end)
