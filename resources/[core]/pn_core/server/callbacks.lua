RegisterNetEvent('pn:server:triggerCallback', function(name, requestId, ...)
  local src = source
  local fn = PNCore.ServerCallbacks[name]
  if not fn then
    TriggerClientEvent('pn:client:callbackResponse', src, requestId, nil, "missing_callback")
    return
  end

  local responded = false
  local function cb(result, err)
    if responded then return end
    responded = true
    TriggerClientEvent('pn:client:callbackResponse', src, requestId, result, err)
  end

  fn(src, cb, ...)
end)

function PNCore.CreateCallback(name, fn)
  PNCore.ServerCallbacks[name] = fn
end
