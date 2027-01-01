-- =====================================================================
--  \228\191\174\230\148\185\229\153\168 \194\183 \230\156\141\229\139\153\229\153\168\233\128\153\228\184\128\233\160\173\239\188\154\229\143\170\232\129\189\230\156\141\228\184\187\231\154\132\239\188\140\230\138\138\228\187\150\229\156\168\228\191\174\230\148\185\229\153\168\232\163\161\233\187\158\231\154\132\230\157\177\232\165\191\231\156\159\231\154\132\229\129\154\229\135\186\228\190\134
-- =====================================================================
if not isServer() then return end
local MOD = "EndTrainer"
local print0 = print
local function print(s) print0(EndLang.plain(s)) end                  -- \230\156\141\229\139\153\229\153\168\228\184\138\231\154\132\230\150\135\229\173\151\229\184\182\232\145\151\231\183\168\232\153\159\239\188\136\230\175\143\229\128\139\231\142\169\229\174\182\231\156\139\229\136\176\232\135\170\229\183\177\231\154\132\232\170\158\232\168\128\239\188\137\239\188\140\229\175\171\233\128\178\230\151\165\232\170\140\230\153\130\230\143\155\230\136\144\230\153\174\233\128\154\230\150\135\229\173\151
local floor, min, max = math.floor, math.min, math.max
local function boss(p) return tostring(p:getAccessLevel()):lower() == "admin" end
local function say(p, s) sendServerCommand(p, MOD, "said", { s = s }) end
local function warn(p, s) sendServerCommand(p, MOD, "said", { s = s, bad = true }) end
local function sqAt(x, y, z) return getCell():getGridSquare(floor(x), floor(y), floor(z)) end
local H = {}

-- \231\133\167\230\184\133\229\150\174\233\128\160\228\184\128\228\187\182\231\137\169\229\147\129
local FIELDS = {
    condMax = function(it, v) it:setConditionMax(floor(v)) end, weight = function(it, v) it:setCustomWeight(true); it:setActualWeight(v); it:setWeight(v) end,
    dmgMin = function(w, v) w:setMinDamage(v) end, dmgMax = function(w, v) w:setMaxDamage(v) end, range = function(w, v) w:setMaxRange(v) end, hits = function(w, v) w:setMaxHitCount(floor(v)) end,
    crit = function(w, v) w:setCriticalChance(v) end, critMul = function(w, v) w:setCriticalDamageMultiplier(v) end, speed = function(w, v) w:setBaseSpeed(v) end, tree = function(w, v) w:setTreeDamage(floor(v)) end,
    door = function(w, v) w:setDoorDamage(floor(v)) end, ammo = function(it, v) it:setMaxAmmo(floor(v)) end, hit = function(w, v) w:setHitChance(floor(v)) end,
}
local function dress(it, a)
    if type(a.md) == "table" then local md = it:getModData(); for k, v in pairs(a.md) do md[k] = v end; if type(a.md.ET_edit) == "table" then for k, v in pairs(a.md.ET_edit) do if FIELDS[k] then pcall(FIELDS[k], it, v) end end end end
    if a.n then it:setName(a.n); it:setCustomName(true) end
    if a.cm and a.cm ~= it:getConditionMax() then it:setConditionMax(a.cm) end
    if a.c and it:getConditionMax() > 0 then it:setCondition(a.c) end
    if a.u and instanceof(it, "DrainableComboItem") then it:setCurrentUsesFloat(a.u) end
    if a.sh and it:hasSharpness() then it:setSharpness(a.sh) end
    if a.rm then it:setRecordedMediaIndexInteger(a.rm) end
    if instanceof(it, "HandWeapon") then
        local want, l = {}, it:getAllWeaponParts()
        for _, t in pairs(a.pt or {}) do want[t] = true end
        for i = l and l:size() - 1 or -1, 0, -1 do local q = l:get(i); if want[q:getFullType()] then want[q:getFullType()] = nil else it:detachWeaponPart(q) end end
        for t in pairs(want) do local q = instanceItem(t); if q then it:attachWeaponPart(q) end end
        if it:isRanged() then
            it:setContainsClip(a.cl == true)
            if a.am then it:setCurrentAmmoCount(a.am) end
            if it:haveChamber() then it:setRoundChambered(a.ch == true) end
        end
    elseif a.am and it:getMaxAmmo() > 0 then it:setCurrentAmmoCount(a.am) end
    if instanceof(it, "Clothing") and a.dirt then it:setDirtiness(a.dirt); it:setBloodLevel(a.blood or 0); it:setWetness(a.wet or 0) end
    if instanceof(it, "Food") and a.age then it:setAge(a.age); if not a.fr then it:setFrozen(false) end end
    if a.fl and it:getFluidContainer() then local f = Fluid.Get(a.fl[1]); if f then it:getFluidContainer():Empty(); it:getFluidContainer():addFluid(f, a.fl[2]) end end
end
local function make(a)
    local it = instanceItem(a.t)
    if not it then return nil end
    local ok, e = pcall(dress, it, a)
    if not ok then print(_L("[EndTrainer] \230\156\141\229\139\153\229\153\168 \233\128\160\231\137\169: ", 2631) .. tostring(e)) end
    if type(a.ct) == "table" and instanceof(it, "InventoryContainer") then for _, q in pairs(a.ct) do local x = make(q); if x then it:getInventory():AddItem(x) end end end
    return it
