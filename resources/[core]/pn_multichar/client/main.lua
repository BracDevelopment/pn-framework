local TriggerServerCallback = exports.pn_core:TriggerServerCallback

RegisterCommand("charlist", function()
  TriggerServerCallback("pn:characters:list", function(chars, err)
    if err then return print("err", err) end
    print("Your characters:")
    for _, c in ipairs(chars) do
      print(("[%d] #%d %s %s"):format(c.slot, c.id, c.firstname, c.lastname))
    end
  end)
end)

-- /charcreate 1 John Doe 1990-01-01 m
RegisterCommand("charcreate", function(_, args)
  local slot = tonumber(args[1])
  local firstname = args[2]
  local lastname = args[3]
  local dob = args[4]
  local gender = args[5]

  TriggerServerCallback("pn:characters:create", function(res, err)
    print("create:", res and res.id, err)
  end, slot, {
    firstname = firstname,
    lastname = lastname,
    dob = dob,
    gender = gender,
    metadata = {}
  })
end)

-- /charselect 12
RegisterCommand("charselect", function(_, args)
  local id = tonumber(args[1])
  TriggerServerCallback("pn:characters:select", function(char, err)
    print("select:", char and char.id, err)
  end, id)
end)
