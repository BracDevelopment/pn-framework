local requestId = 0
local pending = {}

function TriggerServerCallback(name, cb, ...)
  requestId += 1
  pending[requestId] = cb
  TriggerServerEvent('pn:server:triggerCallback', name, requestId, ...)
end

RegisterNetEvent('pn:client:callbackResponse', function(id, result, err)
  local cb = pending[id]
  pending[id] = nil
  if cb then cb(result, err) end
end)

exports('TriggerServerCallback', TriggerServerCallback)
