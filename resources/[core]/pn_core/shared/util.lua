PN = PN or {}

function PN.Debug(...)
  if Config.Debug then
    print("^3[PN]^7", ...)
  end
end

function PN.GetIdentifier(src, kind)
  kind = kind or Config.PrimaryIdentifier
  for _, v in ipairs(GetPlayerIdentifiers(src)) do
    if v:sub(1, #kind + 1) == (kind .. ":") then
      return v
    end
  end
  return nil
end
