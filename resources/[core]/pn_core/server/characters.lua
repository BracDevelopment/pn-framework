local DB = exports.pn_db:DB()

local function rowToChar(row)
  return {
    id = row.id,
    slot = row.slot,
    firstname = row.firstname,
    lastname = row.lastname,
    dob = row.dob,
    gender = row.gender,
    phone = row.phone,
    metadata = row.metadata and json.decode(row.metadata) or {},
    position = row.position and json.decode(row.position) or nil
  }
end

PNCore.CreateCallback("pn:characters:list", function(src, cb)
  local p = PNCore.GetPlayer(src)
  if not p then return cb(nil, "not_loaded") end

  local rows = DB.query("SELECT * FROM pn_characters WHERE license = ? ORDER BY slot ASC", { p.license })
  local chars = {}
  for _, r in ipairs(rows) do
    chars[#chars+1] = rowToChar(r)
  end
  cb(chars)
end)

PNCore.CreateCallback("pn:characters:create", function(src, cb, slot, data)
  local p = PNCore.GetPlayer(src)
  if not p then return cb(nil, "not_loaded") end
  if type(slot) ~= "number" or slot < 1 or slot > Config.MaxCharacterSlots then
    return cb(nil, "invalid_slot")
  end

  local firstname = tostring(data.firstname or "")
  local lastname = tostring(data.lastname or "")
  if firstname == "" or lastname == "" then
    return cb(nil, "invalid_name")
  end

  local id = DB.insert([[
    INSERT INTO pn_characters
      (license, slot, firstname, lastname, dob, gender, phone, metadata, position, last_played)
    VALUES
      (?, ?, ?, ?, ?, ?, ?, ?, ?, NOW())
  ]], {
    p.license, slot, firstname, lastname,
    data.dob, data.gender, data.phone,
    json.encode(data.metadata or {}),
    json.encode({ x = -1044.9, y = -2749.9, z = 21.3, w = 0.0 })
  })

  cb({ id = id })
end)

PNCore.CreateCallback("pn:characters:select", function(src, cb, charId)
  local p = PNCore.GetPlayer(src)
  if not p then return cb(nil, "not_loaded") end

  local rows = DB.query("SELECT * FROM pn_characters WHERE id = ? AND license = ? LIMIT 1", {
    charId, p.license
  })
  if not rows[1] then
    return cb(nil, "not_found")
  end

  DB.update("UPDATE pn_characters SET last_played = NOW() WHERE id = ?", { charId })
  local char = rowToChar(rows[1])
  p.Functions.SetCharacter(char)

  TriggerClientEvent("pn:client:characterSelected", src, char)
  cb(char)
end)
