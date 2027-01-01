-- =====================================================================
--  \230\155\180\229\164\154\229\138\159\232\131\189   Project Zomboid B42 -- \229\150\174\230\169\159\231\155\180\230\142\165\231\148\168\239\188\155\232\129\175\230\169\159\230\153\130\230\156\141\228\184\187\232\188\184\229\133\165\229\175\134\233\145\176\228\187\165\229\190\140\230\137\141\232\131\189\231\148\168
--
--  \230\178\153\231\155\146\232\168\173\231\189\174\239\188\136\233\128\178\233\129\138\230\136\178\229\190\140\228\185\159\232\131\189\230\148\185\239\188\137\227\128\129\233\153\132\232\191\145\230\137\190\230\157\177\232\165\191\227\128\129\229\173\152\233\128\178\233\153\132\232\191\145\231\174\177\229\173\144\227\128\129\229\164\150\232\167\128\227\128\129\232\186\171\233\171\148\229\130\183\229\139\162\227\128\129
--  \231\168\174\231\148\176\229\146\140\232\168\173\230\150\189\227\128\129\228\184\150\231\149\140\229\156\176\229\156\150\229\143\179\233\141\181\232\143\156\229\150\174\227\128\129\231\171\139\229\141\179\229\173\152\230\170\148
-- =====================================================================
local ET = EndTrainer
if not ET or not ET.util then return end
local U = ET.util
local say, warn, data, now, clamp, trim = U.say, U.warn, U.data, U.now, U.clamp, U.trim
local tr, trOpt, batch, try = U.tr, U.trOpt, U.batch, U.try
local floor, max, min, sqrt = math.floor, math.max, math.min, math.sqrt

local M = {}
ET.more = M

-- =====================================================================
-- \230\178\153\231\155\146\232\168\173\231\189\174\239\188\154\233\150\139\229\177\128\230\153\130\233\129\184\231\154\132\233\130\163\228\186\155\239\188\140\233\128\178\228\186\134\233\129\138\230\136\178\231\133\167\230\168\163\232\131\189\230\148\185\239\188\136\229\173\152\233\128\178\233\128\153\229\128\139\229\173\152\230\170\148\239\188\137
-- =====================================================================
-- \229\143\170\229\156\168\233\150\139\230\150\176\230\170\148\233\130\163\228\184\128\229\136\187\230\156\137\231\148\168\231\154\132\239\188\140\230\148\185\228\186\134\230\178\146\230\156\137\230\149\136\230\158\156\239\188\140\228\184\141\229\136\151\229\135\186\228\190\134
local SB_HIDE = {}
for _, id in ipairs({ "StartMonth", "StartDay", "StartTime", "TimeSinceApo", "Distribution", "ZombieVoronoiNoise",
    "WaterShut", "ElecShut", "Alarm", "AlarmDecay", "StarterKit", "CharacterFreePoints", "AllClothesUnlocked",
    "Basement.SpawnFrequency", "Map.MapAllKnown", "LootItemRemovalList", "WorldItemRemovalList" }) do SB_HIDE[id] = true end
-- \232\166\129\233\135\141\230\150\176\232\174\128\230\170\148\230\137\141\231\148\159\230\149\136
local SB_RELOAD = {}
for _, id in ipairs({ "Zombies", "ZombieRespawn", "ZombieMigrate", "Temperature", "ErosionSpeed", "ErosionDays",
    "ZombieLore.PlayerSpawnZombieRemoval", "ZombieLore.ChanceOfAttachedWeapon" }) do SB_RELOAD[id] = true end
-- \229\143\170\229\189\177\233\159\191\233\130\132\230\178\146\229\142\187\233\129\142\231\154\132\229\156\176\230\150\185
local SB_NEW = {}
for _, id in ipairs({ "LockedHouses", "GeneratorSpawning", "SurvivorHouseChance", "VehicleStoryChance", "ZoneStoryChance", "AnnotatedMapChance",
    "EnableVehicles", "RecentlySurvivorVehicles", "CarSpawnRate", "ChanceHasGas", "InitialGas", "LockedCar", "CarGeneralCondition",
    "TrafficJam", "CarAlarm", "FuelStationGasMin", "FuelStationGasMax", "FuelStationGasEmptyChance", "AnimalRanchChance",
    "AnimalTrackChance", "AnimalPathChance", "ClayLakeChance", "ClayRiverChance", "NoBlackClothes" }) do SB_NEW[id] = true end
local SB_LOOT = { MaximumLooted = true, DaysUntilMaximumLooted = true, RuralLooted = true, MaximumDiminishedLoot = true,
    DaysUntilMaximumDiminishedLoot = true, MaximumLootedBuildingRooms = true, SkillBookLoot = true, RecipeResourceLoot = true,
    RollsMultiplier = true, ZombiePopLootEffect = true, RemoveStoryLoot = true, RemoveZombieLoot = true }

-- \232\170\170\230\152\142\233\128\153\228\184\128\233\160\133\228\187\128\233\186\188\230\153\130\229\128\153\232\181\183\228\189\156\231\148\168
function M.sbWhen(id)
    if SB_RELOAD[id] or id:find("^ZombieConfig%.") then return _L("\233\135\141\230\150\176\232\174\128\230\170\148\229\190\140\231\148\159\230\149\136", 1493) end
    if SB_LOOT[id] or id:find("LootNew$") then return _L("\229\143\170\229\189\177\233\159\191\233\130\132\230\178\146\231\191\187\233\129\142\231\154\132\230\171\131\229\173\144", 1494) end
    if SB_NEW[id] then return _L("\229\143\170\229\189\177\233\159\191\233\130\132\230\178\146\229\142\187\233\129\142\231\154\132\229\156\176\230\150\185", 1495) end
    if id:find("^ZombieLore%.") then return _L("\233\153\132\232\191\145\231\154\132\230\174\173\229\177\141\233\166\172\228\184\138\232\183\159\232\145\151\232\174\138", 1496) end
    return _L("\233\166\172\228\184\138\231\148\159\230\149\136", 1497)
end

function M.sbOpt(id) return getSandboxOptions():getOptionByName(id) end
function M.sbGet(id) return M.sbOpt(id):asConfigOption():getValue() end

-- \229\133\168\233\131\168\232\168\173\231\189\174\239\188\140\230\140\137\233\129\138\230\136\178\233\150\139\229\177\128\231\149\140\233\157\162\231\154\132\229\136\134\233\161\158\239\188\155\229\143\170\229\187\186\231\171\139\228\184\128\230\172\161
function M.sbCats()
    if M.sbCache then return M.sbCache end
    local cats, byId = {}, {}
    for _, pg in ipairs(ServerSettingsScreen.getSandboxSettingsTable()) do
        local c = { name = pg.name, rows = {} }
        for _, s in ipairs(pg.settings or {}) do
            local o = not SB_HIDE[s.name] and not byId[s.name] and M.sbOpt(s.name)
            if o then
                local cfg = o:asConfigOption()
                local r = { id = s.name, name = trim(o:getTranslatedName()), tip = o:getTooltip(), kind = cfg:getType(), cat = c }
                if r.kind == "enum" then
                    r.vals = {}
                    for k = 1, cfg:getNumValues() do r.vals[k] = o:getValueTranslationByIndex(k) or tostring(k) end
                elseif r.kind == "integer" or r.kind == "double" then
                    r.mn, r.mx = cfg:getMin(), cfg:getMax()
                end
                r.tip = r.tip and (r.tip:gsub("<[^>]*>", " "):gsub("\\n", " "):gsub("\n", " ")) or ""
                r.def = cfg:getDefaultValue()
                r.search = ET.skey(r.name .. " " .. r.id .. " " .. r.tip)
                table.insert(c.rows, r)
                byId[r.id] = r
            end
        end
        if #c.rows > 0 then table.insert(cats, c) end
    end
    M.sbCache, M.sbById = cats, byId
    return cats
end

local function num(v)
    if floor(v) == v then return tostring(floor(v)) end
    return (string.format("%.2f", v):gsub("0+$", ""):gsub("%.$", ""))
end
function M.sbText(r, v)
    if v == nil then v = M.sbGet(r.id) end
    if r.kind == "enum" then return r.vals[v] or tostring(v) end
    if r.kind == "boolean" then return v and _L("\233\150\139", 1498) or _L("\233\151\156", 1499) end
    if r.kind == "string" then return v == "" and _L("\239\188\136\231\169\186\239\188\137", 1500) or v end
    return num(v)
end

-- \233\153\132\232\191\145\231\154\132\230\174\173\229\177\141\230\140\137\230\150\176\232\168\173\231\189\174\233\135\141\230\150\176\230\138\189\228\184\128\230\172\161\233\128\159\229\186\166\227\128\129\232\166\150\229\138\155\227\128\129\232\129\189\229\138\155\227\128\129\232\168\152\230\134\182
function M.rerollZombies()
    local zl = getCell():getZombieList()
    local n = 0
    for i = 0, zl:size() - 1 do
        local z = zl:get(i)
        if not z:isDead() then z:makeInactive(true); z:makeInactive(false); n = n + 1 end
    end
    return n
end

