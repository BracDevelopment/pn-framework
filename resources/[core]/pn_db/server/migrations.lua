local DB = exports.pn_db:DB()

local function ensureMigrationsTable()
  DB.update([[
    CREATE TABLE IF NOT EXISTS pn_migrations (
      id VARCHAR(100) PRIMARY KEY,
      applied_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    )
  ]])
end

local Migrations = {
  {
    id = "2025-12-22_0001_core_tables",
    sql = [[
      CREATE TABLE IF NOT EXISTS pn_players (
        license VARCHAR(64) PRIMARY KEY,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        last_seen TIMESTAMP NULL,
        settings JSON NULL
      );

      CREATE TABLE IF NOT EXISTS pn_characters (
        id INT AUTO_INCREMENT PRIMARY KEY,
        license VARCHAR(64) NOT NULL,
        slot INT NOT NULL,
        firstname VARCHAR(32) NOT NULL,
        lastname VARCHAR(32) NOT NULL,
        dob VARCHAR(10) NULL,
        gender VARCHAR(12) NULL,
        phone VARCHAR(20) NULL,
        metadata JSON NULL,
        position JSON NULL,
        last_played TIMESTAMP NULL,
        UNIQUE KEY uniq_license_slot (license, slot),
        INDEX idx_license (license)
      );
    ]]
  }
}

local function applied(id)
  return DB.scalar("SELECT id FROM pn_migrations WHERE id = ?", { id }) ~= nil
end

local function markApplied(id)
  DB.insert("INSERT INTO pn_migrations (id) VALUES (?)", { id })
end

CreateThread(function()
  ensureMigrationsTable()
  for _, m in ipairs(Migrations) do
    if not applied(m.id) then
      print(("^3[PNDB]^7 applying migration %s"):format(m.id))
      DB.update(m.sql)
      markApplied(m.id)
    end
  end
  print("^2[PNDB]^7 migrations ready")
end)
