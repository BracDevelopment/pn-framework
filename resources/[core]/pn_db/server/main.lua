PNDB = {}

function PNDB.scalar(query, params)
  return MySQL.scalar.await(query, params or {})
end

function PNDB.query(query, params)
  return MySQL.query.await(query, params or {})
end

function PNDB.insert(query, params)
  return MySQL.insert.await(query, params or {})
end

function PNDB.update(query, params)
  return MySQL.update.await(query, params or {})
end

exports('DB', function()
  return PNDB
end)