-- \230\148\185\228\184\128\233\160\133\227\128\130\231\172\172\228\184\128\230\172\161\230\148\185\228\185\139\229\137\141\232\168\152\228\189\143\229\142\159\228\190\134\231\154\132\229\128\188\239\188\140\230\150\185\228\190\191\230\129\162\229\190\169
function M.sbSet(r, v)
    local so = getSandboxOptions()
    local cfg = M.sbOpt(r.id):asConfigOption()
    local old = cfg:getValue()
    if r.kind == "enum" then v = clamp(floor(v + 0.5), 1, #r.vals)
    elseif r.kind == "integer" then v = clamp(floor(v + 0.5), r.mn, r.mx)
    elseif r.kind == "double" then v = clamp(v, r.mn, r.mx) end
    if v == old then return false end
    local g = ET.gconf()
    g.sandbox = g.sandbox or {}
    if g.sandbox[r.id] == nil then g.sandbox[r.id] = old end
    so:set(r.id, v)
    if cfg:getValue() == g.sandbox[r.id] then g.sandbox[r.id] = nil end      -- \229\143\136\230\148\185\229\155\158\229\142\159\228\190\134\231\154\132\228\186\134
    -- \227\128\140\230\174\173\229\177\141\230\149\184\233\135\143\227\128\141\230\152\175\228\184\128\230\170\148\233\160\144\232\168\173\239\188\140\231\156\159\230\173\163\232\181\183\228\189\156\231\148\168\231\154\132\230\152\175\230\149\184\233\135\143\229\128\141\231\142\135
    if r.id == "Zombies" and ZombiePopulationMultiplierTable then
        local mul = tonumber(ZombiePopulationMultiplierTable[cfg:getValue()])
        if mul and M.sbById["ZombieConfig.PopulationMultiplier"] then M.sbSet(M.sbById["ZombieConfig.PopulationMultiplier"], mul) end
    end
    so:toLua()
    if r.id == "DayLength" then getGameTime():setMinutesPerDay(so:getDayLengthMinutes()) end
    if SB_LOOT[r.id] or r.id:find("LootNew$") then ItemPickerJava.InitSandboxLootSettings() end
    if r.id:find("^ZombieLore%.") then M.rerollAt = now() + 400 end
    return true
end

-- \230\129\162\229\190\169\239\188\154rows = nil \230\153\130\230\129\162\229\190\169\229\133\168\233\131\168\230\148\185\233\129\142\231\154\132
function M.sbRestore(rows)
    M.sbCats()
    local g = ET.gconf()
    local list, n = {}, 0
    if rows then list = rows
    else for id in pairs(g.sandbox or {}) do if M.sbById[id] then table.insert(list, M.sbById[id]) end end end
    for _, r in ipairs(list) do
        local old = g.sandbox and g.sandbox[r.id]
        if old ~= nil and M.sbSet(r, old) then n = n + 1 end
    end
    return n
end

function M.sbChanged()
    M.sbCats()
    local out = {}
    for _, c in ipairs(M.sbCache) do
        for _, r in ipairs(c.rows) do if (ET.gconf().sandbox or {})[r.id] ~= nil then table.insert(out, r) end end
    end
    return out
end

-- =====================================================================
-- \233\153\132\232\191\145\230\137\190\230\157\177\232\165\191\239\188\154\230\171\131\229\173\144\227\128\129\229\177\141\233\171\148\227\128\129\229\156\176\228\184\138\227\128\129\232\187\138\232\163\161\239\188\140\228\184\128\230\172\161\229\136\151\229\135\186\228\190\134
-- =====================================================================
local F = { radius = 30, unopened = true, list = {}, byType = {}, cat = "all" }
M.find = F
local SKIP_CAT = { ZedDmg = true, Wound = true, MaleBody = true, FemaleBody = true, Hidden = true }

local function itemInfo(full)
    if not F.info then
        F.info = {}
        local items, tree = ET.getItemCache()
        for _, e in ipairs(items) do F.info[e.full] = e end
        F.groups = {}
        for i, g in ipairs(tree) do F.groups[g.id] = { name = g.name, order = i } end
    end
    return F.info[full]
end

local function addFound(it, sq, kind, cont)
    local full = it:getFullType()
    local e = itemInfo(full)
    if e and SKIP_CAT[e.cat] then return end
    local r = F.byType[full]
    if not r then
        r = { full = full, e = e, name = e and e.name or it:getDisplayName(), group = e and e.group or "misc", n = 0, spots = {} }
        r.search = e and e.search or ET.skey(r.name .. " " .. full)       -- \233\155\156\232\170\140\230\140\137\229\174\131\230\149\153\231\154\132\230\157\177\232\165\191\228\185\159\230\137\190\229\190\151\229\136\176
        F.byType[full] = r
        table.insert(F.list, r)
    end
    if e and e.sub == _L("\229\156\150\231\180\153\229\137\170\229\160\177", 144) then r.search = r.search .. " " .. ET.skey(it:getDisplayName()) end
    local dx, dy, dz = sq:getX() - F.cx, sq:getY() - F.cy, sq:getZ() - F.cz
    local d = sqrt(dx * dx + dy * dy) + math.abs(dz) * 4
    table.insert(r.spots, { it = it, sq = sq, x = sq:getX(), y = sq:getY(), z = sq:getZ(), d = d, kind = kind, cont = cont })
    r.n = r.n + 1
    if not r.near or d < r.near.d then r.near = r.spots[#r.spots] end
end

-- \229\174\185\229\153\168\232\163\161\231\154\132\230\175\143\228\184\128\228\187\182\239\188\155\229\140\133\232\163\161\233\130\132\230\156\137\229\140\133\231\154\132\228\184\128\229\177\164\229\177\164\233\128\178\229\142\187
local function addContents(cont, sq, kind, top)
    local items = cont:getItems()
    for i = 0, items:size() - 1 do
        local it = items:get(i)
        addFound(it, sq, kind, cont)
        if instanceof(it, "InventoryContainer") then addContents(it:getInventory(), sq, kind) end
    end
end

local function scanContainer(cont, sq, kind)
    if not cont:isExplored() then
        if not F.unopened or isClient() then return end                  -- \232\129\175\230\169\159\239\188\154\230\178\146\230\137\147\233\150\139\233\129\142\231\154\132\231\174\177\229\173\144\239\188\140\232\163\161\233\157\162\230\156\137\228\187\128\233\186\188\232\166\129\231\173\137\230\156\141\229\139\153\229\153\168\230\177\186\229\174\154
        ItemPicker.fillContainer(cont, F.p)
        cont:setExplored(true)
    end
    F.conts = F.conts + 1
    addContents(cont, sq, kind)
end

local function scanSquare(sq)
    local objs = sq:getObjects()
    for i = 0, objs:size() - 1 do
        local o = objs:get(i)
        for c = 0, o:getContainerCount() - 1 do
            local cont = o:getContainerByIndex(c)
            if cont then scanContainer(cont, sq, "box") end
        end
    end
    local sm = sq:getStaticMovingObjects()
    for i = 0, sm:size() - 1 do
        local b = sm:get(i)
        if instanceof(b, "IsoDeadBody") and b:getContainer() then scanContainer(b:getContainer(), sq, "body") end
    end
    local wos = sq:getWorldObjects()
    for i = 0, wos:size() - 1 do
        local it = wos:get(i):getItem()
        if it then
            addFound(it, sq, "floor")
            if instanceof(it, "InventoryContainer") then addContents(it:getInventory(), sq, "floor") end
        end
    end
end

local function scanColumn(x, y)
    local cell = getCell()
    local base = cell:getGridSquare(x, y, 0)
    if not base then return end
    local ch = base:getChunk()
    for z = ch and ch:getMinLevel() or 0, ch and ch:getMaxLevel() or 0 do
        local sq = z == 0 and base or cell:getGridSquare(x, y, z)
        if sq then scanSquare(sq) end
    end
end

local function scanVehicles()
    local it = getCell():getVehicles():iterator()
    while it:hasNext() do
        local v = it:next()
        local sq = v:getSquare()
        if sq and (sq:getX() - F.cx) ^ 2 + (sq:getY() - F.cy) ^ 2 <= F.radius * F.radius then
            for i = 0, v:getPartCount() - 1 do
                local cont = v:getPartByIndex(i):getItemContainer()
                if cont then scanContainer(cont, sq, "car") end
            end
        end
    end
end

function F.start(p, radius)
    F.p, F.radius = p, radius or F.radius
    F.cx, F.cy, F.cz = floor(p:getX()), floor(p:getY()), floor(p:getZ())
    F.list, F.byType, F.conts, F.sel = {}, {}, 0, nil
    F.x, F.y = F.cx - F.radius, F.cy - F.radius
    F.busy, F.done = true, 0
end

-- \230\175\143\229\185\128\229\143\170\232\138\177\229\185\190\230\175\171\231\167\146\239\188\140\231\175\132\229\156\141\229\164\167\228\185\159\228\184\141\229\141\161
local function findStep()
    if not F.busy then return end
    local t, r = now(), F.radius
    repeat
        for _ = 1, 24 do
            if (F.x - F.cx) ^ 2 + (F.y - F.cy) ^ 2 <= r * r then scanColumn(F.x, F.y) end
            F.y = F.y + 1
            if F.y > F.cy + r then F.y = F.cy - r; F.x = F.x + 1 end
            if F.x > F.cx + r then
                scanVehicles()
                table.sort(F.list, function(a, b)
                    local ga, gb = F.groups[a.group] and F.groups[a.group].order or 99, F.groups[b.group] and F.groups[b.group].order or 99
                    if ga ~= gb then return ga < gb end
                    return a.name < b.name
                end)
                for _, q in ipairs(F.list) do table.sort(q.spots, function(a, b) return a.d < b.d end) end
                F.busy, F.done, F.at, F.fresh = false, 1, now(), true
                return
            end
        end
    until now() - t > 5
    F.done = (F.x - F.cx + r) / (r * 2 + 1)
end

-- \227\128\140\229\134\176\231\174\177 \194\183 \230\157\177\229\140\151 12 \230\160\188 \194\183 2 \230\168\147\227\128\141
function F.where(p, s)
    local name = s.kind == "body" and _L("\229\177\141\233\171\148", 1501) or s.kind == "floor" and _L("\229\156\176\228\184\138", 1502) or nil
    if not name and s.cont then
        name = trOpt("IGUI_ContainerTitle_" .. s.cont:getType()) or trOpt("IGUI_VehiclePart" .. s.cont:getType()) or _L("\230\171\131\229\173\144", 1503)
        if s.kind == "car" then name = _L("\232\187\138\232\163\161\239\188\136", 1504) .. name .. _L("\239\188\137", 476) end
    end
    local dx, dy = s.x + 0.5 - p:getX(), s.y + 0.5 - p:getY()
    local d = sqrt(dx * dx + dy * dy)
    local t = name or "?"
    if d < 1.5 then t = t .. _L(" \194\183 \229\176\177\229\156\168\230\151\129\233\130\138", 1505)
    else
        t = t .. " \194\183 " .. ET.dirName(dx, dy) .. " " .. floor(d + 0.5) .. _L(" \230\160\188", 612)
    end
    local dz = s.z - floor(p:getZ())
    if dz > 0 then t = t .. _L(" \194\183 \230\168\147\228\184\138 ", 1506) .. dz .. _L(" \229\177\164", 1507) elseif dz < 0 then t = t .. _L(" \194\183 \230\168\147\228\184\139 ", 1508) .. (-dz) .. _L(" \229\177\164", 1507) end
    return t
end

-- \233\130\132\229\156\168\229\142\159\228\190\134\231\154\132\229\156\176\230\150\185\229\151\142\239\188\136\229\136\165\228\186\186\230\139\191\232\181\176\228\186\134\227\128\129\233\130\163\228\184\128\229\161\138\229\156\176\229\156\150\229\141\184\232\188\137\228\186\134\233\131\189\231\174\151\228\184\141\229\156\168\239\188\137
local function stillThere(s)
    if getCell():getGridSquare(s.x, s.y, s.z) ~= s.sq then return false end
    if s.cont then return s.it:getContainer() == s.cont end
    return s.it:getWorldItem() ~= nil and s.it:getWorldItem():getSquare() == s.sq
end

-- \229\190\158\230\171\131\229\173\144 / \229\177\141\233\171\148 / \232\187\138 / \229\156\176\228\184\138\230\139\191\232\181\176\228\184\128\228\187\182\239\188\136\229\146\140\232\135\170\229\183\177\229\139\149\230\137\139\230\139\191\231\154\132\232\153\149\231\144\134\228\184\128\230\168\163\239\188\140\229\177\141\233\171\148\231\154\132\232\161\163\230\156\141\227\128\129\232\178\168\230\158\182\231\154\132\230\168\163\229\173\144\233\131\189\230\156\131\232\183\159\232\145\151\232\174\138\239\188\137
function M.moveItem(p, it, cont, dest)
    if cont and it:getType() == "Lantern_HurricaneLit" then       -- \233\187\158\232\145\151\231\154\132\231\133\164\230\178\185\231\135\136\239\188\154\229\142\159\231\137\136\230\144\172\231\154\132\230\153\130\229\128\153\230\156\131\229\160\177\233\140\175\239\188\140\229\133\136\229\144\185\230\187\133
        local off = instanceItem("Base.Lantern_Hurricane")
        off:setUsedDelta(it:getCurrentUsesFloat()); off:setCondition(it:getCondition()); off:setFavorite(it:isFavorite())
        cont:DoRemoveItem(it)
        cont:AddItem(off)
        it = off
    end
    ET.freshId(dest, it)
    if not cont then
        local wo = it:getWorldItem()
        local sq = wo:getSquare()
        sq:transmitRemoveItemFromSquare(wo)
        sq:removeWorldObject(wo)
        it:setWorldItem(nil)
        dest:AddItem(it)
        return it
    end
    it = ISTransferAction:transferItem(p, it, cont, dest, nil) or it          -- \233\187\158\232\145\151\231\154\132\232\160\159\231\135\173\230\156\131\230\143\155\230\136\144\230\178\146\233\187\158\231\154\132
    local par, dpar = cont:getParent(), dest:getParent()
    if par then
        if instanceof(par, "IsoDeadBody") then
            it:setAttachedSlot(-1); it:setAttachedSlotType(nil); it:setAttachedToModel(nil)
        elseif not instanceof(par, "IsoGameCharacter") and par:getOverlaySprite() then ItemPicker.updateOverlaySprite(par) end
    end
    if dpar and not instanceof(dpar, "IsoGameCharacter") and not instanceof(dpar, "BaseVehicle") then ItemPicker.updateOverlaySprite(dpar) end
    cont:setDrawDirty(true); dest:setDrawDirty(true)
    return it
end

-- \230\138\138 rows \232\163\161\231\154\132\230\157\177\232\165\191\230\139\191\233\129\142\228\190\134\239\188\140\230\156\128\229\164\154 limit \228\187\182\239\188\136\230\140\137\227\128\140\231\137\169\229\147\129\227\128\141\233\160\129\231\154\132\232\168\173\231\189\174\230\148\190\232\131\140\229\140\133\230\136\150\232\133\179\228\184\139\239\188\137
function F.take(p, rows, limit)
    local picks = {}
    for _, r in ipairs(rows) do
        for _, s in ipairs(r.spots) do
            if limit and #picks >= limit then break end
            if not s.gone then table.insert(picks, { r, s }) end
        end
    end
    if #picks == 0 then warn(p, _L("\230\178\146\230\156\137\229\143\175\228\187\165\230\139\191\231\154\132", 1509)); return end
    local inv, ground = p:getInventory(), ET.toGround(p)
    local sq = p:getCurrentSquare()
    batch(#picks, function(i)
        local r, s = picks[i][1], picks[i][2]
        s.gone = true
        r.n = r.n - 1
        F.fresh = true
        if not stillThere(s) then return false end
        local it = M.moveItem(p, s.it, s.cont, inv)
        if ground and sq then
            inv:Remove(it)
            sq:AddWorldInventoryItem(it, ZombRand(15, 86) / 100, ZombRand(15, 86) / 100, 0)
        end
    end, function(n)
        for _, r in ipairs(rows) do
            r.near = nil
            for _, s in ipairs(r.spots) do if not s.gone then r.near = s; break end end
        end
        F.fresh = true
        ISInventoryPage.dirtyUI()
        local one = #rows == 1 and rows[1].name or _L("\228\187\182\230\157\177\232\165\191", 1510)
        if n == 0 then warn(p, _L("\229\183\178\231\182\147\228\184\141\229\156\168\233\130\163\232\163\161\228\186\134\239\188\140\233\135\141\230\150\176\230\137\190\228\184\128\228\184\139", 1511))
        else say(p, _L("\230\139\191\229\136\176 ", 1512) .. n .. (#rows == 1 and _L(" \229\128\139", 910) or " ") .. one .. (ground and _L("\239\188\136\229\156\168\228\189\160\232\133\179\228\184\139\239\188\137", 1513) or _L("\239\188\136\229\156\168\232\131\140\229\140\133\232\163\161\239\188\137", 1514))) end
    end, 40)
end

-- \230\168\153\229\135\186\228\189\141\231\189\174\239\188\154\231\174\173\233\160\173\230\140\135\232\183\175\239\188\140\229\156\176\228\184\138\231\149\171\229\156\136
function F.clearMarks()
    if not F.marks then return end
    F.marks.arrow:remove()
    for _, m in ipairs(F.marks.rings) do m:remove() end
    F.marks = nil
end
function F.mark(p, r)
    F.clearMarks()
    local s = nil
    for _, q in ipairs(r.spots) do if not q.gone and (not s or (q.x - p:getX()) ^ 2 + (q.y - p:getY()) ^ 2 < (s.x - p:getX()) ^ 2 + (s.y - p:getY()) ^ 2) then s = q end end
    if not s then warn(p, _L("\229\183\178\231\182\147\230\139\191\229\174\140\228\186\134", 1515)); return end
    local wm = getWorldMarkers()
    F.marks = { x = s.x + 0.5, y = s.y + 0.5, z = s.z, till = now() + 90000, rings = {}, arrow = wm:addPlayerHomingPoint(p, s.x, s.y, 1, 0.75, 0.2, 1) }
    local seen = {}
    for _, q in ipairs(r.spots) do
        local k = q.x .. "," .. q.y .. "," .. q.z
        if not q.gone and not seen[k] and #F.marks.rings < 40 then
            seen[k] = true
            local sq = getCell():getGridSquare(q.x, q.y, q.z)
            if sq then table.insert(F.marks.rings, wm:addGridSquareMarker(sq, 1, 0.75, 0.2, true, 0.7)) end
        end
    end
    say(p, _L("\232\183\159\232\145\151\231\174\173\233\160\173\232\181\176\239\188\154", 1516) .. F.where(p, s))
end
function F.goTo(p, s)
    local x, y = nil, nil
    if ET.npc then x, y = ET.npc.freeSpot(s.x, s.y, s.z, 0, 4) end
    ET.teleport(p, x or s.x, y or s.y, s.z)
end

-- =====================================================================
-- \229\173\152\233\128\178\233\153\132\232\191\145\231\154\132\231\174\177\229\173\144\239\188\154\231\174\177\229\173\144\232\163\161\229\183\178\231\182\147\230\156\137\229\144\140\230\168\163\231\154\132\230\157\177\232\165\191\239\188\140\229\176\177\230\138\138\232\186\171\228\184\138\231\154\132\228\185\159\230\148\190\233\128\178\229\142\187
-- =====================================================================
-- \231\136\144\229\173\144\227\128\129\230\180\151\232\161\163\230\169\159\227\128\129\229\158\131\229\156\190\230\161\182\233\128\153\228\186\155\228\184\141\230\139\191\228\190\134\230\148\190\230\157\177\232\165\191
local NOT_STORE = {}
for _, k in ipairs({ "stove", "microwave", "woodstove", "fireplace", "barbecue", "barbecuepropane", "campfire", "toaster", "coffeemaker",
    "clothingwasher", "clothingdryer", "clothingdryerbasic", "clothingwashercombo", "bin", "trash", "garbage", "stonefurnace", "composter" }) do NOT_STORE[k] = true end

function M.kindOf(it)
    local e = itemInfo(it:getFullType())
    return e and (e.group .. ":" .. (e.sub or "")) or nil
end

function ET.stackNearby(p, radius, byKind)
    local cx, cy, cz = p:getX(), p:getY(), floor(p:getZ())
    local boxes = {}
    local function addBox(cont)
        if NOT_STORE[cont:getType()] or not cont:isExplored() or cont:getItems():isEmpty() then return end
        local b = { cont = cont, types = {}, kinds = {}, got = 0 }
        local items = cont:getItems()
        for i = 0, items:size() - 1 do
            local it = items:get(i)
            b.types[it:getFullType()] = true
            if byKind then local k = M.kindOf(it); if k then b.kinds[k] = (b.kinds[k] or 0) + 1 end end
        end
        table.insert(boxes, b)
    end
    for x = floor(cx) - radius, floor(cx) + radius do
        for y = floor(cy) - radius, floor(cy) + radius do
            local sq = getCell():getGridSquare(x, y, cz)
            if sq then
                local objs = sq:getObjects()
                for i = 0, objs:size() - 1 do
                    local o = objs:get(i)
                    for c = 0, o:getContainerCount() - 1 do addBox(o:getContainerByIndex(c)) end
                end
            end
        end
    end
    local vi = getCell():getVehicles():iterator()
    while vi:hasNext() do
        local v = vi:next()
        if v:DistToSquared(p) <= (radius + 2) ^ 2 then
            for i = 0, v:getPartCount() - 1 do
                local cont = v:getPartByIndex(i):getItemContainer()
                if cont then addBox(cont) end
            end
        end
    end
    if #boxes == 0 then warn(p, _L("\233\153\132\232\191\145 ", 1517) .. radius .. _L(" \230\160\188\229\133\167\230\178\146\230\156\137\232\163\157\232\145\151\230\157\177\232\165\191\231\154\132\231\174\177\229\173\144", 1518)); return end

    -- \229\191\171\230\141\183\230\172\132\228\184\138\231\148\168\232\145\151\231\154\132\227\128\129\230\148\182\232\151\143\231\154\132\227\128\129\230\139\191\232\145\151\231\169\191\232\145\151\230\142\155\232\145\151\231\154\132\233\131\189\231\149\153\229\156\168\232\186\171\228\184\138
    local keep = {}
    if ET.quick and ET.quick.itemTypes then for _, t in ipairs(ET.quick.itemTypes(p)) do keep[t] = true end end
    local list = {}
    local function collect(cont)
        local items = cont:getItems()
        for i = 0, items:size() - 1 do
            local it = items:get(i)
            if p:isEquipped(it) or p:isEquippedClothing(it) then
                if instanceof(it, "InventoryContainer") then collect(it:getInventory()) end      -- \232\131\140\232\145\151\231\154\132\229\140\133\232\163\161\233\157\162\228\185\159\231\174\151
            elseif not it:isFavorite() and it:getAttachedSlot() < 0 and not it:isHidden() and not keep[it:getFullType()] and not instanceof(it, "Key")
                and not (instanceof(it, "InventoryContainer") and not it:getInventory():getItems():isEmpty()) then
                table.insert(list, { it, cont })
            end
        end
    end
    collect(p:getInventory())

    local n, used, full = 0, 0, 0
    for _, e in ipairs(list) do
        local it, from = e[1], e[2]
        local best, score = nil, 0
        local t, k = it:getFullType(), byKind and M.kindOf(it) or nil
        local wanted = false
        for _, b in ipairs(boxes) do
            local s = b.types[t] and 1000 or (k and b.kinds[k]) or 0
            if s > 0 then
                wanted = true
                if s > score and b.cont:isItemAllowed(it) and b.cont:hasRoomFor(p, it) then best, score = b, s end
            end
        end
        if best then
            M.moveItem(p, it, from, best.cont)
            if best.got == 0 then used = used + 1 end
            best.got = best.got + 1
            n = n + 1
        elseif wanted then full = full + 1 end
    end
    ISInventoryPage.dirtyUI()
    if n > 0 then say(p, _L("\230\138\138 ", 1519) .. n .. _L(" \228\187\182\230\157\177\232\165\191\230\148\190\233\128\178\228\186\134 ", 1520) .. used .. _L(" \229\128\139\231\174\177\229\173\144", 1521) .. (full > 0 and (_L("\239\188\140\233\130\132\230\156\137 ", 1522) .. full .. _L(" \228\187\182\231\174\177\229\173\144\232\163\157\228\184\141\228\184\139", 1523)) or ""))
    elseif full > 0 then warn(p, _L("\231\174\177\229\173\144\233\131\189\230\187\191\228\186\134\239\188\140\230\148\190\228\184\141\228\184\139", 1524))
    else say(p, byKind and _L("\232\186\171\228\184\138\230\178\146\230\156\137\232\131\189\230\173\184\233\161\158\231\154\132\230\157\177\232\165\191", 1525) or _L("\233\153\132\232\191\145\231\174\177\229\173\144\232\163\161\230\178\146\230\156\137\229\146\140\232\186\171\228\184\138\228\184\128\230\168\163\231\154\132\230\157\177\232\165\191", 1526)) end
end

-- \231\171\139\229\141\179\229\173\152\230\170\148
function ET.saveNow(p)
    if M.saving then return end
    M.saving = true
    say(p, _L("\230\173\163\229\156\168\229\173\152\230\170\148\239\188\140\230\156\131\229\141\161\228\184\128\228\184\139...", 1527))
    local n = 0
    local function step()
        n = n + 1
        if n < 6 then ET.enqueue(step); return end
        M.saving = false
        saveGame()
        say(p, _L("\229\173\152\229\165\189\228\186\134", 1528))
    end
    ET.enqueue(step)
end

-- =====================================================================
-- \229\164\150\232\167\128\239\188\154\228\189\160\232\135\170\229\183\177\229\146\140\233\154\138\229\147\161\231\154\132\233\171\174\229\158\139\227\128\129\233\172\141\229\173\144\227\128\129\233\161\143\232\137\178\227\128\129\230\128\167\229\136\165\227\128\129\232\129\178\233\159\179
-- =====================================================================
-- \232\131\189\230\148\185\229\164\150\232\167\128\231\154\132\228\186\186\239\188\154\228\189\160\232\135\170\229\183\177 + \229\156\168\229\160\180\231\154\132\233\154\138\229\147\161
function M.people(p)
    local out = { { name = _L("\230\136\145\232\135\170\229\183\177", 1529), n = p, me = true, key = "me" } }
    if ET.npc then
        for _, o in ipairs(ET.npc.live) do
            if ET.npc.isMine(o.f) and o.z and not o.z:isDead() then table.insert(out, { name = o.f.name, n = o.z, f = o.f, key = o.f.uid }) end
        end
    end
    return out
end

-- \230\145\152\230\142\137\229\184\189\229\173\144\227\128\129\233\157\162\231\189\169\227\128\129\231\156\188\233\143\161\228\187\165\229\190\140\231\154\132\230\168\163\229\173\144\239\188\136\229\143\170\230\152\175\231\181\166\233\160\144\232\166\189\231\156\139\239\188\140\232\186\171\228\184\138\231\154\132\228\184\141\229\139\149\239\188\137
local HEAD = {}
for _, k in ipairs({ "HAT", "FULL_HAT", "MASK", "MASK_EYES", "MASK_FULL", "EYES", "LEFT_EYE", "RIGHT_EYE", "SCARF",
    "SWEATER_HAT", "JACKET_HAT", "JACKET_HAT_BULKY", "FULL_SUIT_HEAD", "FULL_SUIT_HEAD_SCBA" }) do HEAD[tostring(ItemBodyLocation[k])] = true end
function M.bareHead(n)
    local d = SurvivorFactory.CreateSurvivor(SurvivorType.Neutral, n:isFemale())
    d:getHumanVisual():copyFrom(n:getHumanVisual())
    d:getWornItems():clear()
    local w = n:getWornItems()
    for i = 0, w:size() - 1 do
        local wi = w:get(i)
        if not HEAD[tostring(wi:getLocation())] then d:setWornItem(wi:getLocation(), wi:getItem()) end
    end
    return d
end

-- \230\148\185\229\174\140\228\187\165\229\190\140\233\135\141\230\150\176\231\149\171\228\186\186
function M.redraw(who)
    who.n:resetModelNextFrame()
    if who.me then triggerEvent("OnClothingUpdated", who.n) end
end

-- \233\171\174\229\158\139 / \233\172\141\229\173\144\229\136\151\232\161\168\239\188\154{ id, \229\144\141\229\173\151 }
function M.hairList(female)
    local out, ids = {}, getAllHairStyles(female)
    local inst = getHairStylesInstance()
    for i = 0, ids:size() - 1 do
        local id = ids:get(i)
        local st = female and inst:FindFemaleStyle(id) or not female and inst:FindMaleStyle(id)
        if st and not st:isNoChoose() then
            table.insert(out, { id = id, name = id == "" and getText("IGUI_Hair_Bald") or tr("IGUI_Hair_" .. id, id) })
        end
    end
    table.sort(out, function(a, b) return a.name < b.name end)
    return out
end
function M.beardList()
    local out, ids = {}, getAllBeardStyles()
    for i = 0, ids:size() - 1 do
        local id = ids:get(i)
        table.insert(out, { id = id, name = id == "" and getText("IGUI_Beard_None") or tr("IGUI_Beard_" .. id, id) })
    end
    return out
end
function M.voiceList()
    local out, vs = {}, getAllVoiceStyles()
    for i = 0, vs:size() - 1 do
        local v = vs:get(i)
        table.insert(out, { prefix = v:getPrefix(), kind = v:getVoiceType(), name = tr("IGUI_Voice_" .. v:getName(), v:getName()) })
    end
    return out
end

-- \233\161\143\232\137\178\239\188\154\233\129\138\230\136\178\232\135\170\229\184\182\231\154\132\232\135\170\231\132\182\233\171\174\232\137\178 + \228\184\128\230\142\146\230\159\147\233\171\174\232\137\178
function M.hairColors()
    if M.colorCache then return M.colorCache end
    local out = {}
    local cc = getSpecificPlayer(0):getDescriptor():getCommonHairColor()
    for i = 0, cc:size() - 1 do
        local c = cc:get(i)
        table.insert(out, { r = c:getRedFloat(), g = c:getGreenFloat(), b = c:getBlueFloat() })
    end
    for _, c in ipairs({ { 0.95, 0.95, 0.95 }, { 0.62, 0.64, 0.68 }, { 0.05, 0.05, 0.06 }, { 0.85, 0.12, 0.12 }, { 0.95, 0.45, 0.10 },
        { 0.98, 0.80, 0.15 }, { 0.30, 0.75, 0.25 }, { 0.10, 0.60, 0.55 }, { 0.20, 0.55, 0.95 }, { 0.12, 0.20, 0.65 },
        { 0.50, 0.25, 0.80 }, { 0.80, 0.30, 0.75 }, { 0.98, 0.55, 0.72 }, { 0.55, 0.85, 0.95 }, { 0.70, 0.90, 0.55 } }) do
        table.insert(out, { r = c[1], g = c[2], b = c[3], dyed = true })
    end
    M.colorCache = out
    return out
end
-- \229\146\140\233\129\138\230\136\178\229\137\181\229\187\186\232\167\146\232\137\178\231\149\140\233\157\162\228\184\128\230\168\163\231\154\132 5 \231\168\174\232\134\154\232\137\178
M.SKINS = { { r = 1, g = 0.91, b = 0.72 }, { r = 0.98, g = 0.79, b = 0.49 }, { r = 0.8, g = 0.65, b = 0.45 }, { r = 0.54, g = 0.38, b = 0.25 }, { r = 0.36, g = 0.25, b = 0.14 } }

function M.setHair(who, id)
    who.n:getHumanVisual():setHairModel(id)
    who.n:resetHairGrowingTime()
    M.redraw(who)
end
function M.setBeard(who, id)
    who.n:getHumanVisual():setBeardModel(id)
    who.n:resetBeardGrowingTime()
    M.redraw(who)
end
function M.setHairColor(who, c)
    local v, ic = who.n:getHumanVisual(), ImmutableColor.new(c.r, c.g, c.b, 1)
    v:setHairColor(ic); v:setBeardColor(ic); v:setNaturalHairColor(ic); v:setNaturalBeardColor(ic)
    M.redraw(who)
end
function M.setSkin(who, i)
    who.n:getHumanVisual():setSkinTextureIndex(i)
    M.redraw(who)
end
-- \232\131\184\230\175\155\227\128\129\231\153\188\232\140\172\227\128\129\232\131\161\232\140\172
local function stubble(n, beard) return beard and "Base.M_Beard_Stubble" or n:isFemale() and "Base.F_Hair_Stubble" or "Base.M_Hair_Stubble" end
function M.hasStubble(who, beard) return who.n:getHumanVisual():hasBodyVisualFromItemType(stubble(who.n, beard)) end
function M.setStubble(who, beard, on)
    local v, t = who.n:getHumanVisual(), stubble(who.n, beard)
    if on then v:addBodyVisualFromItemType(t) else v:removeBodyVisualFromItemType(t) end
    M.redraw(who)
end
function M.setVoice(who, vc)
    local d = who.n:getDescriptor()
    d:setVoicePrefix(vc.prefix); d:setVoiceType(vc.kind)
end
function M.setGender(who, female)
    local n = who.n
    if n:isFemale() == female then return end
    local v = n:getHumanVisual()
    local hadHair = M.hasStubble(who, false)
    if hadHair then v:removeBodyVisualFromItemType(stubble(n, false)) end
    n:setFemale(female)
    if hadHair then v:addBodyVisualFromItemType(stubble(n, false)) end
    if female then
        v:setBeardModel(""); v:removeBodyVisualFromItemType("Base.M_Beard_Stubble"); v:setBodyHairIndex(-1)
    end
    -- \229\142\159\228\190\134\231\154\132\233\171\174\229\158\139\229\143\166\228\184\128\229\128\139\230\128\167\229\136\165\230\178\146\230\156\137\239\188\140\229\176\177\230\143\155\230\136\144\231\172\172\228\184\128\229\128\139\230\156\137\231\154\132
    local cur, ok, list = v:getHairModel(), false, M.hairList(female)
    for _, h in ipairs(list) do if h.id == cur then ok = true end end
    if not ok and list[1] then v:setHairModel(list[1].id) end
    for _, vc in ipairs(M.voiceList()) do
        if vc.prefix == (female and "VoiceFemale" or "VoiceMale") then M.setVoice(who, vc); break end
    end
    if who.f then who.f.gender = female and 2 or 1 end
    M.redraw(who)
end
function M.randomLook(who)
    local female = who.n:isFemale()
    local hl, cs = M.hairList(female), M.hairColors()
    local v = who.n:getHumanVisual()
    v:setHairModel(U.pick(hl).id)
    if not female then v:setBeardModel(U.pick(M.beardList()).id) end
    v:setSkinTextureIndex(ZombRand(5))
    local c = cs[ZombRand(1, 21)]
    M.setHairColor(who, c)
end

-- =====================================================================
-- \232\186\171\233\171\148\229\130\183\229\139\162
-- =====================================================================
-- \230\178\187\229\165\189\228\184\128\229\128\139\233\131\168\228\189\141\239\188\155\232\186\171\228\184\138\229\134\141\230\178\146\230\156\137\229\184\182\230\174\173\229\177\141\231\151\133\230\175\146\231\154\132\229\130\183\229\143\163\230\153\130\239\188\140\231\151\133\230\175\146\228\185\159\228\184\128\232\181\183\230\184\133\230\142\137
function M.healPart(p, part)
    local bad = part:IsInfected()
    part:RestoreToFullHealth()
    if not bad then return end
    local parts = p:getBodyDamage():getBodyParts()
    for i = 0, parts:size() - 1 do if parts:get(i):IsInfected() then return end end
    if ET.npc then ET.npc.cure(p) end
end
function M.wounded(part) return part:HasInjury() or part:bandaged() or part:stitched() or part:isSplint() end
function M.hurt(part)
    return part:HasInjury() or part:bandaged() or part:stitched() or part:isSplint() or part:getHealth() < 99.5
end

-- =====================================================================
-- \231\168\174\231\148\176\229\146\140\232\168\173\230\150\189
-- =====================================================================
local function eachSquare(p, radius, fn)
    local cx, cy, cz = floor(p:getX()), floor(p:getY()), floor(p:getZ())
    local cell = getCell()
    for x = cx - radius, cx + radius do
        for y = cy - radius, cy + radius do
            local sq = cell:getGridSquare(x, y, cz)
            if sq then fn(sq) end
        end
    end
end
M.eachSquare = eachSquare

function M.plants(p, radius)
    local out = {}
    local sys = SFarmingSystem and SFarmingSystem.instance
    if not sys then return out end
    for i = 1, sys:getLuaObjectCount() do
        local pl = sys:getLuaObjectByIndex(i)
        if pl and pl.state ~= "plow" and pl.typeOfSeed and max(math.abs(pl.x - p:getX()), math.abs(pl.y - p:getY())) <= radius and pl:getSquare() then
            table.insert(out, pl)
        end
    end
    return out
end
function M.plantName(pl) return trOpt("Farming_" .. pl.typeOfSeed) or pl.typeOfSeed end
function M.plantSick(pl) return (pl.mildewLvl or 0) > 0 or (pl.aphidLvl or 0) > 0 or (pl.fliesLvl or 0) > 0 or (pl.slugsLvl or 0) > 0 or pl.hasWeeds == true end

local function waterPlant(pl)
    pl.waterLvl = min(100, pl.waterNeededMax or 100)
    pl.lastWaterHour = SFarmingSystem.instance.hoursElapsed
end
local function curePlant(pl)
    if pl:hasVisibleFlies() and pl:getSquare() then pl:getSquare():setHasFlies(false) end
    pl.mildewLvl, pl.aphidLvl, pl.fliesLvl, pl.slugsLvl = 0, 0, 0, 0
    pl.hasWeeds = false
    pl.health = max(pl.health or 0, 100)
end
local function plantDone(pl)
    local s = farming_vegetableconf.getSpriteName(pl)
    if s then pl:setSpriteName(s) end
    pl:saveData()
end
-- \233\149\183\229\164\167\239\188\154steps = nil \228\184\128\231\155\180\233\149\183\229\136\176\232\131\189\230\148\182
local function growPlant(pl, steps)
    if pl.state ~= "seeded" then return false end
    local n = 0
    while n < (steps or 15) and not (steps == nil and pl:canHarvest()) do
        waterPlant(pl); curePlant(pl)
        SFarmingSystem.instance:growPlant(pl, nil, true)
        n = n + 1
        if pl.state ~= "seeded" then break end
    end
    waterPlant(pl); curePlant(pl)
    plantDone(pl)
    return n > 0
end

function M.farmDo(p, what, radius)
    local list, n = M.plants(p, radius), 0
    for _, pl in ipairs(list) do
        if what == "ripen" then if pl:isAlive() and not pl:canHarvest() and growPlant(pl) then n = n + 1 end
        elseif what == "grow" then if pl:isAlive() and not pl:canHarvest() and growPlant(pl, 1) then n = n + 1 end
        elseif what == "water" then if pl:isAlive() then waterPlant(pl); pl:saveData(); n = n + 1 end
        elseif what == "cure" then if pl:isAlive() then curePlant(pl); pl:saveData(); n = n + 1 end
        elseif what == "harvest" then if pl:canHarvest() then SFarmingSystem.instance:harvest(pl, p); n = n + 1 end
        elseif what == "dead" then if not pl:isAlive() then SFarmingSystem.instance:removePlant(pl); n = n + 1 end end
    end
    local text = { ripen = _L("\230\163\181\228\189\156\231\137\169\230\136\144\231\134\159\228\186\134\239\188\140\229\143\175\228\187\165\230\148\182\228\186\134", 1530), grow = _L("\230\163\181\228\189\156\231\137\169\233\149\183\228\186\134\228\184\128\230\136\170", 1531), water = _L("\230\163\181\228\189\156\231\137\169\230\190\134\229\165\189\230\176\180\228\186\134", 1532), cure = _L("\230\163\181\228\189\156\231\137\169\231\151\133\232\159\178\229\174\179\229\146\140\233\155\156\232\141\137\233\131\189\230\178\146\228\186\134", 1533),
        harvest = _L("\230\163\181\228\189\156\231\137\169\230\148\182\229\165\189\228\186\134\239\188\136\229\156\168\232\131\140\229\140\133\232\163\161\239\188\137", 1534), dead = _L("\230\163\181\230\158\175\230\173\187\231\154\132\230\184\133\230\142\137\228\186\134", 1535) }
    if n > 0 then say(p, n .. " " .. text[what]) else warn(p, #list == 0 and (_L("\233\153\132\232\191\145 ", 1517) .. radius .. _L(" \230\160\188\230\178\146\230\156\137\231\168\174\230\157\177\232\165\191", 1536)) or _L("\230\178\146\230\156\137\233\156\128\232\166\129\232\153\149\231\144\134\231\154\132\228\189\156\231\137\169", 1537)) end
end

function M.generators(p, radius)
    local out = {}
    eachSquare(p, radius, function(sq) local g = sq:getGenerator(); if g then table.insert(out, g) end end)
    return out
end

function M.generatorDo(p, what, radius)
    local list = M.generators(p, radius)
    for _, g in ipairs(list) do
        if what == "fuel" then g:setFuel(g:getMaxFuel())
        elseif what == "fix" then g:setCondition(100)
        elseif what == "off" then g:setActivated(false)
        elseif what == "on" then
            if g:getFuel() <= 0 then g:setFuel(g:getMaxFuel()) end
            if g:getCondition() <= 0 then g:setCondition(100) end
            g:setConnected(true); g:setActivated(true)
        end
        if isServer() then g:sync() end
    end
    local text = { fuel = _L("\229\138\160\230\187\191\230\178\185\228\186\134", 1538), fix = _L("\228\191\174\229\165\189\228\186\134", 1539), on = _L("\229\149\159\229\139\149\228\186\134", 1540), off = _L("\233\151\156\230\142\137\228\186\134", 1541) }
    if #list > 0 then say(p, #list .. _L(" \232\135\186\231\153\188\233\155\187\230\169\159", 1542) .. text[what]) else warn(p, _L("\233\153\132\232\191\145 ", 1517) .. radius .. _L(" \230\160\188\230\178\146\230\156\137\231\153\188\233\155\187\230\169\159", 1543)) end
end

-- \233\155\168\230\176\180\230\161\182\227\128\129\230\176\180\230\167\189\227\128\129\230\156\168\230\161\182\233\128\153\228\186\155\232\163\157\230\187\191\228\185\190\230\183\168\231\154\132\230\176\180\239\188\136\232\163\157\232\145\151\230\178\185\231\154\132\228\184\141\229\139\149\239\188\137
function M.fillWater(p, radius)
    local n = 0
    eachSquare(p, radius, function(sq)
        local objs = sq:getObjects()
        for i = 0, objs:size() - 1 do
            local o = objs:get(i)
            local fc = o:getFluidContainer()
            if fc and fc:getCapacity() > 0 and fc:getAmount() < fc:getCapacity() - 0.01 and (fc:isEmpty() or o:hasWater()) then
                o:addFluid(FluidType.Water, fc:getCapacity() - fc:getAmount())
                if isServer() then o:sync() end
                n = n + 1
            end
        end
    end)
    if n > 0 then say(p, n .. _L(" \229\128\139\230\176\180\230\161\182\227\128\129\230\176\180\230\167\189\232\163\157\230\187\191\228\186\134\230\176\180", 1544)) else warn(p, _L("\233\153\132\232\191\145\230\178\146\230\156\137\232\131\189\232\163\157\230\176\180\231\154\132\230\161\182\230\136\150\230\176\180\230\167\189", 1545)) end
end

function M.fellTrees(p, radius)
    local list = {}
    eachSquare(p, radius, function(sq) if sq:getTree() then table.insert(list, sq) end end)
    if #list == 0 then warn(p, _L("\233\153\132\232\191\145 ", 1517) .. radius .. _L(" \230\160\188\230\178\146\230\156\137\230\168\185", 1546)); return end
    batch(#list, function(i)
        local t = list[i]:getTree()
        if not t then return false end
        t:toppleTree(p)
    end, function(n) say(p, _L("\231\160\141\229\128\146\228\186\134 ", 1547) .. n .. _L(" \230\163\181\230\168\185\239\188\140\230\156\168\233\160\173\230\142\137\229\156\168\229\156\176\228\184\138", 1548)) end, 4)
end
-- \233\155\156\232\141\137\227\128\129\231\129\140\230\156\168\239\188\136\229\146\140\229\142\159\231\137\136\227\128\140\233\153\164\232\141\137\227\128\141\232\170\141\231\154\132\230\152\175\229\144\140\228\184\128\231\168\174\230\168\153\232\168\152\239\188\137
function M.clearGrass(p, radius)
    local n = 0
    eachSquare(p, radius, function(sq)
        local objs = sq:getObjects()
        for i = objs:size() - 1, 0, -1 do
            local o = objs:get(i)
            local sp = o:getSprite()
            if sp and not instanceof(o, "IsoTree") and sp:getProperties():has(IsoFlagType.canBeRemoved) then
                sq:transmitRemoveItemFromSquare(o)
                n = n + 1
            end
        end
    end)
    if n > 0 then say(p, _L("\230\184\133\230\142\137\228\186\134 ", 621) .. n .. _L(" \232\153\149\233\155\156\232\141\137\231\129\140\230\156\168", 1549)) else warn(p, _L("\233\153\132\232\191\145\230\178\146\230\156\137\233\155\156\232\141\137", 1550)) end
end

function M.animals(p, radius)
    local out, list = {}, getCell():getAnimals()
    for i = 0, list:size() - 1 do
        local a = list:get(i)
        if not a:isDead() and a:DistToSquared(p) <= radius * radius then table.insert(out, a) end
    end
    return out
end
function M.animalDo(p, what, radius)
    local list, n = M.animals(p, radius), 0
    for _, a in ipairs(list) do
        local d = a:getData()
        if what == "feed" then
            a:getStats():set(CharacterStat.HUNGER, 0); a:getStats():set(CharacterStat.THIRST, 0); n = n + 1
        elseif what == "love" then
            a:setHealth(1); a:setDebugStress(0); a:setDebugAcceptance(p, 100); n = n + 1
        elseif what == "milk" then
            local any = false
            if a:hasUdder() and a:canBeMilked() then
                -- \230\178\146\231\148\159\233\129\142\229\176\143\229\180\189\231\154\132\230\175\141\231\137\155\230\156\172\228\190\134\230\178\146\230\156\137\229\165\182\239\188\154\229\133\136\232\174\147\229\174\131\230\156\137\229\165\182\239\188\140\229\134\141\230\138\138\229\165\182\233\135\143\229\138\160\230\187\191\239\188\136\229\137\155\229\165\189\230\187\191\239\188\140\228\184\141\230\156\131\230\188\178\229\165\182\231\148\159\231\151\133\239\188\137
                d:setCanHaveMilk(true)
                if d:canHaveMilk() then
                    d:setMaxMilkActual(d:getMaxMilk())
                    d:setMilkQuantity(d:getMaxMilk())
                    any = true
                end
            end
            if d:getMaxWool() > 0 then d:setWoolQuantity(d:getMaxWool(), true); any = true end
            if any then n = n + 1 end
        elseif what == "egg" then
            if a:canHaveEggs() and a:isFemale() then a:debugForceEgg(); n = n + 1 end
        end
    end
    local text = { feed = _L("\229\143\170\229\139\149\231\137\169\229\144\131\233\163\189\229\150\157\232\182\179\228\186\134", 1551), love = _L("\229\143\170\229\139\149\231\137\169\229\129\165\229\129\165\229\186\183\229\186\183\239\188\140\232\128\140\228\184\148\229\190\136\232\166\170\232\191\145\228\189\160", 1552), milk = _L("\229\143\170\229\139\149\231\137\169\229\143\175\228\187\165\230\147\160\229\165\182\227\128\129\229\137\170\230\175\155\228\186\134", 1553), egg = _L("\229\143\170\229\139\149\231\137\169\233\166\172\228\184\138\228\184\139\232\155\139", 1554) }
    if n > 0 then say(p, n .. " " .. text[what]) else warn(p, #list == 0 and (_L("\233\153\132\232\191\145 ", 1517) .. radius .. _L(" \230\160\188\230\178\146\230\156\137\229\139\149\231\137\169", 1555)) or _L("\233\153\132\232\191\145\231\154\132\229\139\149\231\137\169\233\131\189\231\148\168\228\184\141\228\184\138\233\128\153\229\128\139", 1556)) end
end

-- =====================================================================
-- \228\184\150\231\149\140\229\156\176\229\156\150\229\146\140\229\176\143\229\156\176\229\156\150\239\188\154\229\143\179\233\141\181\232\143\156\229\150\174
-- =====================================================================
local function mapMenu(map, x, y)
    local p = getSpecificPlayer(0)
    if not p or p:isDead() or not ET.has("trainer") then return false end
    local wx, wy = map.mapAPI:uiToWorldX(x, y), map.mapAPI:uiToWorldY(x, y)
    if not getWorld():getMetaGrid():isValidChunk(floor(wx / 8), floor(wy / 8)) then return false end       -- \228\184\128\229\161\138\230\152\175 8 \230\160\188\239\188\136\229\142\159\231\137\136\232\143\156\229\150\174\233\130\132\230\140\137\232\136\138\231\137\136\231\154\132 10 \230\160\188\231\174\151\239\188\140\233\157\160\233\130\138\231\154\132\229\156\176\230\150\185\230\156\131\229\136\164\230\150\183\233\140\175\239\188\137
    wx, wy = floor(wx), floor(wy)
    local d = floor(sqrt((wx - p:getX()) ^ 2 + (wy - p:getY()) ^ 2) + 0.5)
    local ctx = ISContextMenu.get(0, x + map:getAbsoluteX(), y + map:getAbsoluteY())
    ctx:addOption(_L("\229\130\179\233\128\129\229\136\176\233\128\153\232\163\161\239\188\136", 1557) .. d .. _L(" \230\160\188\239\188\137", 1558), p, function()
        if ISWorldMap_instance and ISWorldMap_instance:isVisible() then ISWorldMap.HideWorldMap(0) end
        ET.teleport(p, wx, wy, 0)
    end)
    if ET.npc and #ET.npc.live > 0 and d <= 70 then
        ctx:addOption(_L("\233\154\138\228\188\141\229\142\187\233\128\153\232\163\161", 1559), p, function() ET.npc.teamGo(p, wx, wy, 0, false) end)
        ctx:addOption(_L("\233\154\138\228\188\141\229\174\136\228\189\143\233\128\153\232\163\161", 1560), p, function() ET.npc.teamGo(p, wx, wy, 0, true) end)
    end
    ctx:addOption(_L("\230\148\182\232\151\143\233\128\153\229\128\139\228\189\141\231\189\174", 1561), p, function()
        local w, h = 320, 150
        local box = ISTextBox:new(getCore():getScreenWidth() / 2 - w / 2, getCore():getScreenHeight() / 2 - h / 2, w, h,
            _L("\231\181\166\233\128\153\229\128\139\228\189\141\231\189\174\232\181\183\229\128\139\229\144\141\229\173\151", 1562), _L("\229\156\176\229\156\150\230\168\153\232\168\152", 1563), nil, function(_, btn)
                if btn.internal ~= "OK" then return end
                local n = trim(btn.parent.entry:getText())
                if n == "" then n = _L("\229\156\176\229\156\150\230\168\153\232\168\152", 1563) end
                local dd = data(p)
                dd.bookmarks = dd.bookmarks or {}
                table.insert(dd.bookmarks, { name = n, x = wx, y = wy, z = 0 })
                say(p, _L("\229\183\178\230\148\182\232\151\143\239\188\154", 805) .. n .. _L("\239\188\136\229\156\168\227\128\140\229\130\179\233\128\129\227\128\141\233\160\129\239\188\137", 1564))
            end, 0)
        box:initialise()
        box:addToUIManager()
        box:setAlwaysOnTop(true)
    end)
    ctx:addOption(_L("\232\168\173\231\130\186\229\190\169\230\180\187\233\187\158", 1565), p, function()
        ET.gconf().respawn = { x = wx + 0.5, y = wy + 0.5, z = 0, name = _L("\229\156\176\229\156\150\228\184\138\233\129\184\231\154\132\228\189\141\231\189\174", 1566) }
        say(p, string.format(_L("\229\190\169\230\180\187\233\187\158\232\168\173\229\156\168 %d, %d", 1567), wx, wy))
    end)
    return true
end

local function patchMaps()
    if M.mapsDone or not ISWorldMap or not ISMiniMapInner then return end
    M.mapsDone = true
    local orig = ISWorldMap.onRightMouseUp
    function ISWorldMap:onRightMouseUp(x, y)
        local r = orig(self, x, y)
        if r or getDebug() then return r end
        return mapMenu(self, x, y)
    end
    local mini = ISMiniMapInner.onRightMouseUp
    function ISMiniMapInner:onRightMouseUp(x, y)
        if getDebug() or not self.rightMouseDown then return mini(self, x, y) end
        self.rightMouseDown = false
        mapMenu(self, x, y)
    end
end

-- \229\130\179\233\128\129\228\187\165\229\190\140\239\188\154\232\144\189\229\156\168\231\137\134\232\163\161\227\128\129\230\168\185\228\184\138\227\128\129\229\174\182\229\133\183\232\163\161\231\154\132\232\169\177\239\188\140\230\140\170\229\136\176\230\151\129\233\130\138\231\154\132\231\169\186\229\156\176
-- \231\137\169\229\147\129\230\172\132\230\173\163\233\150\139\232\145\151\230\159\144\232\188\155\232\187\138\231\154\132\229\190\140\229\130\153\231\174\177\230\153\130\239\188\140\232\187\138\228\184\128\228\184\139\229\173\144\230\178\146\228\186\134\239\188\136\229\130\179\233\128\129\232\181\176\227\128\129\229\136\170\232\187\138\239\188\137\239\188\140\229\142\159\231\137\136\231\149\140\233\157\162\230\156\131\233\128\163\232\183\179\229\185\190\229\128\139\231\180\133\229\173\151\239\188\154\229\133\136\230\143\155\230\136\144\231\156\139\229\156\176\233\157\162
function ET._lootToFloor(p)
    local page = getPlayerLoot(p:getPlayerNum())
    local inv = page and page.inventory
    if inv and inv:getVehiclePart() then page:setNewContainer(ISInventoryPage.GetFloorContainer(p:getPlayerNum())) end
end

local teleport = ET.teleport
function ET.teleport(p, x, y, z)
    if not p:getVehicle() then ET._lootToFloor(p) end
    teleport(p, x, y, z)
    M.landUntil, M.landAt = now() + 6000, now() + 300
end
local function landTick(p, t)
    if not M.landUntil or t < M.landAt then return end
    local sq = p:getCurrentSquare()
    if t > M.landUntil then M.landUntil = nil; return end
    if not sq or not ET.npc or p:getVehicle() then return end
    M.landUntil = nil
    local wet = ET._isWater(sq)
    if wet or sq:isSolid() or sq:isSolidTrans() or sq:getTree() then
        local x, y = ET.npc.freeSpot(sq:getX(), sq:getY(), sq:getZ(), 1, wet and 30 or 8)     -- \230\142\137\229\156\168\230\185\150\232\163\161\227\128\129\230\178\179\232\163\161\239\188\154\230\137\190\230\156\128\232\191\145\231\154\132\229\178\184
        if x then p:teleportTo(x, y, sq:getZ())
        elseif wet then ET.util.warn(p, _L("\233\128\153\232\163\161\230\152\175\230\176\180\233\157\162\239\188\140\233\153\132\232\191\145\230\178\146\230\156\137\229\178\184\239\188\140\230\143\155\229\128\139\229\156\176\230\150\185\229\130\179\233\128\129", 1568)) end
    end
end

-- =====================================================================
-- \231\137\169\229\147\129\231\183\168\232\188\175\239\188\154\230\175\143\228\184\128\233\160\133\230\128\142\233\186\188\232\174\128\227\128\129\230\128\142\233\186\188\230\148\185
--   keep \231\154\132\229\185\190\233\160\133\233\129\138\230\136\178\228\184\141\229\173\152\233\128\178\229\173\152\230\170\148\239\188\140\232\168\152\229\156\168\231\137\169\229\147\129\232\135\170\229\183\177\231\154\132\230\149\184\230\147\154\232\163\161\239\188\136ET_edit\239\188\137\239\188\140\232\174\128\230\170\148\229\190\140\227\128\129\230\139\191\229\136\176\230\137\139\228\184\138\230\153\130\229\134\141\229\165\151\231\148\168
-- =====================================================================
local E = { def = {} }
M.edit = E
-- \230\156\137\229\136\131\231\154\132\230\173\166\229\153\168\239\188\140\233\129\138\230\136\178\231\181\166\229\135\186\231\154\132\230\149\184\229\128\188\229\183\178\231\182\147\230\140\137\233\139\146\229\136\169\231\168\139\229\186\166\230\137\147\233\129\142\230\138\152\239\188\140\232\174\128\231\154\132\230\153\130\229\128\153\233\130\132\229\142\159
local function sharp(it) return it:hasSharpness() and max(0.01, it:getSharpness()) or 1 end
local function sharpMul(it) return it:hasSharpness() and it:getSharpnessMultiplier() or 1 end
-- \231\160\141\230\168\185\227\128\129\231\160\184\233\150\128\230\152\175\230\149\180\230\149\184\239\188\140\230\140\137\233\139\146\229\136\169\230\137\147\233\129\142\230\138\152\229\176\177\233\130\132\229\142\159\228\184\141\230\186\150\239\188\154\230\178\146\230\148\185\233\129\142\231\154\132\231\155\180\230\142\165\231\156\139\228\184\128\230\138\138\229\133\168\230\150\176\231\154\132
local factory = {}
local function factoryInt(w, name)
    local full = w:getFullType()
    local f = factory[full]
    if not f then
        local n = instanceItem(full)
        if n:hasSharpness() then n:setSharpness(1) end
        f = { tree = n:getTreeDamage(), door = n:getDoorDamage() }
        factory[full] = f
    end
    return f[name]
end
local function fd(id, name, step, mn, mx, get, set, hint, keep)
    E.def[id] = { id = id, name = name, step = step, mn = mn, mx = mx, get = get, set = set, hint = hint, keep = keep }
end

fd("condMax", _L("\230\156\128\229\164\167\232\128\144\228\185\133", 1569), 5, 1, 127, function(it) return it:getConditionMax() end, function(it, v)
    local full = it:hasHeadCondition() and it:getHeadCondition() >= it:getHeadConditionMax()
    it:setConditionMax(floor(v))
    if it:getCondition() > floor(v) then it:setCondition(floor(v)) end
    if it:hasHeadCondition() and (full or it:getHeadCondition() > it:getHeadConditionMax()) then it:setHeadCondition(it:getHeadConditionMax()) end
end, _L("\230\156\128\229\164\154 127\239\188\136\229\134\141\229\164\167\229\173\152\230\170\148\229\176\177\232\168\152\228\184\141\228\184\139\228\186\134\239\188\137", 1570), true)
fd("cond", _L("\232\128\144\228\185\133", 1571), 1, 0, 127, function(it) return it:getCondition() end, function(it, v) it:setCondition(floor(v)) end, _L("\229\136\176 0 \229\176\177\229\163\158\228\186\134\239\188\140\228\184\141\230\156\131\232\182\133\233\129\142\230\156\128\229\164\167\232\128\144\228\185\133", 1572))
fd("head", _L("\233\160\173\233\131\168\232\128\144\228\185\133", 1573), 1, 0, function(it) return it:getHeadConditionMax() end, function(it) return it:getHeadCondition() end, function(it, v) it:setHeadCondition(floor(v)) end,
    _L("\230\150\167\233\160\173\227\128\129\233\140\152\233\160\173\233\128\153\228\184\128\230\174\181\231\154\132\232\128\144\228\185\133\239\188\140\229\136\176 0 \233\160\173\229\176\177\230\142\137\228\186\134\239\188\155\229\136\128\229\136\131\232\131\189\231\163\168\229\164\154\229\136\169\228\185\159\231\156\139\229\174\131", 1574))
fd("sharp", _L("\233\139\146\229\136\169 %", 1575), 10, 0, 100, function(it) return round(it:getSharpness() * 100) end, function(it, v) it:setSharpness(v / 100) end,
    _L("\232\182\138\233\136\141\229\130\183\229\174\179\232\182\138\228\189\142\239\188\140\231\160\141\232\145\151\231\160\141\232\145\151\230\156\131\232\174\138\233\136\141\227\128\130\232\128\144\228\185\133\228\184\141\230\187\191\229\176\177\229\136\176\228\184\141\228\186\134 100", 1576))
fd("weight", _L("\233\135\141\233\135\143", 73), 0.1, 0, nil, function(it) return it:getActualWeight() end, function(it, v)
    it:setCustomWeight(true); it:setActualWeight(v); it:setWeight(v)
end, _L("\229\133\172\230\150\164", 1577))
fd("dmgMin", _L("\230\156\128\229\176\143\229\130\183\229\174\179", 1578), 0.5, 0, nil, function(w) return w:getMinDamage() end, function(w, v) w:setMinDamage(v) end, _L("\230\153\174\233\128\154\230\174\173\229\177\141\229\164\167\231\180\132 1.5 \229\136\176 2 \233\187\158\232\161\128", 1579))
fd("dmgMax", _L("\230\156\128\229\164\167\229\130\183\229\174\179", 1580), 0.5, 0, nil, function(w)
    local a, b = w:getMinDamage(), w:getMaxDamage()
    return b > a and a + (b - a) / sharpMul(w) or b
end, function(w, v) w:setMaxDamage(v) end, _L("\230\175\143\230\172\161\230\137\147\228\184\173\229\156\168\230\156\128\229\176\143\229\146\140\230\156\128\229\164\167\228\185\139\233\150\147\233\154\168\230\169\159", 1581))
fd("range", _L("\229\176\132\231\168\139", 78), 0.5, 0, nil, function(w) return w:getMaxRange() end, function(w, v) w:setMaxRange(v) end, _L("\230\160\188", 1582))
fd("hits", _L("\228\184\128\230\172\161\230\137\147\229\185\190\229\128\139", 1583), 1, 1, nil, function(w) return w:getMaxHitCount() end, function(w, v) w:setMaxHitCount(floor(v)) end, _L("\228\184\128\228\184\139\230\156\128\229\164\154\230\137\147\228\184\173\229\185\190\229\128\139\230\174\173\229\177\141", 1584), true)
fd("crit", _L("\230\154\180\230\147\138\231\142\135", 1585), 5, 0, 100, function(w) return w:getCriticalChance() / sharp(w) end, function(w, v) w:setCriticalChance(v) end, _L("\231\153\190\229\136\134\230\175\148", 1586), true)
fd("critMul", _L("\230\154\180\230\147\138\229\128\141\231\142\135", 1587), 0.5, 0, nil, function(w) return w:getCriticalDamageMultiplier() / sharpMul(w) end,
    function(w, v) w:setCriticalDamageMultiplier(v) end, _L("\230\154\180\230\147\138\230\153\130\229\130\183\229\174\179\228\185\152\229\164\154\229\176\145", 1588), true)
fd("speed", _L("\230\148\187\230\147\138\233\128\159\229\186\166", 1589), 0.1, 0.1, nil, function(w) return w:getBaseSpeed() end, function(w, v) w:setBaseSpeed(v) end, _L("1 \230\152\175\230\173\163\229\184\184\239\188\140\232\182\138\229\164\167\230\143\174\229\190\151\232\182\138\229\191\171", 1590), true)
fd("tree", _L("\231\160\141\230\168\185\229\168\129\229\138\155", 1591), 5, 0, nil, function(w) return w:hasSharpness() and factoryInt(w, "tree") or w:getTreeDamage() end, function(w, v) w:setTreeDamage(floor(v)) end,
    _L("\232\182\138\229\164\167\231\160\141\229\128\146\228\184\128\230\163\181\230\168\185\231\154\132\230\172\161\230\149\184\232\182\138\229\176\145\239\188\140\230\150\167\233\160\173\228\184\128\232\136\172 35 \229\183\166\229\143\179", 1592), true)
fd("door", _L("\231\160\184\233\150\128\229\168\129\229\138\155", 1593), 5, 0, nil, function(w) return w:hasSharpness() and factoryInt(w, "door") or w:getDoorDamage() end, function(w, v) w:setDoorDamage(floor(v)) end,
    _L("\231\160\184\233\150\128\227\128\129\231\160\184\231\170\151\230\157\191\227\128\129\231\160\184\232\187\138\231\154\132\229\168\129\229\138\155", 1594), true)
fd("ammo", _L("\229\189\136\229\140\163\229\174\185\233\135\143", 1595), 5, 1, nil, function(it) return it:getMaxAmmo() end, function(it, v) it:setMaxAmmo(floor(v)) end,
    _L("\231\148\168\229\189\136\229\140\163\231\154\132\230\167\141\239\188\140\232\163\157\228\184\138\229\189\136\229\140\163\228\187\165\229\190\140\228\187\165\229\189\136\229\140\163\232\163\161\231\154\132\229\173\144\229\189\136\231\130\186\230\186\150\239\188\154\229\189\136\229\140\163\230\156\172\232\186\171\228\185\159\232\131\189\230\139\191\228\190\134\230\148\185", 1596), true)
fd("hit", _L("\229\145\189\228\184\173\231\142\135", 1597), 5, 0, nil, function(w) return w:getHitChance() end, function(w, v) w:setHitChance(floor(v)) end, _L("\230\137\147\233\150\139\231\158\132\230\186\150\229\132\170\229\140\150\230\153\130\239\188\140\231\148\177\227\128\140\231\158\132\230\186\150\231\179\187\231\181\177\227\128\141\230\142\165\231\174\161", 1598))
fd("cap", _L("\229\174\185\233\135\143", 1599), 5, 1, function(it) return max(1, floor(50 - it:getActualWeight())) end, function(it) return max(0, it:getCapacity()) end,
    function(it, v) it:setCapacity(floor(v)) end, _L("\233\129\138\230\136\178\232\166\143\229\174\154\239\188\154\229\140\133\229\138\160\228\184\138\232\163\161\233\157\162\231\154\132\230\157\177\232\165\191\230\156\128\229\164\154 50 \229\133\172\230\150\164", 1600))
fd("reduce", _L("\230\184\155\233\135\141 %", 1601), 5, 0, 100, function(it) return it:getWeightReduction() end, function(it, v) it:setWeightReduction(floor(v)) end,
    _L("\232\131\140\232\145\151\231\154\132\230\153\130\229\128\153\239\188\140\232\163\161\233\157\162\231\154\132\230\157\177\232\165\191\232\188\149\231\153\190\229\136\134\228\185\139\229\185\190\227\128\130100 = \229\174\140\229\133\168\228\184\141\228\189\148\232\178\160\233\135\141", 1602))
fd("bite", _L("\229\146\172\229\130\183\233\152\178\232\173\183", 1603), 5, 0, 100, function(c) return c:getBiteDefense() end, function(c, v) c:setBiteDefense(v) end, _L("\231\153\190\229\136\134\230\175\148\239\188\140100 = \233\128\153\228\187\182\232\161\163\230\156\141\232\147\139\228\189\143\231\154\132\229\156\176\230\150\185\229\146\172\228\184\141\231\169\191", 1604), true)
fd("scratch", _L("\230\138\147\229\130\183\233\152\178\232\173\183", 1605), 5, 0, 100, function(c) return c:getScratchDefense() end, function(c, v) c:setScratchDefense(v) end, _L("\231\153\190\229\136\134\230\175\148\239\188\140100 = \232\147\139\228\189\143\231\154\132\229\156\176\230\150\185\230\138\147\228\184\141\231\160\180", 1606), true)
fd("bullet", _L("\233\152\178\229\189\136", 1607), 5, 0, 100, function(c) return c:getBulletDefense() end, function(c, v) c:setBulletDefense(v) end, _L("\231\153\190\229\136\134\230\175\148", 1586), true)
fd("warm", _L("\228\191\157\230\154\150", 1608), 0.1, 0, nil, function(c) return c:getInsulation() end, function(c, v) c:setInsulation(v) end, _L("0 = \228\184\141\228\191\157\230\154\150\239\188\1401 = \229\190\136\230\154\150", 1609), true)
fd("wind", _L("\233\152\178\233\162\168", 1610), 0.1, 0, nil, function(c) return c:getWindresistance() end, function(c, v) c:setWindresistance(v) end, _L("0 \229\136\176 1", 1611), true)
fd("rain", _L("\233\152\178\230\176\180", 1612), 0.1, 0, nil, function(c) return c:getWaterResistance() end, function(c, v) c:setWaterResistance(v) end, _L("0 \229\136\176 1\239\188\1401 = \233\155\168\230\183\139\228\184\141\233\128\143", 1613), true)
-- \233\163\159\231\137\169\231\154\132\233\135\141\233\135\143\230\156\131\232\183\159\232\145\151\233\163\189\232\133\185\229\128\188\232\174\138\239\188\140\229\133\136\229\155\186\229\174\154\228\189\143
local function fixWeight(f)
    if f:isCustomWeight() then return end
    local w = f:getActualWeight()
    f:setCustomWeight(true); f:setActualWeight(w); f:setWeight(w)
end
fd("hunger", _L("\233\163\189\232\133\185", 1614), 5, 0, nil, function(f) return -f:getHungChange() * 100 end, function(f, v)
    fixWeight(f); f:setHungChange(-v / 100); f:setBaseHunger(-v / 100)
end, _L("\229\133\168\233\131\168\229\144\131\229\174\140\232\131\189\230\184\155\229\164\154\229\176\145\233\163\162\233\164\147\239\188\140100 = \229\190\158\233\164\147\230\173\187\229\136\176\229\144\131\233\163\189", 1615))
fd("thirst", _L("\232\167\163\230\184\180", 1616), 5, 0, nil, function(f) return -f:getThirstChangeUnmodified() * 100 end, function(f, v)
    fixWeight(f); f:setThirstChange(-v / 100)
end, _L("\229\133\168\233\131\168\229\144\131\229\174\140\232\131\189\230\184\155\229\164\154\229\176\145\229\143\163\230\184\180", 1617))
fd("cal", _L("\231\134\177\233\135\143", 1618), 100, 0, nil, function(f) return f:getCalories() end, function(f, v) f:setCalories(v) end, _L("\229\144\131\229\164\154\228\186\134\230\156\131\233\149\183\232\131\150", 1619))
fd("uses", _L("\229\137\169\233\164\152 %", 1620), 10, 0, 100, function(it) return round(it:getCurrentUsesFloat() * 100) end, function(it, v) it:setCurrentUsesFloat(v / 100) end, _L("\233\155\187\230\177\160\227\128\129\232\134\160\229\184\182\227\128\129\230\137\147\231\129\171\230\169\159\233\128\153\233\161\158\233\130\132\229\137\169\229\164\154\229\176\145", 1621))

-- \233\128\153\228\187\182\230\157\177\232\165\191\232\131\189\230\148\185\229\147\170\229\185\190\233\160\133
function E.of(it)
    local l = {}
    local function add(...) for _, id in ipairs({ ... }) do table.insert(l, E.def[id]) end end
    local food = instanceof(it, "Food")
    if not food then add("condMax", "cond") end
    if it:hasHeadCondition() then add("head") end
    if it:hasSharpness() then add("sharp") end
    if instanceof(it, "HandWeapon") then                       -- \230\173\166\229\153\168\231\154\132\233\135\141\233\135\143\233\129\138\230\136\178\229\175\171\230\173\187\228\186\134\239\188\140\230\148\185\228\184\141\228\186\134
        add("dmgMin", "dmgMax", "range", "hits", "crit", "critMul")
        if it:isRanged() then add("ammo", "hit") else add("speed", "tree", "door") end
        return l
    end
    if instanceof(it, "DrainableComboItem") then
        add("uses")
        if not it:getReplaceOnDeplete() and it:getWeightEmpty() == 0 then add("weight") end
    else add("weight") end
    if it:getMaxAmmo() > 0 then add("ammo") end
    if instanceof(it, "InventoryContainer") then add("cap", "reduce") end
    if instanceof(it, "Clothing") then add("bite", "scratch", "bullet", "warm", "wind", "rain") end
    if food then add("hunger", "thirst", "cal") end
    return l
end

-- \230\148\185\228\184\128\233\160\133\239\188\140\232\191\148\229\155\158\233\129\138\230\136\178\231\156\159\230\173\163\230\148\182\228\184\139\231\154\132\230\149\184
function E.set(it, id, v)
    local f = E.def[id]
    local mx = type(f.mx) == "function" and f.mx(it) or f.mx
    v = max(f.mn, mx and min(mx, v) or v)
    f.set(it, v)
    if id ~= "cond" and id ~= "head" and id ~= "sharp" and id ~= "uses" then it:getModData().ET_edited = true end       -- \229\136\151\232\161\168\232\163\161\230\168\153\230\136\144\230\169\153\232\137\178
    if f.keep then
        local md = it:getModData()
        md.ET_edit = md.ET_edit or {}
        md.ET_edit[id] = v
    end
    if it:hasModData() and it:getModData().ET_edit then E.track(it) end
    return f.keep and v or f.get(it)
end

-- \231\143\190\229\156\168\230\152\175\229\164\154\229\176\145\239\188\136\232\135\170\229\183\177\232\168\152\232\145\151\231\154\132\229\132\170\229\133\136\239\188\154\230\156\137\229\185\190\233\160\133\233\129\138\230\136\178\231\181\166\229\135\186\231\154\132\230\149\184\229\143\150\233\129\142\230\149\180\239\188\137
function E.get(it, id)
    local t = E.def[id].keep and it:hasModData() and it:getModData().ET_edit
    return t and t[id] or E.def[id].get(it)
end

-- \232\128\144\228\185\133\233\129\138\230\136\178\229\143\170\230\140\137\229\142\159\229\187\160\231\154\132\230\156\128\229\164\167\229\128\188\229\173\152\239\188\140\232\182\133\229\135\186\231\154\132\233\131\168\229\136\134\232\135\170\229\183\177\232\168\152\232\145\151
function E.track(it)
    local t = it:getModData().ET_edit
    if t.condMax and it:getConditionMax() == t.condMax then t.condNow = it:getCondition() end
end
-- \232\174\128\230\170\148\229\190\140\227\128\129\230\139\191\229\136\176\230\137\139\228\184\138\230\153\130\239\188\154\230\138\138\232\168\152\232\145\151\231\154\132\230\149\184\229\128\188\229\165\151\229\155\158\229\142\187
function E.restore(it)
    local t = it:hasModData() and it:getModData().ET_edit
    if not t then return end
    local mx = it:getConditionMax()
    if t.condMax and t.condMax ~= mx then
        local c = it:getCondition()
        it:setConditionMax(t.condMax)
        if c >= mx and t.condNow and t.condNow > c then it:setCondition(t.condNow) end
    end
    for id, v in pairs(t) do
        local f = E.def[id]
        if f and id ~= "condMax" and math.abs(f.get(it) - v) > 0.01 then f.set(it, v) end
    end
    E.track(it)
end
-- \232\186\171\228\184\138\229\133\168\233\131\168\230\157\177\232\165\191\239\188\136\232\174\128\230\170\148\230\153\130\227\128\129\230\157\177\232\165\191\232\174\138\229\164\154\232\174\138\229\176\145\230\153\130\239\188\137
function E.restoreAll(chr) U.forEachItem(chr:getInventory(), E.restore) end

local nextEdit, invSize, invNext = 0, -1, 0
local function editTick(p, t)
    if t < nextEdit then return end
    nextEdit = t + 1000
    local function look(chr)
        local a, b = chr:getPrimaryHandItem(), chr:getSecondaryHandItem()
        if a then E.restore(a) end
        if b and b ~= a then E.restore(b) end
        local worn = chr:getWornItems()
        for i = 0, worn:size() - 1 do E.restore(worn:getItemByIndex(i)) end
    end
    look(p)
    if ET.npc then for body in pairs(ET.npc.byBody) do if not body:isDead() then look(body) end end end
    if t >= invNext then
        local n = p:getInventory():getItems():size()
        if n ~= invSize then invSize, invNext = n, t + 3000; E.restoreAll(p) end
    end
end

-- \231\133\167\229\142\159\230\168\163\232\164\135\232\163\189\228\184\128\228\187\182\239\188\154\229\144\141\229\173\151\227\128\129\230\148\185\233\129\142\231\154\132\230\149\184\229\128\188\227\128\129\232\128\144\228\185\133\227\128\129\233\133\141\228\187\182\227\128\129\229\173\144\229\189\136\227\128\129\229\137\169\229\164\154\229\176\145\227\128\129\233\161\143\232\137\178\227\128\129\233\145\176\229\140\153\229\176\141\230\135\137\231\154\132\232\187\138\239\188\140\229\140\133\232\163\161\231\154\132\230\157\177\232\165\191\228\185\159\228\184\128\232\181\183
function E.clone(it, depth)
    local new = instanceItem(it:getFullType())
    if not new then return nil end
    local gun = instanceof(it, "HandWeapon")
    if gun then for _, wp in pairs(ET.attachedParts(it)) do new:attachWeaponPart(instanceItem(wp:getFullType()), true) end end
    if new:getClothingItem() and it:getClothingItem() then
        local a, b = it:getVisual(), new:getVisual()
        b:setTint(a:getTint(it:getClothingItem())); b:setBaseTexture(a:getBaseTexture()); b:setTextureChoice(a:getTextureChoice())
        b:setDecal(a:getDecal(it:getClothingItem()))
        b:copyDirt(a); b:copyBlood(a); b:copyHoles(a); b:copyPatches(a)
        if new:IsClothing() then it:copyPatchesTo(new); new:setWetness(it:getWetness()) end
        new:setColor(it:getColor())
        new:synchWithVisual()
    end
    if it:hasModData() then
        new:copyModData(it:getModData())
        local md = new:getModData()
        md.ET_kit, md.ET_weapon = nil, nil
    end
    E.restore(new)
    for _, f in ipairs(E.of(it)) do
        local v = E.get(it, f.id)
        if math.abs(E.get(new, f.id) - v) > 0.001 then f.set(new, v) end
    end
    new:setHaveBeenRepaired(it:getHaveBeenRepaired())
    if it:getDisplayName() ~= new:getDisplayName() then new:setName(it:getDisplayName()) end
    new:setCustomName(it:isCustomName())
    if it:getMaxAmmo() > 0 then new:setCurrentAmmoCount(it:getCurrentAmmoCount()) end
    if gun and it:isRanged() then
        new:setContainsClip(it:isContainsClip()); new:setRoundChambered(it:isRoundChambered())
        if it:getFireMode() then new:setFireMode(it:getFireMode()) end
    end
    if it:getKeyId() ~= -1 then new:setKeyId(it:getKeyId()) end
    if it:getRecordedMediaIndex() >= 0 then new:setRecordedMediaIndexInteger(it:getRecordedMediaIndex()) end
    if instanceof(it, "Literature") then
        -- \229\156\150\231\180\153\230\149\153\228\187\128\233\186\188\230\152\175\230\175\143\229\188\181\232\135\170\229\183\177\232\168\152\231\154\132\239\188\155\230\156\172\229\173\144\232\163\161\229\175\171\231\154\132\229\173\151\228\185\159\228\184\128\232\181\183\230\138\132
        local own, list = it:getLearnedRecipes(), ArrayList.new()
        if own and not it:getScriptItem():getLearnedRecipes() then
            for i = 0, own:size() - 1 do list:add(own:get(i)) end
            new:setLearnedRecipes(list)
        end
        if it:canBeWrite() then
            for i = 1, it:getCustomPages():size() do new:addPage(i, it:seePage(i)) end
            new:setLockedBy(it:getLockedBy())
        end
    end
    if instanceof(it, "Food") then
        new:setAge(it:getAge())
        if it:isCooked() then new:setCooked(true) end
        if it:isBurnt() then new:setBurnt(true) end
        if it:isRotten() then new:setRotten(true) end
    end
    local fa, fb = it:getFluidContainer(), new:getFluidContainer()
    if fa and fb then fb:Empty(); fb:copyFluidsFrom(fa) end
    local da = instanceof(it, "Radio") and it:getDeviceData()
    local db = da and new:getDeviceData()
    if db then                                              -- \229\176\141\232\172\155\230\169\159\227\128\129\230\148\182\233\159\179\230\169\159\239\188\154\233\155\187\230\177\160\227\128\129\233\160\187\233\129\147\227\128\129\233\159\179\233\135\143\227\128\129\232\128\179\230\169\159
        db:cloneDevicePresets(da:getDevicePresets())
        db:setHasBattery(da:getHasBattery()); db:setPower(da:getPower())
        db:setChannelRaw(da:getChannel()); db:setDeviceVolumeRaw(da:getDeviceVolume()); db:setHeadphoneType(da:getHeadphoneType())
    end
    if instanceof(it, "InventoryContainer") and (depth or 0) < 4 then
        local from, into = it:getInventory():getItems(), new:getInventory()
        into:removeAllItems()
        for i = 0, min(from:size(), 400) - 1 do
            local x = from:get(i)
            if ET.canMake(x:getFullType()) then
                local c = E.clone(x, (depth or 0) + 1)
                if c then into:AddItem(c) end
            end
        end
    end
    return new
end

function ET.duplicateHeld(p, it)
    it = it or p:getPrimaryHandItem() or p:getSecondaryHandItem()
    if not it then warn(p, _L("\230\137\139\228\184\138\230\178\146\230\156\137\230\157\177\232\165\191", 214)); return end
    if not ET.canMake(it:getFullType()) then warn(p, _L("\233\128\153\229\128\139\228\184\141\232\131\189\232\164\135\232\163\189", 1622)); return end
    local new = E.clone(it)
    if not new then warn(p, _L("\232\164\135\232\163\189\229\164\177\230\149\151", 1623)); return end
    local sq = p:getCurrentSquare()
    local ground = ET.toGround(p) and sq
    if ground then sq:AddWorldInventoryItem(new, 0.5, 0.5, 0) else p:getInventory():AddItem(new) end
    say(p, _L("\232\164\135\232\163\189\228\186\134\228\184\128\228\187\182\239\188\154", 1624) .. new:getDisplayName() .. (ground and _L("\239\188\136\229\156\176\228\184\138\239\188\137", 65) or _L("\239\188\136\232\131\140\229\140\133\239\188\137", 66)))
    return new
end

-- \230\148\185\229\144\141\239\188\154\232\168\152\228\189\143\229\142\159\228\190\134\231\154\132\229\144\141\229\173\151\239\188\136\230\155\184\229\144\141\228\185\139\233\161\158\230\152\175\233\129\138\230\136\178\233\154\168\230\169\159\232\181\183\231\154\132\239\188\140\228\184\141\232\131\189\230\139\191\228\184\128\228\187\182\230\150\176\231\154\132\228\190\134\229\176\141\239\188\137
function E.rename(it, name)
    local md = it:getModData()
    if md.ET_name == nil then md.ET_name = it:getDisplayName() end
    it:setName(name)
    it:setCustomName(true)
end

-- \232\174\138\229\155\158\229\142\159\229\187\160\231\154\132\230\149\184\229\128\188\239\188\136\229\144\141\229\173\151\228\185\159\233\130\132\229\142\159\239\188\137
function E.reset(it)
    local new = instanceItem(it:getFullType())
    if not new then return end
    if instanceof(it, "HandWeapon") then for _, wp in pairs(ET.attachedParts(it)) do new:attachWeaponPart(instanceItem(wp:getFullType()), true) end end
    if new:hasSharpness() then new:setSharpness(1) end
    if it:hasModData() then it:getModData().ET_edit, it:getModData().ET_edited = nil, nil end
    for _, f in ipairs(E.of(it)) do
        if f.id ~= "cond" and f.id ~= "head" and f.id ~= "sharp" and f.id ~= "uses" then f.set(it, f.get(new)) end
    end
    if not new:isCustomWeight() then it:setCustomWeight(false) end                    -- \233\135\141\233\135\143\233\135\141\230\150\176\231\148\177\233\129\138\230\136\178\232\135\170\229\183\177\231\174\151
    local first = it:hasModData() and it:getModData().ET_name
    if first then
        it:setName(first)
        it:setCustomName(new:isCustomName())
        it:getModData().ET_name = nil
    elseif it:isCustomName() and not new:isCustomName() then
        it:setName(new:getDisplayName())
        it:setCustomName(false)
    end
end

-- \232\186\171\228\184\138\231\154\132\230\157\177\232\165\191\239\188\140\230\137\139\228\184\138\231\154\132\229\146\140\231\169\191\232\145\151\231\154\132\230\142\146\230\156\128\229\137\141\233\157\162
function E.carried(p)
    local rows, seen = {}, {}
    local function add(it, where)
        if it and not seen[it] then
            seen[it] = true
            table.insert(rows, { it = it, name = it:getDisplayName(), where = where, search = ET.skey(it:getDisplayName() .. " " .. it:getFullType()) })
        end
    end
    add(p:getPrimaryHandItem(), _L("\230\137\139\228\184\138", 1625)); add(p:getSecondaryHandItem(), _L("\230\137\139\228\184\138", 1625))
    local worn = p:getWornItems()
    for i = 0, worn:size() - 1 do
        local it = worn:getItemByIndex(i)
        if not (it:getClothingItem() and it:isHidden()) then add(it, _L("\231\169\191\232\145\151", 1626)) end
    end
    U.forEachItem(p:getInventory(), function(it) if not it:isHidden() then add(it, "") end end)
    return rows
end

-- =====================================================================
local function onTick()
    local p = getSpecificPlayer(0)
    if not p then return end
    local t = now()
    findStep()
    editTick(p, t)
    if M.rerollAt and t >= M.rerollAt then M.rerollAt = nil; M.rerollZombies() end
    landTick(p, t)
    if F.marks and (t > F.marks.till or (p:getX() - F.marks.x) ^ 2 + (p:getY() - F.marks.y) ^ 2 < 2.6 and floor(p:getZ()) == F.marks.z) then F.clearMarks() end
end
Events.OnTick.Add(ET._guarded(_L("\230\155\180\229\164\154\229\138\159\232\131\189", 1627), onTick, "trainer"))
Events.OnGameStart.Add(ET._guarded(_L("\229\156\176\229\156\150\232\143\156\229\150\174", 1628), patchMaps, "trainer"))
Events.OnGameStart.Add(ET._guarded(_L("\230\148\185\233\129\142\231\154\132\231\137\169\229\147\129", 1629), function() invSize = -1; nextEdit = 0 end, "trainer"))
Events.OnEquipPrimary.Add(ET._guarded(_L("\230\148\185\233\129\142\231\154\132\231\137\169\229\147\129", 1629), function(_, it) if it then E.restore(it) end end, "trainer"))
Events.OnEquipSecondary.Add(ET._guarded(_L("\230\148\185\233\129\142\231\154\132\231\137\169\229\147\129", 1629), function(_, it) if it then E.restore(it) end end, "trainer"))
-- \229\133\168\233\131\168\231\137\169\229\147\129\231\154\132\230\184\133\229\150\174\231\172\172\228\184\128\230\172\161\232\166\129\230\149\180\231\144\134\229\141\138\231\167\146\239\188\140\232\182\129\232\188\137\229\133\165\231\149\171\233\157\162\233\130\132\230\178\146\230\182\136\229\164\177\229\133\136\229\129\154\229\165\189\239\188\140\230\137\147\233\150\139\227\128\140\229\133\168\233\131\168\231\137\169\229\147\129\227\128\141\227\128\140\230\137\190\230\157\177\232\165\191\227\128\141\229\176\177\228\184\141\230\156\131\233\160\147\228\184\128\228\184\139
Events.OnGameStart.Add(ET._guarded(_L("\231\137\169\229\147\129\230\184\133\229\150\174", 1630), function() ET.getItemCache() end, "trainer"))
Events.OnGameStart.Add(ET._guarded(_L("\229\139\149\231\137\169\230\184\133\229\150\174", 1631), function() ET.getAnimals() end, "trainer"))        -- \231\172\172\228\184\128\230\172\161\232\166\129\228\184\128\231\167\146\229\164\154\239\188\140\232\182\129\232\174\128\229\143\150\231\149\171\233\157\162\229\129\154\230\142\137