end
function H.give(p, a) local inv = p:getInventory(); for _, q in pairs(a.l or {}) do local it = make(q); if it then inv:AddItem(it); sendAddItemToContainer(inv, it) end end end
function H.ground(p, a) for _, q in pairs(a.l or {}) do local it, sq = make(q[1]), sqAt(q[2], q[3], q[4]); if it and sq then sq:AddWorldInventoryItem(it, ZombRand(15, 86) / 100, ZombRand(15, 86) / 100, 0) end end end
function H.upd(p, a)
    local it = p:getInventory():getItemWithIDRecursiv(a.id)
    if not it then return end
    local md, drop = it:getModData(), {}
    for k in pairs(md) do if type(a.it.md) ~= "table" or a.it.md[k] == nil then drop[#drop + 1] = k end end
    for _, k in ipairs(drop) do md[k] = nil end
    if not a.it.n and it:isCustomName() then it:setName(it:getScriptItem():getDisplayName()); it:setCustomName(false) end
    dress(it, a.it)
    it:syncItemFields()
end
-- \230\171\131\229\173\144\232\163\161\231\154\132\230\157\177\232\165\191\229\133\168\233\131\168\229\128\146\229\156\168\229\156\176\228\184\138\227\128\130\228\184\141\231\148\168\233\129\138\230\136\178\232\135\170\229\184\182\231\154\132 dumpContentsInSquare\239\188\154\229\174\131\228\184\128\233\130\138\229\136\170\228\184\128\233\130\138\229\190\128\229\190\140\230\149\184\239\188\140\230\175\143\229\133\169\228\187\182\230\188\143\228\184\128\228\187\182\239\188\140
-- \230\188\143\230\142\137\231\154\132\232\183\159\232\145\151\230\171\131\229\173\144\228\184\128\232\181\183\230\178\146\228\186\134\239\188\140\232\129\175\230\169\159\230\153\130\230\156\141\229\139\153\229\153\168\233\130\132\230\156\131\229\155\160\231\130\186\229\174\131\229\128\145\228\184\128\231\155\180\229\160\177\233\140\175
local function spill(o)
    local sq = o:getSquare()
    if not sq then return end
    for c = 0, o:getContainerCount() - 1 do
        local box = o:getContainerByIndex(c)
        local l = box and box:getItems()
        if l and l:size() > 0 then
            box:removeItemsFromProcessItems()
            for i = l:size() - 1, 0, -1 do local it = l:get(i); box:DoRemoveItem(it); sq:AddWorldInventoryItem(it, ZombRand(15, 86) / 100, ZombRand(15, 86) / 100, 0) end
        end
    end
    if o:getContainer() then o:dumpContentsInSquare() end                -- \229\183\165\228\189\156\232\135\186\227\128\129\231\131\164\231\170\175\232\163\161\230\173\163\229\156\168\229\138\160\229\183\165\231\154\132
end
function H.upds(p, a) for _, q in pairs(a.l or {}) do H.upd(p, q) end end
function H.dels(p, a)
    for _, q in pairs(a.l or {}) do
        local sq = sqAt(q[1], q[2], q[3])
        local l = sq and sq:getObjects()
        for i = l and l:size() - 1 or -1, 0, -1 do local o = l:get(i); local s = o:getSprite(); if s and s:getName() == q[4] then spill(o); sq:transmitRemoveItemFromSquare(o); break end end
    end
end
H["break"] = function(p, a)
    local sq = sqAt(a.x, a.y, a.z)
    local l = sq and sq:getObjects()
    for i = l and l:size() - 1 or -1, 0, -1 do
        local o = l:get(i)
        local s = o:getSprite()
        if s and s:getName() == a.n then
            spill(o)
            local had = p:isBuildCheat()
            p:setBuildCheat(true)
            local ok, r = pcall(function() return ISDestroyStuffAction:new(p, o, nil):complete() end)
            p:setBuildCheat(had)
            if (not ok or r == false) and o:getSquare() then sq:transmitRemoveItemFromSquare(o) end
            return
        end
    end
end
function H.delw(p, a) local sq = sqAt(a.x, a.y, a.z); local l = sq and sq:getWorldObjects(); for i = l and l:size() - 1 or -1, 0, -1 do local o = l:get(i); if o:getItem() and o:getItem():getID() == a.id then sq:transmitRemoveItemFromSquare(o); o:removeFromWorld(); o:removeFromSquare(); return end end end
function H.body(p, a) local sq = sqAt(a.x, a.y, a.z); local l = sq and sq:getDeadBodys(); for i = l and l:size() - 1 or -1, 0, -1 do sq:removeCorpse(l:get(i), false) end end
-- \230\148\190\230\150\185\229\161\138\239\188\136\229\187\186\231\175\137\230\168\161\229\188\143\231\154\132\229\136\183\229\173\144\229\146\140\232\164\135\232\163\189\239\188\137
function H.place(p, a)
    local cell = getCell()
    local sq = cell:getGridSquare(a.x, a.y, a.z) or cell:createNewGridSquare(a.x, a.y, a.z, true)
    if not sq then return end
    local l = sq:getObjects()
    for i = 0, l:size() - 1 do local s = l:get(i):getSprite(); if s and s:getName() == a.n then return end end
    local spr = getSprite(a.n)
    local pr = spr and spr:getProperties()
    if not pr then return end
    local F = IsoFlagType
    local wall = pr:has(F.WallN) or pr:has(F.WallW) or pr:has(F.WallNW) or pr:has(F.DoorWallN) or pr:has(F.DoorWallW) or pr:has(F.WindowN) or pr:has(F.WindowW)
    local o
    if wall then o = IsoThumpable.new(cell, sq, a.n, pr:has(F.WallN) or pr:has(F.DoorWallN) or pr:has(F.WindowN)); o:setCanBarricade(false) else o = IsoObject.getNew(sq, a.n, nil, false) end
    if a.ov then o:setOverlaySprite(a.ov) end
    if type(a.at) == "table" then local q = ArrayList.new(); for _, n in pairs(a.at) do local s = getSprite(n); if s then q:add(s:newInstance()) end end; o:setAttachedAnimSprite(q) end
    if pr:has(F.solidfloor) then local old = sq:getFloor(); if old then sq:transmitRemoveItemFromSquare(old) end; sq:AddTileObject(o, 0) elseif wall then sq:AddSpecialObject(o) else sq:AddTileObject(o) end
    o:transmitCompleteItemToClients()
    sq:RecalcAllWithNeighbours(true)
end

-- \232\186\171\233\171\148\227\128\129\230\138\128\232\131\189
local BITS = 2 ^ 52 - 1
function H.heal(p)
    local bd = p:getBodyDamage()
    bd:RestoreToFullHealth(); p:setHealth(1)
    local l = bd:getBodyParts()
    for i = 0, l:size() - 1 do pcall(syncBodyPart, l:get(i), BITS) end
end
function H.stat(p, a) local s = CharacterStat[a.k or ""]; if s then if a.v then p:getStats():set(s, a.v) else p:getStats():reset(s) end end end
function H.xp(p, a)
    local k = Perks[a.k or ""]
    local n = tonumber(a.n) or 0
    if not k or n == 0 then return end
    if n > 0 then addXpNoMultiplier(p, k, n) else p:getXp():AddXP(k, n, false, false, false, false); SyncXp(p) end
    sendSyncPlayerFields(p, 0x00000007)                                -- \229\141\135\231\180\154\230\153\130\232\135\170\229\139\149\229\173\184\230\156\131\231\154\132\233\133\141\230\150\185
end
-- \231\182\147\233\169\151\229\128\141\231\142\135\239\188\154\229\138\160\231\182\147\233\169\151\231\154\132\230\152\175\230\156\141\229\139\153\229\153\168\239\188\140\230\137\128\228\187\165\229\128\141\231\142\135\228\185\159\229\156\168\233\128\153\232\163\161\228\185\152
local xpMul, xpBusy = {}, false
function H.xpmul(p, a) local m = tonumber(a.m) or 1; xpMul[p:getUsername()] = m > 1 and min(m, 1000) or nil end
local function onXP(who, perk, n)
    if xpBusy or not who or not n or n <= 0 or not instanceof(who, "IsoPlayer") then return end
    local m = xpMul[who:getUsername() or ""]
    if not m then return end
    xpBusy = true
    pcall(addXpNoMultiplier, who, perk, n * (m - 1))
    xpBusy = false
end
Events.AddXP.Add(onXP)
function H.xpm(p, a) local k = Perks[a.k or ""]; if k then addXpMultiplier(p, k, a.m, a.a, a.b) end end
-- \231\156\139\233\129\142\231\154\132\230\155\184\227\128\129\230\156\131\231\154\132\233\133\141\230\150\185\239\188\154\231\133\167\232\145\151\230\156\141\228\184\187\233\155\187\232\133\166\228\184\138\231\154\132\233\130\163\228\187\189\230\149\180\229\128\139\230\143\155\230\142\137
function H.read(p, a)
    local r = p:getKnownRecipes()
    if a.only == "r" then p:forgetRecipes()
    else
        r:clear(); for _, v in pairs(a.r or {}) do r:add(v) end
        local b = p:getAlreadyReadBook(); b:clear(); for _, v in pairs(a.b or {}) do b:add(v) end
        local m = p:getReadPrintMedia(); m:clear(); for _, v in pairs(a.p or {}) do m:add(v) end
        local l = p:getReadLiterature(); l:clear(); for _, v in pairs(a.l or {}) do --[[ \228\184\141\232\131\189\231\155\180\230\142\165 put\239\188\154\230\149\184\229\173\151\233\161\158\229\158\139\228\184\141\229\176\141\239\188\140\230\156\141\229\139\153\229\153\168\229\173\152\230\170\148\230\153\130\230\156\131\229\135\186\233\140\175\239\188\140\232\167\146\232\137\178\229\176\177\229\173\152\228\184\141\233\128\178\229\142\187 ]] p:addReadLiterature(tostring(v[1]), floor(tonumber(v[2]) or 0)) end
    end
    sendSyncPlayerFields(p, 0x00000007)
end
local PART_OK, BODY_OK = {}, {}
for _, k in ipairs({ "RestoreToFullHealth", "SetHealth", "setBandaged", "setFractureTime", "setSplint", "setHaveBullet", "setHaveGlass", "setInfectedWound", "setWoundInfectionLevel", "SetInfected", "SetFakeInfected", "setStitched", "setBleedingTime", "setBurnTime" }) do PART_OK[k] = true end
for _, k in ipairs({ "setInfected", "setInfectionTime", "setInfectionMortalityDuration", "setIsFakeInfected" }) do BODY_OK[k] = true end
function H.bodyx(p, a)
    local bd = p:getBodyDamage()
    local l, seen = bd:getBodyParts(), {}
    for _, q in ipairs(a.l or {}) do
        local i, m, n, v = q[1], q[2], q[3] or 0, q[4] or {}
        local o = i == -1 and BODY_OK[m] and bd or i >= 0 and i < l:size() and PART_OK[m] and l:get(i) or nil
        if o then
            if n == 0 then o[m](o) elseif n == 1 then o[m](o, v[1]) elseif n == 2 then o[m](o, v[1], v[2]) elseif n == 3 then o[m](o, v[1], v[2], v[3]) else o[m](o, v[1], v[2], v[3], v[4]) end
            if i >= 0 then seen[i] = true end
        end
    end
    for i in pairs(seen) do syncBodyPart(l:get(i), BITS) end
    if bd:isInfected() == false then for i = 0, l:size() - 1 do if not seen[i] then syncBodyPart(l:get(i), BITS) end end end
end
function H.look(p, a)
    local v = p:getHumanVisual()
    v:setHairModel(a.h or ""); v:setBeardModel(a.b or "")
    if a.c then local c = ImmutableColor.new(a.c[1], a.c[2], a.c[3], 1); v:setHairColor(c); v:setBeardColor(c); v:setNaturalHairColor(c); v:setNaturalBeardColor(c) end
    if a.s then v:setSkinTextureIndex(a.s) end
    local function dots(t, on) if on and not v:hasBodyVisualFromItemType(t) then v:addBodyVisualFromItemType(t) elseif not on and v:hasBodyVisualFromItemType(t) then v:removeBodyVisualFromItemType(t) end end
    dots(p:isFemale() and "Base.F_Hair_Stubble" or "Base.M_Hair_Stubble", a.sh == true)
    if not p:isFemale() then dots("Base.M_Beard_Stubble", a.sb == true) end
    sendHumanVisual(p)
end
function H.pages(p, a) p:setAlreadyReadPages(a.id, floor(a.n)); sendSyncPlayerFields(p, 0x00000007) end

-- \228\184\150\231\149\140
function H.time(p, a) getGameTime():setTimeOfDay(max(0, min(23.99, tonumber(a.h) or 12))) end
function H.nostorm() getClimateManager():stopWeatherAndThunder() end
function H.power(p, a)
    local so, v = getSandboxOptions(), a.on and 99999 or 0
    so:getOptionByName("ElecShutModifier"):setValue(v); so:getOptionByName("WaterShutModifier"):setValue(v); so:toLua()
    getWorld():setHydroPowerOn(a.on == true)
end

-- =====================================================================
-- \229\146\140\228\191\174\230\148\185\229\153\168\231\148\168\229\144\140\228\184\128\228\187\189\228\187\163\231\162\188\231\154\132\233\131\168\229\136\134\239\188\136\230\137\147\229\140\133\230\153\130\229\190\158\228\191\174\230\148\185\229\153\168\231\154\132\230\150\135\228\187\182\232\163\161\229\142\159\230\168\163\230\138\132\233\129\142\228\190\134\239\188\137
-- =====================================================================
local ET, M, jobs, ground = {}, {}, {}, false
local ISInventoryPage = { dirtyUI = function() end }
local function enqueue(fn) jobs[#jobs + 1] = fn end
local function try(fn, ...) local ok, e = pcall(fn, ...); if not ok then print(_L("[EndTrainer] \230\156\141\229\139\153\229\153\168: ", 2632) .. tostring(e)) end return ok end
ET.toGround = function() return ground end
local function batch(count, fn, done, per)
    local made, i = 0, 0
    local function step()
        local stop = math.min(count, i + (per or 20))
        while i < stop do
            i = i + 1
            local ok, r = pcall(fn, i)
            if ok and r ~= false then made = made + 1 end
        end
        if i < count then enqueue(step) elseif done then pcall(done, made) end
    end
    enqueue(step)
end
local function toCount(v)
    local n = math.floor(tonumber(v) or 1)
    if n < 1 then n = 1 end
    return n
end
local function tr(key, fallback)
    local s = getText(key)
    if s == key then return fallback or key end
    return s
end
local function trOpt(key)
    local s = getText(key)
    if s == key or s == nil or s == "" then return nil end
    return s
end
function ET.noZombies(player)
    if getSandboxOptions():getOptionByName("Zombies"):getValue() ~= 6 then return false end
    warn(player, _L("\233\128\153\229\128\139\229\173\152\230\170\148\231\154\132\230\178\153\231\155\146\232\168\173\231\189\174\232\163\161\230\178\146\230\156\137\230\174\173\229\177\141\239\188\140\229\133\136\229\136\176\227\128\140\230\178\153\231\155\146\232\168\173\231\189\174\227\128\141\233\160\129\230\138\138\230\174\173\229\177\141\230\149\184\233\135\143\230\148\185\230\136\144\229\136\165\231\154\132", 500))
    return true
end
function ET._isWater(sq)
    local fl = sq:getFloor()
    local pr = fl and fl:getProperties()
    return pr ~= nil and pr:has(IsoFlagType.water)
end
function ET._canStand(sq)
    return sq ~= nil and sq:isFree(false) and sq:TreatAsSolidFloor() and not sq:isVehicleIntersecting() and not ET._isWater(sq)
end
function ET._landSquare(x, y, z)
    for k = z, math.min(z, 0), -1 do
        local sq = getCell():getGridSquare(x, y, k)
        if sq and sq:TreatAsSolidFloor() then return ET._canStand(sq) and sq or nil end
    end
    return nil
end
function ET._openSpot(px, py, pz, spread, minD)
    for _ = 1, 25 do
        local x, y = px + ZombRand(-spread, spread + 1), py + ZombRand(-spread, spread + 1)
        if math.abs(x - px) + math.abs(y - py) >= minD then
            local sq = ET._landSquare(x, y, pz)
            if sq then return x, y, sq:getZ() end
        end
    end
    return px, py, pz
end
function ET._ready(player)
    if player:getCurrentSquare() then return true end
    warn(player, _L("\229\156\176\229\156\150\233\130\132\229\156\168\232\174\128\229\143\150\239\188\140\231\173\137\228\184\128\229\133\169\231\167\146\229\134\141\230\140\137", 501))
    return false
end
function ET.spawnNPC(player, count, opts)
    if not ET._ready(player) or ET.noZombies(player) then return end
    count = toCount(count)
    local px, py, pz = math.floor(player:getX()), math.floor(player:getY()), math.floor(player:getZ())
    local fc = nil
    if opts.gender == 1 then fc = 0 elseif opts.gender == 2 then fc = 100 end
    local spread = 8 + math.floor(math.sqrt(count))     -- \228\186\186\232\182\138\229\164\154\233\139\170\229\190\151\232\182\138\233\150\139
    if count > 50 then say(player, _L("\230\173\163\229\156\168\231\148\159\230\136\144 ", 68) .. count .. _L(" \233\154\187\230\174\173\229\177\141...", 502), 255, 200, 120) end
    batch(count, function()
        local x, y, z = ET._openSpot(px, py, pz, spread, 3)
        local arr = addZombiesInOutfit(x, y, z, 1, opts.outfit, fc, opts.crawler or false, false,
            opts.fakeDead or false, opts.knocked or false, opts.invul or false, false, 1.0, false, 0,
            false, opts.fire or false, opts.passive or false)
        if not arr or arr:size() == 0 then return false end
        for i = 0, arr:size() - 1 do
            local z = arr:get(i)
            if opts.passive then pcall(function() z:setNoTeeth(true) end) end
        end
    end, function(made) say(player, _L("\231\148\159\230\136\144\228\186\134 ", 503) .. made .. _L(" \233\154\187\230\174\173\229\177\141", 504), 255, 200, 120) end)
end
local DIR8 = { _L("\230\157\177", 505), _L("\230\157\177\229\141\151", 506), _L("\229\141\151", 507), _L("\232\165\191\229\141\151", 508), _L("\232\165\191", 509), _L("\232\165\191\229\140\151", 510), _L("\229\140\151", 511), _L("\230\157\177\229\140\151", 512) }
function ET.dirName(dx, dy) return DIR8[math.floor((math.deg(math.atan2(dy, dx)) + 382.5) / 45) % 8 + 1] end
function ET.zombieWave(player, count)
    if ET.noZombies(player) then return end
    count = toCount(count)
    local a = ZombRand(0, 628) / 100
    local px, py, pz = player:getX(), player:getY(), math.floor(player:getZ())
    batch(count, function()
        for _ = 1, 8 do
            local b, r = a + ZombRand(-60, 61) / 100, ZombRand(28, 46)
            local x, y = math.floor(px + math.cos(b) * r), math.floor(py + math.sin(b) * r)
            local sq = ET._landSquare(x, y, math.max(pz, 0))
            if sq then
                local arr = addZombiesInOutfit(x, y, sq:getZ(), 1, nil, nil)
                if arr and arr:size() > 0 then
                    local z = arr:get(0)
                    z:pathToLocationF(px + ZombRand(-3, 4), py + ZombRand(-3, 4), pz)
                    return true
                end
            end
        end
        return false
    end, function(made)
        addSound(player, math.floor(px), math.floor(py), pz, 60, 60)
        warn(player, _L("\229\177\141\230\189\174\229\190\158", 513) .. ET.dirName(math.cos(a), math.sin(a)) .. _L("\233\130\138\228\190\134\228\186\134\239\188\129", 514) .. made .. _L(" \233\154\187", 515))
    end)
end
ET.AnimalClasses = {
    { id = "livestock", name = _L("\229\174\182\231\149\156", 516),     groups = { "cow", "pig", "sheep" } },
    { id = "poultry",   name = _L("\229\174\182\231\166\189", 517),     groups = { "chicken", "turkey" } },
    { id = "wild",      name = _L("\233\135\142\231\148\159\229\139\149\231\137\169", 518), groups = { "deer", "rabbit", "raccoon" } },
    { id = "rodent",    name = _L("\233\188\160\233\161\158", 519),     groups = { "mouse", "rat" } },
}
local ANIMAL_GROUP_CN_FIX = { mouse = _L("\229\174\182\233\188\160", 520), rat = _L("\229\164\167\233\188\160", 521) }
local STAGE_ORDER = { [_L("\229\133\172", 522)] = 1, [_L("\230\175\141", 523)] = 2, [_L("\229\185\188\229\180\189", 524)] = 3 }
function ET.getAnimals()
    if ET.animalCache then return ET.animalCache end
    local list = {}
    local classOf = {}
    for _, c in ipairs(ET.AnimalClasses) do for _, g in ipairs(c.groups) do classOf[g] = c.id end end
    local defs = getAllAnimalsDefinitions()
    for i = 0, defs:size() - 1 do
        local def = defs:get(i)
        pcall(function()
            local gid = def:getGroup()
            local typeId = def:getAnimalType()
            local group = ANIMAL_GROUP_CN_FIX[gid] or tr("IGUI_Animal_Group_" .. gid, gid)
            local tname = tr("IGUI_AnimalType_" .. typeId, typeId)
            -- \229\133\172 / \230\175\141 / \229\185\188\229\180\189\239\188\154\231\156\139\233\129\138\230\136\178 Lua \229\174\154\231\190\169\232\163\161\231\154\132 male / female \230\168\153\232\168\152\239\188\140\229\133\169\229\128\139\233\131\189\230\178\146\230\156\137\229\176\177\230\152\175\229\185\188\229\180\189
            local stage = _L("\229\185\188\229\180\189", 524)
            local ld = AnimalDefinitions and AnimalDefinitions.animals and AnimalDefinitions.animals[typeId]
            if ld and ld.male then stage = _L("\229\133\172", 522) elseif ld and ld.female then stage = _L("\230\175\141", 523) end
            local breeds = def:getBreeds()
            for b = 0, breeds:size() - 1 do
                local breed = breeds:get(b)
                table.insert(list, {
                    def = def, breed = breed, group = group, type = tname, gid = gid, typeId = typeId,
                    cls = classOf[gid] or "other", stage = stage, breedId = breed:getName(),
                    breedName = tr("IGUI_Breed_" .. breed:getName(), breed:getName()),
                })
            end
        end)
    end
    table.sort(list, function(a, b)
        if a.group ~= b.group then return a.group < b.group end
        if a.breedName ~= b.breedName then return a.breedName < b.breedName end
        return (STAGE_ORDER[a.stage] or 9) < (STAGE_ORDER[b.stage] or 9)
    end)
    if #list > 0 then ET.animalCache = list end
    return list
end
function ET.spawnAnimalFamily(player, a, babies)
    if not ET._ready(player) then return end
    local fam = {}
    for _, x in ipairs(ET.getAnimals()) do
        if x.gid == a.gid and x.breedId == a.breedId then fam[x.stage] = x end
    end
    local sq = player:getCurrentSquare()
    local made = 0
    local function one(x)
        if not x then return end
        local ok = pcall(function()
            local ax, ay, az = ET._openSpot(sq:getX(), sq:getY(), sq:getZ(), 3, 1)
            local an = addAnimal(getCell(), ax, ay, az, x.typeId, x.breed, false)
            an:addToWorld()
        end)
        if ok then made = made + 1 end
    end
    one(fam[_L("\229\133\172", 522)]); one(fam[_L("\230\175\141", 523)])
    for _ = 1, babies or 2 do one(fam[_L("\229\185\188\229\180\189", 524)]) end
    say(player, _L("\231\148\159\230\136\144\228\186\134\228\184\128\229\174\182", 525) .. a.breedName .. (EndLang.en and " " or "") .. a.group .. _L("\239\188\136", 220) .. made .. _L(" \233\154\187\239\188\137", 526))
end
function ET.spawnAnimal(player, a, count)
    if not ET._ready(player) then return end
    count = toCount(count)
    local sq = player:getCurrentSquare()
    local spread = 3 + math.floor(math.sqrt(count))
    batch(count, function()
        local x, y, z = ET._openSpot(sq:getX(), sq:getY(), sq:getZ(), spread, 1)
        local an = addAnimal(getCell(), x, y, z, a.def:getAnimalType(), a.breed, false)
        an:addToWorld()
    end, function(n) say(player, _L("\231\148\159\230\136\144\228\186\134 ", 503) .. n .. _L(" \233\154\187", 5874) .. a.type) end)
end
function ET.clearAnimals(player)
    local list, n = getCell():getObjectListForLua(), 0
    for i = list:size(), 1, -1 do
        local a = list:get(i - 1)
        if instanceof(a, "IsoAnimal") then pcall(function() a:remove() end); n = n + 1 end
    end
    say(player, _L("\230\184\133\233\153\164\228\186\134 ", 527) .. n .. _L(" \233\154\187\229\139\149\231\137\169", 528))
end
function ET.survivorHorde(player)
    if not ET._ready(player) or ET.noZombies(player) then return end
    local px, py = player:getX(), player:getY()
    local function free(x, y)
        local sq = getCell():getGridSquare(x, y, 0)
        return ET._canStand(sq) and not sq:getRoom()
    end
    local cx, cy
    for _ = 1, 60 do
        local a, r = ZombRand(0, 628) / 100, ZombRand(16, 27)
        local x, y = math.floor(px + math.cos(a) * r), math.floor(py + math.sin(a) * r)
        if free(x, y) then cx, cy = x, y; break end
    end
    if not cx then warn(player, _L("\233\153\132\232\191\145\230\178\146\230\156\137\231\169\186\229\156\176\239\188\140\230\143\155\229\128\139\229\156\176\230\150\185\229\134\141\232\169\166", 675)); return end
    local lead = { "Survivalist", "Survivalist02", "Survivalist03", "Survivalist04", "Survivalist05" }
    batch(ZombRand(12, 18), function(i)
        for _ = 1, 10 do
            local x, y = cx + ZombRand(-4, 5), cy + ZombRand(-4, 5)
            if free(x, y) then
                local arr = addZombiesInOutfit(x, y, 0, 1, i <= 2 and lead[ZombRand(1, #lead + 1)] or nil, nil)
                return arr ~= nil and arr:size() > 0
            end
        end
        return false
    end, function(made)
        say(player, ET.dirName(cx - px, cy - py) .. _L("\233\130\138\228\190\134\228\186\134 ", 676) .. made .. _L(" \233\154\187\230\174\173\229\177\141\239\188\140\233\160\152\233\160\173\231\154\132\229\133\169\229\128\139\230\152\175\229\185\184\229\173\152\232\128\133\239\188\140\232\186\171\228\184\138\230\156\137\231\137\169\232\179\135", 677))
    end)
end
local function ourBody(player, b)
    if b:isZombie() or b:isAnimal() then return false end
    local uid = b:getModData().ET_uid
    if not uid then return true end
    local f = ET.npc and ET.npc.find(player, uid)
    return f ~= nil and ET.npc.isMine(f)
end
function ET.clearCorpses(player, radius)
    local cell, n, kept = getCell(), 0, 0
    local cx, cy, cz = math.floor(player:getX()), math.floor(player:getY()), math.floor(player:getZ())
    for x = cx - radius, cx + radius do
        for y = cy - radius, cy + radius do
            local sq = cell:getGridSquare(x, y, cz)
            if sq then
                local bodies, objs = {}, sq:getStaticMovingObjects()
                for i = 0, objs:size() - 1 do
                    if instanceof(objs:get(i), "IsoDeadBody") then table.insert(bodies, objs:get(i)) end
                end
                for _, b in ipairs(bodies) do
                    local box = ourBody(player, b) and b:getContainer()
                    if box and box:getItems():size() > 0 then kept = kept + 1
                    else sq:removeCorpse(b, false); n = n + 1 end
                end
            end
        end
    end
    say(player, _L("\230\184\133\233\153\164\228\186\134 ", 527) .. n .. _L(" \229\133\183\229\177\141\233\171\148", 633) .. (kept > 0 and (_L("\239\188\155", 634) .. kept .. _L(" \229\133\183\230\152\175\228\189\160\230\136\150\233\154\138\229\143\139\231\149\153\228\184\139\231\154\132\239\188\140\232\186\171\228\184\138\233\130\132\230\156\137\230\157\177\232\165\191\239\188\140\230\178\146\229\139\149", 635)) or ""))
end
local function forSquares(player, radius, fn)
    local cell = getCell()
    local cx, cy, cz = math.floor(player:getX()), math.floor(player:getY()), math.floor(player:getZ())
    for z = math.max(0, cz - 1), cz + 1 do
        for x = cx - radius, cx + radius do
            for y = cy - radius, cy + radius do
                local sq = cell:getGridSquare(x, y, z)
                if sq then fn(sq) end
            end
        end
    end
end
function ET.unlockNearby(player, radius)
    local n = 0
    forSquares(player, radius, function(sq)
        local objs = sq:getObjects()
        for i = 0, objs:size() - 1 do
            local o = objs:get(i)
            if instanceof(o, "IsoDoor") then
                pcall(function() o:setLocked(false) end)
                pcall(function() o:setLockedByKey(false) end)
                pcall(function() o:setIsLocked(false) end)
                n = n + 1
            elseif instanceof(o, "IsoWindow") then
                pcall(function() o:setIsLocked(false) end)
                pcall(function() o:setPermaLocked(false) end)
                n = n + 1
            elseif instanceof(o, "IsoThumpable") then
                pcall(function() o:setIsLocked(false) end)
                pcall(function() o:setLockedByKey(false) end)
                pcall(function() o:setLockedByPadlock(false) end)
            end
            if isServer() and (instanceof(o, "IsoDoor") or instanceof(o, "IsoWindow") or instanceof(o, "IsoThumpable")) then o:sync() end
        end
    end)
    say(player, _L("\232\167\163\233\142\150\228\186\134\233\153\132\232\191\145 ", 645) .. n .. _L(" \230\137\135\233\150\128\231\170\151", 646))
end
local function eachContainer(player, radius, fn)
    forSquares(player, radius, function(sq)
        local objs = sq:getObjects()
        for i = 0, objs:size() - 1 do
            local o = objs:get(i)
            local n = 0
            pcall(function() n = o:getContainerCount() end)
            for c = 0, n - 1 do
                local cont = o:getContainerByIndex(c)
                if cont then pcall(fn, cont, sq) end
            end
        end
        -- \229\177\141\233\171\148\232\186\171\228\184\138\231\154\132\230\157\177\232\165\191
        local sm = sq:getStaticMovingObjects()
        for i = 0, sm:size() - 1 do
            local b = sm:get(i)
            if instanceof(b, "IsoDeadBody") then
                local cont = b:getContainer()
                if cont then pcall(fn, cont, sq, b) end
            end
        end
    end)
end
local function ensureLoot(player, cont)
    if not cont:isExplored() then
        pcall(function() ItemPicker.fillContainer(cont, player) end)
        cont:setExplored(true)
    end
end
function ET.freshId(cont, it)
    while cont:containsID(it:getID()) and not cont:contains(it) do it:setID(ZombRand(1, 2000000000)) end
end
function ET.rerollLoot(player, radius)
    local n = 0
    eachContainer(player, radius, function(cont, _, body)
        if body and ourBody(player, body) then return end      -- \232\135\170\229\183\177\228\186\186\231\154\132\233\129\186\233\171\148\228\184\141\229\139\149\239\188\140\232\163\157\229\130\153\233\130\132\229\156\168\232\186\171\228\184\138
        pcall(function() cont:removeItemsFromProcessItems() end)
        if isServer() then local l = cont:getItems(); for i = l:size() - 1, 0, -1 do sendRemoveItemFromContainer(cont, l:get(i)) end end
        cont:clear()
        ItemPicker.fillContainer(cont, player)
        if isServer() then local l = cont:getItems(); for i = 0, l:size() - 1 do sendAddItemToContainer(cont, l:get(i)) end end
        cont:setExplored(true)
        cont:setDrawDirty(true)
        if not body and cont:getParent() then ItemPicker.updateOverlaySprite(cont:getParent()) end     -- \232\178\168\230\158\182\228\184\138\230\147\186\231\154\132\230\157\177\232\165\191\232\183\159\232\145\151\232\174\138
        n = n + 1
    end)
    ISInventoryPage.dirtyUI()
    say(player, _L("\233\135\141\230\150\176\231\148\159\230\136\144\228\186\134 ", 650) .. n .. _L(" \229\128\139\229\174\185\229\153\168\231\154\132\230\136\176\229\136\169\229\147\129", 651))
end
function ET.pickupGround(player, radius)
    local list = {}
    forSquares(player, radius, function(sq)
        local wos = sq:getWorldObjects()
        for i = wos:size() - 1, 0, -1 do table.insert(list, { sq, wos:get(i) }) end
    end)
    if #list == 0 then say(player, _L("\233\153\132\232\191\145\229\156\176\228\184\138\230\178\146\230\156\137\230\157\177\232\165\191", 652)); return end
    local inv = player:getInventory()
    batch(#list, function(i)
        local sq, wo = list[i][1], list[i][2]
        local item = wo:getItem()
        if not item then return false end
        sq:transmitRemoveItemFromSquare(wo)
        pcall(function() sq:removeWorldObject(wo) end)
        item:setWorldItem(nil)
        ET.freshId(inv, item)
        inv:AddItem(item)
        if isServer() then sendAddItemToContainer(inv, item) end
    end, function(n) say(player, _L("\230\146\191\232\181\183\228\186\134 ", 653) .. n .. _L(" \228\187\182\231\137\169\229\147\129", 216)) end)
end
function ET.extinguish(player, radius)
    local n = 0
    forSquares(player, radius, function(sq)
        if sq:haveFire() then pcall(function() sq:stopFire(); if isServer() then sq:transmitStopFire() end end); n = n + 1 end
    end)
    say(player, n > 0 and (_L("\230\146\178\230\187\133\228\186\134 ", 654) .. n .. _L(" \232\153\149\231\129\171", 655)) or _L("\233\153\132\232\191\145\230\178\146\230\156\137\231\129\171", 656))
end
function ET._moveGroup(obj)
    local list = {}
    local ox, oy = obj:getSquare():getX(), obj:getSquare():getY()
    local ok = pcall(function()
        local grid = obj:getSpriteGridObjectsIncludingSelf(ArrayList.new())
        for i = 0, grid:size() - 1 do
            local g = grid:get(i)
            table.insert(list, { obj = g, dx = g:getSquare():getX() - ox, dy = g:getSquare():getY() - oy,
                                 sprite = g:getSprite() })
        end
    end)
    if not ok or #list == 0 then
        list = { { obj = obj, dx = 0, dy = 0, sprite = obj:getSprite() } }
    end
    return list
end
function ET._isMoveableObj(o)
    if not o:getSprite() then return false end
    local ok, v = pcall(function()
        local props = ISMoveableSpriteProps.new(o:getSprite())
        return props and props.isMoveable
    end)
    return ok and v
end
function ET.objectName(obj)
    local name = nil
    pcall(function()
        local props = obj:getProperties()
        if props and props:has("CustomName") then
            local n = props:get("CustomName")
            if props:has("GroupName") then n = props:get("GroupName") .. " " .. n end
            name = Translator.getMoveableDisplayName(n)
        end
    end)
    if name and name ~= "" then return name end
    local function has(flag) return ET._objHas(obj, flag) end
    if instanceof(obj, "IsoDoor") or (instanceof(obj, "IsoThumpable") and obj:isDoor()) then return _L("\233\150\128", 1249) end
    if instanceof(obj, "IsoWindow") then return _L("\231\170\151\230\136\182", 1250) end
    if instanceof(obj, "IsoTree") then return _L("\230\168\185", 1251) end
    if has(IsoFlagType.WallN) or has(IsoFlagType.WallW) or has(IsoFlagType.WallNW) then return _L("\231\137\134", 1252) end
    if has(IsoFlagType.HoppableN) or has(IsoFlagType.HoppableW) then return _L("\231\159\174\231\137\134/\230\159\181\230\172\132", 1253) end
    if has(IsoFlagType.solidfloor) then return _L("\229\156\176\233\157\162/\229\156\176\230\157\191", 1254) end
    if has(IsoFlagType.vegitation) then return _L("\230\164\141\231\137\169", 1255) end
    return _L("\231\137\169\233\171\148", 1256)
end
function ET._objHas(o, flag)
    local props = o:getProperties()
    return props ~= nil and props:has(flag)
end
function ET.emptyObject(player, obj, fill)
    local n = 0
    for _, m in ipairs(ET._moveGroup(obj)) do
        local sq = m.obj:getSquare()
        for c = 0, sq and m.obj:getContainerCount() - 1 or -1 do
            local cont = m.obj:getContainerByIndex(c)
            if cont then
                if fill then ensureLoot(player, cont) end
                local items = cont:getItems()
                for i = items:size() - 1, 0, -1 do
                    local it = items:get(i)
                    cont:DoRemoveItem(it)
                    sq:AddWorldInventoryItem(it, ZombRand(15, 86) / 100, ZombRand(15, 86) / 100, 0)
                    n = n + 1
                end
            end
        end
    end
    return n
end
function ET.packUpObject(player, obj)
    local home = obj:getSquare()
    if not home or not ET._isMoveableObj(obj) then warn(player, _L("\233\128\153\229\128\139\230\148\182\228\184\141\232\181\183\228\190\134", 1266)); return end
    local name = ET.objectName(obj)
    local inv = player:getInventory()
    local before, squares = {}, {}
    local items = inv:getItems()
    for i = 0, items:size() - 1 do before[items:get(i)] = true end
    for _, m in ipairs(ET._moveGroup(obj)) do
        local sq = m.obj:getSquare()
        if sq then squares[sq] = true end
    end
    local left = ET.emptyObject(player, obj, true)
    obj:dumpContentsInSquare()                           -- \229\183\165\228\189\156\232\135\186\227\128\129\231\131\164\231\170\175\232\163\161\230\173\163\229\156\168\229\138\160\229\183\165\231\154\132\230\157\177\232\165\191
    for sq in pairs(squares) do
        local wos = sq:getWorldObjects()
        for i = 0, wos:size() - 1 do before[wos:get(i)] = true end
    end
    try(function() ISMoveableSpriteProps.new(obj:getSprite()):pickUpMoveable(player, home, true, true) end)
    -- \228\189\148\229\165\189\229\185\190\230\160\188\231\154\132\229\174\182\229\133\183\239\188\140\233\129\138\230\136\178\230\138\138\230\175\143\228\184\128\230\160\188\230\139\134\230\136\144\228\184\128\228\187\182\230\148\190\229\156\168\229\156\176\228\184\138\239\188\154\228\184\128\232\181\183\230\146\191\233\128\178\232\131\140\229\140\133
    for sq in pairs(squares) do
        local wos = sq:getWorldObjects()
        for i = wos:size() - 1, 0, -1 do
            local wo = wos:get(i)
            local it = not before[wo] and wo:getItem()
            if it then
                sq:transmitRemoveItemFromSquare(wo)
                sq:removeWorldObject(wo)
                it:setWorldItem(nil)
                ET.freshId(inv, it)
                inv:AddItem(it)
            end
        end
    end
    -- \229\137\155\230\139\191\229\136\176\231\154\132\230\157\177\232\165\191\239\188\154\230\156\137\227\128\140_Packed\227\128\141\231\137\136\230\156\172\229\176\177\230\143\155\230\136\144\230\141\178\229\165\189\231\154\132
    local got = {}
    items = inv:getItems()
    for i = 0, items:size() - 1 do
        local it = items:get(i)
        if not before[it] then table.insert(got, it) end
    end
    if #got == 0 then warn(player, _L("\230\148\182\228\184\141\232\181\183\228\190\134\239\188\154", 1267) .. name); return end
    for i, it in ipairs(got) do
        local packed = it:getFullType() .. "_Packed"
        local np = getScriptManager():FindItem(packed) and instanceItem(packed)
        if np then inv:Remove(it); inv:AddItem(np); got[i] = np end
    end
    say(player, _L("\230\148\182\232\181\183\228\186\134\239\188\154", 1268) .. (#got > 1 and (name .. _L("\239\188\136", 220) .. #got .. _L(" \228\187\182\239\188\140\233\131\189\229\156\168\232\131\140\229\140\133\232\163\161\239\188\137", 1269)) or got[1]:getDisplayName())
        .. (left > 0 and (_L("\239\188\140\232\163\161\233\157\162\231\154\132 ", 1270) .. left .. _L(" \228\187\182\230\157\177\232\165\191\230\148\190\229\156\168\229\156\176\228\184\138\228\186\134", 1271)) or ""))
end
function ET._partContainer(veh, id)
    local part = veh:getPartById(id)
    return part and part:getItemContainer() or nil
end
local SEAT_ORDER = { "SeatFrontRight", "SeatFrontLeft", "SeatMiddleRight", "SeatMiddleLeft", "SeatRearRight", "SeatRearLeft" }
function ET._seatContainer(veh)
    for _, id in ipairs(SEAT_ORDER) do
        local c = ET._partContainer(veh, id)
        if c then return c end
    end
    return nil
end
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
-- \230\138\138\233\153\132\232\191\145\231\174\177\229\173\144\227\128\129\229\177\141\233\171\148\232\163\161\231\154\132\230\157\177\232\165\191\230\148\182\233\129\142\228\190\134
function ET.lootNearby(p, radius)
    local moves, inv, sq = {}, p:getInventory(), p:getCurrentSquare()
    eachContainer(p, radius, function(cont) ensureLoot(p, cont); local l = cont:getItems(); for i = l:size() - 1, 0, -1 do moves[#moves + 1] = { cont, l:get(i) } end end)
    if #moves == 0 then say(p, _L("\233\153\132\232\191\145\229\174\185\229\153\168\233\131\189\230\152\175\231\169\186\231\154\132", 648)); return end
    local down = ground
    batch(#moves, function(i)
        local cont, it = moves[i][1], moves[i][2]
        if it:getContainer() ~= cont then return false end
        cont:DoRemoveItem(it); sendRemoveItemFromContainer(cont, it)
        if down and sq then sq:AddWorldInventoryItem(it, ZombRand(15, 86) / 100, ZombRand(15, 86) / 100, 0) else ET.freshId(inv, it); inv:AddItem(it); sendAddItemToContainer(inv, it) end
        local par = cont:getParent()
        if par and par:getOverlaySprite() and not instanceof(par, "IsoGameCharacter") then ItemPicker.updateOverlaySprite(par) end
    end, function(n) say(p, _L("\229\190\158\233\153\132\232\191\145\229\174\185\229\153\168\230\148\182\228\190\134 ", 649) .. n .. _L(" \228\187\182\231\137\169\229\147\129", 216) .. (down and _L("\239\188\136\229\156\176\228\184\138\239\188\137", 65) or _L("\239\188\136\232\131\140\229\140\133\239\188\137", 66))) end)
end
-- \230\140\137\231\183\168\232\153\159\230\137\190\228\184\128\228\187\182\230\157\177\232\165\191\239\188\154\231\174\177\229\173\144\227\128\129\229\177\141\233\171\148\227\128\129\229\156\176\228\184\138\227\128\129\232\187\138\232\163\161\239\188\140\229\140\133\228\184\173\229\140\133\228\185\159\230\137\190
local function seek(id, sq)
    local function inBox(c) return c and c:getItemWithIDRecursiv(id) end
    local w = sq:getWorldObjects()
    for i = 0, w:size() - 1 do
        local it = w:get(i):getItem()
        if it and it:getID() == id then return it, nil, w:get(i) end
        if it and instanceof(it, "InventoryContainer") then local q = inBox(it:getInventory()); if q then return q, q:getContainer() end end
    end
    local l = sq:getObjects()
    for i = 0, l:size() - 1 do local o = l:get(i); for c = 0, o:getContainerCount() - 1 do local q = inBox(o:getContainerByIndex(c)); if q then return q, q:getContainer() end end end
    l = sq:getStaticMovingObjects()
    for i = 0, l:size() - 1 do local b = l:get(i); if instanceof(b, "IsoDeadBody") then local q = inBox(b:getContainer()); if q then return q, q:getContainer() end end end
    local v = getCell():getVehicles():iterator()
    while v:hasNext() do
        local c = v:next()
        if math.abs(c:getX() - sq:getX()) < 8 and math.abs(c:getY() - sq:getY()) < 8 then for i = 0, c:getPartCount() - 1 do local q = inBox(c:getPartByIndex(i):getItemContainer()); if q then return q, q:getContainer() end end end
    end
end
function H.take(p, a)
    local inv, here, n = p:getInventory(), p:getCurrentSquare(), 0
    for _, q in pairs(a.l or {}) do
        local sq = sqAt(q[2], q[3], q[4])
        local it, box, wo = nil, nil, nil
        if sq then it, box, wo = seek(q[1], sq) end
        if it then
            if wo then sq:transmitRemoveItemFromSquare(wo); sq:removeWorldObject(wo); it:setWorldItem(nil)
            elseif box then pcall(sendRemoveItemFromContainer, box, it); box:DoRemoveItem(it) end
            if a.g and here then here:AddWorldInventoryItem(it, ZombRand(15, 86) / 100, ZombRand(15, 86) / 100, 0) else ET.freshId(inv, it); inv:AddItem(it); sendAddItemToContainer(inv, it) end
            local par = box and box:getParent()
            if par and not instanceof(par, "IsoGameCharacter") and not instanceof(par, "BaseVehicle") and par:getOverlaySprite() then ItemPicker.updateOverlaySprite(par) end
            n = n + 1
        end
    end
    if n > 0 then say(p, _L("\230\139\191\229\136\176 ", 1512) .. n .. _L(" \228\187\182", 225)) else warn(p, _L("\230\178\146\230\139\191\229\136\176\239\188\140\229\143\175\232\131\189\229\183\178\231\182\147\232\162\171\229\136\165\228\186\186\230\139\191\232\181\176\228\186\134", 2633)) end
end
local RUN = { spawnNPC = ET, zombieWave = ET, spawnAnimal = ET, spawnAnimalFamily = ET, clearAnimals = ET, clearCorpses = ET, unlockNearby = ET, rerollLoot = ET, survivorHorde = ET, lootNearby = ET, pickupGround = ET, extinguish = ET, packUpObject = ET,
    farmDo = M, generatorDo = M, fillWater = M, fellTrees = M, clearGrass = M, animalDo = M }
function H.run(p, a)
    local t = RUN[a.f or ""]
    if not t then return end
    ground = a.g == true
    local v, n = a.a or {}, a.n or 0
    if a.f:find("^spawnAnimal") then
        -- \229\139\149\231\137\169\239\188\154\230\140\137\231\183\168\232\153\159\229\156\168\230\156\141\229\139\153\229\153\168\233\128\153\233\130\138\230\137\190\229\135\186\229\144\140\228\184\128\231\168\174\239\188\155\229\144\141\229\173\151\231\148\168\230\156\141\228\184\187\233\155\187\232\133\166\228\184\138\231\154\132\228\184\173\230\150\135
        local want, got = v[1], nil
        for _, x in ipairs(ET.getAnimals()) do if x.typeId == want.typeId and x.breedId == want.breedId then got = x end end
        if not got then warn(p, _L("\230\156\141\229\139\153\229\153\168\228\184\138\230\178\146\230\156\137\233\128\153\231\168\174\229\139\149\231\137\169", 2634)); return end
        local x = {}
        for k, q in pairs(got) do x[k] = q end
        x.type, x.group, x.breedName = want.type or x.type, want.group or x.group, want.breedName or x.breedName
        v = { x, v[2] }
    elseif a.o then
        local sq = sqAt(a.o[1], a.o[2], a.o[3])
        local l = sq and sq:getObjects()
        for i = 0, l and l:size() - 1 or -1 do local o = l:get(i); if o:getSprite() and o:getSprite():getName() == a.o[4] then v, n = { o }, 1; break end end
        if n == 0 then return end
    end
    if n == 0 then t[a.f](p) elseif n == 1 then t[a.f](p, v[1]) elseif n == 2 then t[a.f](p, v[1], v[2]) else t[a.f](p, v[1], v[2], v[3]) end
end
-- \229\136\134\230\137\185\229\129\154\231\154\132\230\180\187\239\188\154\230\175\143\229\185\128\230\156\128\229\164\154\229\129\154 8 \230\175\171\231\167\146
local function onTick()
    if #jobs == 0 then return end
    local t = getTimestampMs()
    while #jobs > 0 and getTimestampMs() - t < 8 do local fn = table.remove(jobs, 1); local ok, e = pcall(fn); if not ok then print(_L("[EndTrainer] \230\156\141\229\139\153\229\153\168 \230\142\146\233\154\138: ", 2635) .. tostring(e)) end end
end
Events.OnTick.Add(onTick)


-- \232\187\138
local function carById(id) local it = getCell():getVehicles():iterator(); while it:hasNext() do local v = it:next(); if v and v:getId() == id then return v end end end
local function fuel(v) local t = v:getPartById("GasTank"); if t then t:setContainerContentAmount(t:getContainerCapacity()); v:transmitPartModData(t) end end
local function fix(v) v:repair(); for i = 0, v:getPartCount() - 1 do local q = v:getPartByIndex(i); v:transmitPartItem(q); v:transmitPartCondition(q) end end
local function key(v, p, where)
    local k = v:createVehicleKey()
    if not k then return end
    local place, c = _L("\228\189\160\232\131\140\229\140\133\232\163\161", 2636), nil
    if where ~= "bag" then
        local glove, seat = ET._partContainer(v, "GloveBox"), ET._seatContainer(v)
        if where == "random" then where = ZombRand(2) == 0 and "glove" or "seat" end
        if where == "seat" then c = seat or glove else c = glove or seat end
        if c then place = c == glove and _L("\230\137\139\229\165\151\231\174\177\232\163\161", 2637) or _L("\229\186\167\228\189\141\228\184\138", 604) end
    end
    c = c or p:getInventory()
    c:AddItem(k); sendAddItemToContainer(c, k)
    return place
end
function H.veh(p, a)
    local sq
    for r = 3, 14 do for dx = -r, r do for dy = -r, r do if not sq and max(math.abs(dx), math.abs(dy)) == r then
        local ok = true
        for i = -1, 1 do for j = -3, 3 do local s = sqAt(a.x + dx + i, a.y + dy + j, 0); if not s or not s:isFree(false) or s:isVehicleIntersecting() or not s:isOutside() then ok = false; break end end if not ok then break end end
        if ok then sq = sqAt(a.x + dx, a.y + dy, 0) end
    end end end if sq then break end end
    if not sq then warn(p, _L("\233\128\153\233\153\132\232\191\145\229\129\156\228\184\141\228\184\139\233\128\153\232\188\155\232\187\138\239\188\140\229\136\176\231\169\186\230\155\160\228\184\128\233\187\158\231\154\132\229\156\176\230\150\185\229\134\141\232\169\166", 2638)); return end
    local v = addVehicleDebug(a.n, IsoDirections.S, nil, sq)
    if not v then warn(p, _L("\231\148\159\230\136\144\229\164\177\230\149\151", 2639)); return end
    local place = key(v, p, a.key)
    if a.max then fix(v); fuel(v) end
    say(p, _L("\232\187\138\230\148\190\229\156\168\228\189\160\230\151\129\233\130\138\228\186\134", 2640) .. (place and _L("\239\188\140\233\145\176\229\140\153\229\156\168", 2641) .. place or ""))
end
function H.vfix(p, a)
    if a.k == "wrecks" then
        local list, it = {}, getCell():getVehicles():iterator()
        while it:hasNext() do
            local v = it:next()
            local raw = v:getScript() and v:getScript():getName() or ""
            if v:DistTo(p) <= (a.r or 20) and (raw:find("Burnt") or raw:find("Smashed")) then list[#list + 1] = v end
        end
        for _, v in ipairs(list) do v:permanentlyRemove() end
        say(p, #list > 0 and (_L("\230\184\133\230\142\137\228\186\134 ", 621) .. #list .. _L(" \232\188\155\230\174\152\233\170\184", 622)) or _L("\233\153\132\232\191\145\230\178\146\230\156\137\230\174\152\233\170\184", 623))
        return
    end
    local v = carById(a.id)
    if not v then return end
    local function doors(fn) for i = 0, v:getPartCount() - 1 do local q = v:getPartByIndex(i); local d = q:getDoor(); if d then fn(d); v:transmitPartDoor(q) end end end
    if a.k == "repair" then fix(v) elseif a.k == "fuel" then fuel(v) elseif a.k == "key" then key(v, p, "bag")
    elseif a.k == "wire" then v:cheatHotwire(true, false)
    elseif a.k == "part" then local q = v:getPartByIndex(a.i); if q then q:repair(); v:transmitPartItem(q); v:transmitPartCondition(q) end
    elseif a.k == "wash" then for _, id in ipairs({ "Front", "Rear", "Left", "Right" }) do v:setBloodIntensity(id, 0) end; v:transmitBlood(); v:setRust(0); v:transmitRust()
    elseif a.k == "lock" then doors(function(d) d:setLocked(a.on == true); if not a.on then d:setLockBroken(false) end end); v:setAlarmed(false)
    elseif a.k == "shut" then doors(function(d) d:setOpen(false) end)
    elseif a.k == "paint" then v:setColorHSV(a.h, a.s, a.b); v:transmitColorHSV()
    elseif a.k == "skin" then v:setSkinIndex(a.i); v:updateSkin(); v:transmitSkinIndex()
    elseif a.k == "engine" then
        if v:getPartById("Engine") then v:setEngineFeature(floor(a.q or v:getEngineQuality()), floor(max(0, a.l or v:getEngineLoudness()) * 2.7) + 1, floor(a.p or v:getEnginePower())); v:transmitEngine() end
    elseif a.k == "max" then fix(v); fuel(v); v:setRust(0); v:transmitRust(); if v:getPartById("Engine") then v:setEngineFeature(100, floor(v:getEngineLoudness() * 2.7) + 1, v:getEnginePower()); v:transmitEngine() end
    elseif a.k == "del" then v:permanentlyRemove() end
end

local function onCommand(m, cmd, p, a)
    if m ~= MOD or not p then return end
    if not boss(p) then print("[EndTrainer] " .. tostring(p:getUsername()) .. _L(" \228\184\141\230\152\175\230\156\141\228\184\187\239\188\140\228\184\141\232\131\189\231\148\168\228\191\174\230\148\185\229\153\168", 2642)); return end
    local fn = H[cmd]
    if not fn then return end
    local ok, e = pcall(fn, p, a or {})
    if not ok then print(_L("[EndTrainer] \230\156\141\229\139\153\229\153\168 ", 2643) .. tostring(cmd) .. _L(" \229\135\186\233\140\175: ", 12) .. tostring(e)) end
end
Events.OnClientCommand.Add(onCommand)
-- \233\135\141\230\150\176\232\188\137\229\133\165\232\133\179\230\156\172\230\153\130\231\148\168
function ETSRV_OFF() Events.OnClientCommand.Remove(onCommand); Events.OnTick.Remove(onTick); Events.AddXP.Remove(onXP) end
print(_L("[EndTrainer] \230\156\141\229\139\153\229\153\168\233\131\168\229\136\134\229\183\178\232\188\137\229\133\165", 2644))
