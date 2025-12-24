PNCore = {
  Players = {},
  ByLicense = {},
  ServerCallbacks = {}
}

exports('GetCore', function()
  return PNCore
end)

AddEventHandler('playerDropped', function()
  local src = source
  local p = PNCore.Players[src]
  if p then
    PNCore.ByLicense[p.license] = nil
    PNCore.Players[src] = nil
    TriggerEvent('pn:server:playerUnloaded', src, p)
  end
end)

PN.Debug("pn_core server booted")
