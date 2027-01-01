-- =====================================================================
--  \232\182\133\232\131\189\229\138\155 \194\183 \230\156\141\229\139\153\229\153\168\233\128\153\228\184\128\233\160\173\239\188\136\229\143\170\229\156\168\232\129\175\230\169\159\230\153\130\229\183\165\228\189\156\239\188\137
--  \232\129\175\230\169\159\230\153\130\230\174\173\229\177\141\230\173\184\233\155\162\229\190\151\230\156\128\232\191\145\231\154\132\231\142\169\229\174\182\232\135\170\229\183\177\231\174\151\239\188\140\230\138\128\232\131\189\230\137\147\230\174\173\229\177\141\229\156\168\229\174\162\230\136\182\231\171\175\229\176\177\232\161\140\239\188\155\228\189\134\230\152\175\231\137\134\227\128\129\229\174\182\229\133\183\227\128\129\230\177\189\232\187\138\227\128\129\231\137\169\229\147\129\227\128\129\232\161\128\233\135\143\233\131\189\230\173\184\230\156\141\229\139\153\229\153\168\231\174\161\239\188\140\231\148\177\233\128\153\232\163\161\229\139\149\230\137\139\239\188\140\230\137\128\230\156\137\228\186\186\233\131\189\231\156\139\229\190\151\229\136\176
--  \232\170\176\232\131\189\231\148\168\239\188\154\230\156\141\228\184\187\239\188\136\232\135\170\229\183\177\233\150\139\230\156\141\231\154\132\228\186\186\227\128\129\231\174\161\231\144\134\229\147\161\239\188\137\229\133\168\233\131\168\232\131\189\231\148\168\239\188\155\229\133\182\228\187\150\231\142\169\229\174\182\229\143\170\230\156\137\229\150\157\233\129\142\232\151\165\229\138\145\227\128\129\232\174\128\233\129\142\232\166\186\233\134\146\229\141\183\232\187\184\228\187\165\229\190\140\230\137\141\232\131\189\231\148\168\232\135\170\229\183\177\229\190\151\229\136\176\231\154\132\233\130\163\233\131\168\229\136\134
--  Project Zomboid B42
-- =====================================================================
if not isServer() then return end
local M = "Esper"
local print0 = print
local function print(s) print0(EndLang.plain(s)) end                  -- \230\156\141\229\139\153\229\153\168\228\184\138\231\154\132\230\150\135\229\173\151\229\184\182\232\145\151\231\183\168\232\153\159\239\188\136\230\175\143\229\128\139\231\142\169\229\174\182\231\156\139\229\136\176\232\135\170\229\183\177\231\154\132\232\170\158\232\168\128\239\188\137\239\188\140\229\175\171\233\128\178\230\151\165\232\170\140\230\153\130\230\143\155\230\136\144\230\153\174\233\128\154\230\150\135\229\173\151
local floor, sqrt, abs, max, min, random = math.floor, math.sqrt, math.abs, math.max, math.min, ZombRandFloat
local F = IsoFlagType
local clock, who = 0, nil
local function guard(what, fn) return function(...) local ok, r = pcall(fn, ...); if ok then return r end print(_L("[\232\182\133\232\131\189\229\138\155] \230\156\141\229\139\153\229\153\168 ", 3992) .. what .. _L(" \229\135\186\233\140\175: ", 12) .. tostring(r)) end end
local ES = { me = function() return who end, clock = function() return clock end, guard = guard }
local PH = {}
local function rnd(a, b) return random(a, b) end
local function rint(n) return ZombRand(n) + 1 end
local function grid(x, y, z) return getCell():getGridSquare(x, y, z) end
local function del(sq, o)
    sq:transmitRemoveItemFromSquare(o)
    if sq:getObjects():contains(o) then sq:RemoveTileObject(o, false) end
end
-- =====================================================================
-- \229\128\159\231\148\168\229\142\159\231\137\136\229\164\167\233\140\152\231\154\132\230\139\134\233\153\164\230\181\129\231\168\139\239\188\136\230\139\144\232\167\146\231\137\134\227\128\129\233\155\153\233\150\139\233\150\128\227\128\129\232\187\138\229\186\171\233\150\128\227\128\129\231\170\151\231\176\190\227\128\129\232\183\175\233\154\156\233\131\189\230\140\137\229\142\159\231\137\136\232\153\149\231\144\134\239\188\137\239\188\140\228\189\134\228\184\141\233\156\128\232\166\129\229\164\167\233\140\152\227\128\129\228\184\141\231\163\168\230\144\141\230\137\139\228\184\138\231\154\132\230\173\166\229\153\168
-- =====================================================================
local function patchBuild()
    if PH.patched then return end
    for k, mt in pairs(__classmetatables) do
        if tostring(k):find("%.IsoPlayer$") and type(mt) == "table" and type(mt.__index) == "table" then
            local idx = mt.__index
            local orig = idx.isBuildCheat
            if orig then idx.isBuildCheat = function(self, ...) if PH.breaking then return true end return orig(self, ...) end end
            PH.patched = true
        end
    end
end
-- \229\142\159\231\137\136\230\139\134\231\137\134\230\153\130\232\166\129\231\156\139\231\137\134\233\130\163\228\184\128\233\157\162\230\175\143\230\168\163\230\157\177\232\165\191\231\154\132\229\177\172\230\128\167\239\188\140\229\143\175\229\156\176\228\184\138\231\154\132\233\155\156\231\137\169\230\178\146\230\156\137\229\177\172\230\128\167\239\188\140\229\174\131\229\176\177\229\160\177\233\140\175\227\128\130\229\133\136\231\156\139\228\184\128\231\156\188\230\156\137\230\178\146\230\156\137\233\128\153\231\168\174\230\157\177\232\165\191
local function messy(sq, d)
    local q = sq:getAdjacentSquare(d)
    if not q then return false end
    local l = q:getObjects()
    for i = 0, l:size() - 1 do if not l:get(i):getProperties() then PH.odd = tostring(l:get(i)); return true end end
    return false
end
-- \230\142\155\229\156\168\231\137\134\228\184\138\231\154\132\230\157\177\232\165\191\239\188\136\230\181\183\229\160\177\227\128\129\233\150\139\233\151\156\227\128\129\230\171\131\229\173\144\239\188\137
local function dropAttached(sq, flag)
    if not sq then return end
    local l = sq:getObjects()
    for i = l:size() - 1, 0, -1 do local o = l:get(i); local pr = o:getProperties(); if pr and pr:has(flag) then del(sq, o) end end
end
local function vanilla(o, corner)
    if not ISDestroyStuffAction then return false end
    local p, had = ES.me(), nil
    if isServer() then had = p:isBuildCheat(); p:setBuildCheat(true) else patchBuild(); PH.breaking = true end
    local a = ISDestroyStuffAction:new(p, o, corner)
    local ok, r = pcall(a.complete, a)
    if isServer() then p:setBuildCheat(had) else PH.breaking = false end                              -- \229\135\186\233\140\175\228\185\159\228\184\128\229\174\154\232\166\129\233\151\156\230\142\137\239\188\140\228\184\141\231\132\182\228\189\160\230\156\131\228\184\128\231\155\180\229\184\182\232\145\151\227\128\140\229\133\141\232\178\187\229\187\186\233\128\160\227\128\141
    return ok and r ~= false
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
-- \229\190\158\229\156\176\229\156\150\228\184\138\230\139\191\230\142\137\239\188\136\232\163\161\233\157\162\231\154\132\230\157\177\232\165\191\230\142\137\229\156\168\229\156\176\228\184\138\239\188\137
local function take(o)
    local sq = o:getSquare()
    if not sq then return end
    spill(o)
    local isN, isW = sq:getWall(true) == o, sq:getWall(false) == o
    if isN and messy(sq, IsoDirections.N) or isW and messy(sq, IsoDirections.W) then            -- \232\135\170\229\183\177\230\139\134\239\188\154\231\137\134\227\128\129\231\137\134\228\184\138\231\154\132\231\170\151\227\128\129\229\133\169\233\157\162\230\142\155\232\145\151\231\154\132\230\157\177\232\165\191
        local l = sq:getSpecialObjects()
        for i = l:size() - 1, 0, -1 do local w = l:get(i); if instanceof(w, "IsoWindow") and (w:getNorth() and isN or not w:getNorth() and isW) then del(sq, w) end end
        if isN then dropAttached(sq, F.attachedN); dropAttached(sq:getAdjacentSquare(IsoDirections.N), F.attachedS) end
        if isW then dropAttached(sq, F.attachedW); dropAttached(sq:getAdjacentSquare(IsoDirections.W), F.attachedE) end
        if sq:getObjects():contains(o) then del(sq, o) end
        return
    end
    if isN and isW then                               -- \230\139\144\232\167\146\231\137\134\230\152\175\229\133\169\233\157\162\229\144\136\230\136\144\231\154\132\228\184\128\229\161\138\239\188\154\229\133\136\230\139\134\232\165\191\233\157\162\239\188\140\229\137\169\228\184\139\231\154\132\229\140\151\233\157\162\229\134\141\230\139\134\228\184\128\230\172\161
        local ok = vanilla(o, 0)
        local w = ok and sq:getWall(true) or nil
        if w and w ~= o then vanilla(w, nil) end
        if o:getSquare() and sq:getObjects():contains(o) then del(sq, o) end
        return
    end
    if instanceof(o, "IsoWindow") and not o:getSquare():getObjects():contains(o) then return end
    local ok = vanilla(o, nil)
    -- \229\142\159\231\137\136\231\162\176\229\136\176\231\137\134\228\184\138\230\156\137\231\170\151\230\156\131\229\133\136\230\139\134\231\170\151\239\188\140\231\137\134\233\130\132\229\156\168\239\188\154\229\134\141\230\139\134\228\184\128\230\172\161
    if ok and (isN or isW) and o:getSquare() and sq:getObjects():contains(o) then vanilla(o, nil) end
    if o:getSquare() and sq:getObjects():contains(o) then del(sq, o) end
end
local takeSafe = ES.guard(_L("\230\139\134\231\137\134", 2686), take)

-- =====================================================================
-- \230\137\147\231\162\142\231\154\132\230\157\177\232\165\191\233\131\189\232\168\152\232\145\151\239\188\140\233\154\168\230\153\130\232\131\189\230\148\190\229\155\158\229\142\187\239\188\136\229\143\170\232\168\152\233\128\153\230\172\161\233\128\178\233\129\138\230\136\178\228\187\165\229\190\140\231\154\132\239\188\140\230\157\177\232\165\191\230\156\172\232\186\171\233\130\132\231\149\153\229\156\168\229\133\167\229\173\152\232\163\161\239\188\140\230\148\190\229\155\158\229\142\187\229\146\140\229\142\159\228\190\134\228\184\128\230\168\161\228\184\128\230\168\163\239\188\137
-- =====================================================================
PH.log = {}
local function real(o) return not (instanceof(o, "IsoWorldInventoryObject") or instanceof(o, "IsoFire") or instanceof(o, "IsoMovingObject") or instanceof(o, "IsoHutch")) end
-- \232\168\152\228\184\139\228\184\128\230\160\188\231\143\190\229\156\168\230\156\137\228\187\128\233\186\188\239\188\136\228\184\128\230\137\185\232\163\161\230\175\143\230\160\188\229\143\170\232\168\152\228\184\128\230\172\161\239\188\137
local function snap(t, x, y, z)
    local k = z * 1e10 + x * 100000 + y
    if t[k] then return end
    t[k] = true
    local sq = grid(x, y, z)
    if not sq then return end
    local l, sp, e = sq:getObjects(), sq:getSpecialObjects(), { x = x, y = y, z = z, l = {} }
    for i = 0, l:size() - 1 do local o = l:get(i); if real(o) then e.l[#e.l + 1] = { o = o, i = i, sp = sp:contains(o) } end end
    t[#t + 1] = e
end
local function note(e) PH.log[#PH.log + 1] = e; while #PH.log > 4200 do table.remove(PH.log, 1) end end
-- \229\146\140\229\137\155\230\137\141\232\168\152\231\154\132\230\175\148\228\184\128\230\175\148\239\188\154\229\176\145\228\186\134\231\154\132\227\128\129\229\164\154\229\135\186\228\190\134\231\154\132\239\188\136\230\139\144\232\167\146\231\137\134\230\139\134\228\184\128\229\141\138\230\156\131\230\143\155\230\136\144\229\143\166\228\184\128\229\161\138\239\188\137\233\131\189\232\168\152\233\128\178\230\184\133\229\150\174
local function compare(t)
    for _, e in ipairs(t) do
        local sq = grid(e.x, e.y, e.z)
        if sq then
            local l, here, old, gone, added = sq:getObjects(), {}, {}, {}, {}
            for i = 0, l:size() - 1 do here[l:get(i)] = true end
            for _, g in ipairs(e.l) do old[g.o] = true; if not here[g.o] then gone[#gone + 1] = g end end
            for i = 0, l:size() - 1 do local o = l:get(i); if not old[o] and real(o) then added[#added + 1] = o end end
            if #gone > 0 then note({ x = e.x, y = e.y, z = e.z, t = ES.clock(), gone = gone, added = added }) end
        end
    end
end
local function put(q)
    local sq = grid(q.x, q.y, q.z)
    if not sq then return end
    local l = sq:getObjects()
    for _, o in ipairs(q.added) do if l:contains(o) then del(sq, o) end end
    for _, g in ipairs(q.gone) do
        local o, spr, dup = g.o, g.o:getSprite(), false
        for i = 0, l:size() - 1 do local e = l:get(i); if e == o or spr and e:getSprite() == spr then dup = true; break end end      -- \228\189\160\232\135\170\229\183\177\229\183\178\231\182\147\232\163\156\228\184\138\228\186\134
        if not dup then
            o:setSquare(sq)
            if g.sp then sq:AddSpecialObject(o, min(g.i, l:size())) else sq:AddTileObject(o, min(g.i, l:size())) end
            if isServer() then o:transmitCompleteItemToClients() end
        end
    end
    sq:RecalcProperties(); sq:RecalcAllWithNeighbours(true)
end
local putSafe = guard(_L("\228\191\174\231\137\134", 2687), put)
-- \229\138\160\229\185\190\233\187\158\231\184\189\232\161\128\233\135\143\227\128\130\233\129\138\230\136\178\232\135\170\229\184\182\231\154\132\229\138\160\232\161\128\230\156\131\230\140\137\233\131\168\228\189\141\230\137\147\230\138\152\239\188\140\233\128\153\232\163\161\230\140\137\230\175\143\229\128\139\233\131\168\228\189\141\228\189\148\231\154\132\230\175\148\233\135\141\229\136\134\239\188\140\229\138\160\229\164\154\229\176\145\229\176\177\230\152\175\229\164\154\229\176\145
local WEIGHT = nil
local function addHealth(bd, n)
    if n <= 0 then return end
    local l = bd:getBodyParts()
    local k = l:size()
    if not WEIGHT then WEIGHT = {}; for i = 0, k - 1 do WEIGHT[i] = BodyPartType.getDamageModifyer(i) end end
    local miss = 0
    for i = 0, k - 1 do miss = miss + (100 - l:get(i):getHealth()) * WEIGHT[i] end
    if miss <= 0.001 then return end
    local f = min(1, n / miss)
    for i = 0, k - 1 do local b = l:get(i); local h = b:getHealth(); if h < 100 then b:AddHealth((100 - h) * f) end end
    bd:calculateOverallHealth()
end
ES.addHealth = addHealth
function ES.cureVirus(p)
    local bd, st = p:getBodyDamage(), p:getStats()
    bd:setInfected(false); bd:setIsFakeInfected(false); bd:setInfectionTime(-1); bd:setInfectionMortalityDuration(-1)
    local l = bd:getBodyParts()
    for i = 0, l:size() - 1 do local b = l:get(i); if b:IsInfected() then b:SetInfected(false) end end
    st:set(CharacterStat.ZOMBIE_INFECTION, 0); st:set(CharacterStat.ZOMBIE_FEVER, 0)
end
-- \229\143\151\229\130\183
local WD, BPT = {}, BodyPartType
do
-- \230\156\141\229\139\153\229\153\168\228\184\141\228\184\128\229\174\154\230\152\175\228\184\173\230\150\135\231\154\132\239\188\154\233\131\168\228\189\141\229\144\141\229\173\151\231\149\153\229\136\176\231\142\169\229\174\182\233\130\163\233\130\138\229\134\141\231\191\187
local BodyPartType = setmetatable({ getDisplayName = function(t) return "@" .. BPT.ToString(t) .. "@" end }, { __index = BPT })
local ARMLEG = { "ForeArm_L", "ForeArm_R", "UpperArm_L", "UpperArm_R", "UpperLeg_L", "UpperLeg_R", "LowerLeg_L", "LowerLeg_R" }
local WHERE = {
    deep = { "ForeArm_L", "ForeArm_R", "UpperArm_L", "UpperArm_R", "UpperLeg_L", "UpperLeg_R", "LowerLeg_L", "LowerLeg_R", "Torso_Upper" },
    bone = { "Hand_L", "Hand_R", "ForeArm_L", "ForeArm_R", "LowerLeg_L", "LowerLeg_R", "Foot_L", "Foot_R" },
    burn = { "Hand_L", "Hand_R", "ForeArm_L", "ForeArm_R", "UpperArm_L", "UpperArm_R", "Torso_Upper" },
    cut = ARMLEG, scratch = ARMLEG,
}
local WORD = { deep = _L("\230\183\177\229\186\166\229\130\183\229\143\163", 5917), bone = _L("\233\170\168\230\138\152", 5918), burn = _L("\231\135\146\229\130\183", 5919), cut = _L("\230\146\149\232\163\130", 5920), scratch = _L("\229\138\131\229\130\183", 5921) }
-- \232\151\165\229\138\145\229\190\158\232\163\161\233\157\162\229\163\158\239\188\154\232\161\128\231\174\161\231\136\134\233\150\139\227\128\129\233\170\168\233\160\173\233\140\175\228\189\141\227\128\129\229\133\167\229\135\186\232\161\128\227\128\129\229\152\148\229\144\144\227\128\130\229\141\183\232\187\184\229\190\158\229\164\150\233\157\162\231\135\146\239\188\154\230\137\139\229\146\140\230\137\139\232\135\130\231\135\146\229\130\183\227\128\129\233\170\168\230\138\152\227\128\129\229\130\183\229\143\163
local BIG = { drink = { "deep", "bone", "inner" }, scroll = { "burn", "bone", "deep" } }
local SMALL = { drink = { "cut", "sick" }, scroll = { "scratch", "cut" } }
local HP = { { 6, 12 }, { 14, 24 }, { 26, 38 } }
local LOW = 12                                                      -- \231\149\182\229\160\180\230\156\128\229\176\145\231\149\153\233\128\153\233\186\188\229\164\154\232\161\128\239\188\140\228\184\141\230\156\131\231\155\180\230\142\165\232\166\129\229\145\189\239\188\155\230\148\190\232\145\151\228\184\141\229\140\133\231\180\174\229\176\177\233\155\163\232\170\170\228\186\134
local function drop(p, v)
    local bd = p:getBodyDamage()
    bd:calculateOverallHealth()          -- \229\144\140\228\184\128\229\185\128\232\163\161\233\128\163\230\137\163\229\185\190\230\172\161\239\188\140\231\184\189\232\161\128\233\135\143\228\184\141\230\156\131\232\135\170\229\183\177\230\155\180\230\150\176
    v = min(v, bd:getOverallBodyHealth() - LOW)
    if v > 0 then bd:ReduceGeneralHealth(v); bd:calculateOverallHealth() end
end
local function pickPart(p, kind, used)
    local bd, l = p:getBodyDamage(), WHERE[kind]
    for _ = 1, 12 do
        local k = l[rint(#l)]
        local b = bd:getBodyPart(BodyPartType[k])
        if not used[k] and not (b:deepWounded() or b:getFractureTime() > 0 or b:getBurnTime() > 0) then used[k] = true; return b, k end
    end
end
local function hurt(p, kind, sev, used)
    local st = p:getStats()
    if kind == "inner" then
        drop(p, 9 + sev * 2)
        local b = p:getBodyDamage():getBodyPart(BodyPartType.Torso_Lower)
        b:setAdditionalPain(max(b:getAdditionalPain(), 45))
        st:set(CharacterStat.ENDURANCE, st:get(CharacterStat.ENDURANCE) * 0.45)
        return _L("\229\133\167\229\135\186\232\161\128", 3640)
    elseif kind == "sick" then
        st:set(CharacterStat.FOOD_SICKNESS, max(st:get(CharacterStat.FOOD_SICKNESS), 16 + sev * 9))
        return _L("\229\153\129\229\191\131\229\152\148\229\144\144", 3641)
    end
    local b = pickPart(p, kind, used)
    if not b then return end
    if kind == "bone" then
        b:generateFracture(rnd(10, 16) + sev * 6)
        if b:getFractureTime() <= 0 then b:generateDeepWound(); kind = "deep" end          -- \230\178\153\231\155\146\232\163\161\233\151\156\228\186\134\233\170\168\230\138\152
    elseif kind == "deep" then b:generateDeepWound()
    elseif kind == "burn" then b:setBurned(); b:setBurnTime(rnd(14, 22) + sev * 8)
    elseif kind == "cut" then b:setCut(true, true)
    else b:setScratched(true, true) end                              -- \231\172\172\228\186\140\229\128\139 true\239\188\154\228\184\141\230\152\175\230\174\173\229\177\141\230\138\147\231\154\132\239\188\140\228\184\141\230\156\131\230\132\159\230\159\147
    return BodyPartType.getDisplayName(b:getType()) .. WORD[kind]
end
-- \229\143\151\228\184\128\230\172\161\229\130\183\239\188\154sev 1 \232\188\149 2 \228\184\173 3 \233\135\141\239\188\155how = "drink" \232\151\165\229\138\145 / "scroll" \229\141\183\232\187\184\227\128\130\232\191\148\229\155\158\229\130\183\228\186\134\229\147\170\228\186\155\239\188\136\230\150\135\229\173\151\239\188\137
function WD.hurt(p, sev, how)
    local names, used = {}, {}
    local function add(l, n)
        local first = rint(#l)
        for i = 0, n - 1 do names[#names + 1] = hurt(p, l[(first + i - 1) % #l + 1], sev, used) end
    end
    add(BIG[how], sev - 1)
    add(SMALL[how], 1)
    local h = HP[sev]
    drop(p, rnd(h[1], h[2]))
    if sev >= 2 then for _ = 1, sev do p:splatBloodFloor() end; p:addBlood(nil, true, false, false) end
    local st = p:getStats()
    st:set(CharacterStat.STRESS, min(1, st:get(CharacterStat.STRESS) + 0.12 * sev))
    return names
end
end

-- =====================================================================
-- \232\170\176\232\131\189\231\148\168
-- =====================================================================
local function boss(p) return tostring(p:getAccessLevel()):lower() == "admin" end
local function gifted(p) local d = p:getModData().Esper; return d ~= nil and (d.id ~= nil or d.pot ~= nil) end
local used = {}                                                       -- \233\128\153\230\172\161\233\150\139\230\156\141\228\187\165\229\190\140\229\150\157\233\129\142\232\151\165\227\128\129\232\174\128\233\129\142\229\141\183\232\187\184\231\154\132\228\186\186\239\188\136\228\187\150\231\154\132\229\173\152\230\170\148\230\149\184\230\147\154\232\166\129\233\129\142\229\185\190\231\167\146\230\137\141\229\130\179\233\129\142\228\190\134\239\188\137
local function may(p) return boss(p) or gifted(p) or used[p:getUsername()] == true end
local function reply(p, cmd, a) sendServerCommand(p, M, cmd, a or {}) end
-- \229\145\138\232\168\180\233\153\132\232\191\145\231\154\132\229\133\182\228\187\150\228\186\186
local function others(p, cmd, a, r)
    local l = getOnlinePlayers()
    for i = 0, l:size() - 1 do local q = l:get(i); if q ~= p and (not r or q:DistTo(p) < r) then sendServerCommand(q, M, cmd, a) end end
end
local function everyone(cmd, a) sendServerCommand(M, cmd, a) end
local H = {}

-- =====================================================================
-- \230\139\134\230\157\177\232\165\191\239\188\154\230\142\146\233\154\138\229\129\154\239\188\140\230\175\143\228\184\128\232\188\170\230\156\128\229\164\154\232\138\177 14 \230\175\171\231\167\146\239\188\140\230\156\141\229\139\153\229\153\168\228\184\141\230\156\131\229\141\161
-- =====================================================================
local queue, qi = {}, 0
local function push(o) queue[#queue + 1] = o end
local function nameOf(o) local s = o:getSprite(); return s and s:getName() end
local function find(sq, name)
    local l = sq:getObjects()
    for i = l:size() - 1, 0, -1 do local o = l:get(i); if nameOf(o) == name then return o, i end end
end
local function strip(o, sq, i)
    if instanceof(o, "IsoGenerator") then o:setActivated(false); if o:isConnected() then o:setConnected(false) end end
    spill(o)
    note({ x = sq:getX(), y = sq:getY(), z = sq:getZ(), t = clock, gone = { { o = o, i = i, sp = sq:getSpecialObjects():contains(o) } }, added = {} })
    del(sq, o)
end
local function holds(sq) local p = sq:getProperties(); return p:has(F.cutN) or p:has(F.WallN) or p:has(F.WallNW) or p:has(F.DoorWallN) or p:has(F.WindowN), p:has(F.cutW) or p:has(F.WallW) or p:has(F.WallNW) or p:has(F.DoorWallW) or p:has(F.WindowW) end
-- \231\137\134\230\178\146\228\186\134\239\188\140\230\142\155\229\156\168\228\184\138\233\157\162\231\154\132\230\157\177\232\165\191\232\183\159\232\145\151\230\142\137
local function unhang(ix, iy, z)
    for a = 0, 2 do
        local x, y = ix - (a == 1 and 1 or 0), iy - (a == 2 and 1 or 0)
        local sq = grid(x, y, z)
        local l = sq and sq:getObjects()
        for i = l and l:size() - 1 or -1, 0, -1 do
            local o = i < l:size() and l:get(i) or nil
            local pr = o and o:getProperties()
            local h = pr and pr:get("MoveType") == "WallObject" and pr:get("Facing")
            if h then
                local w = (h == "N" or h == "S") and grid(x, h == "N" and y + 1 or y, z) or grid(h == "W" and x + 1 or x, y, z)
                local n, west = false, false
                if w then n, west = holds(w) end
                if not ((h == "N" or h == "S") and n or (h == "W" or h == "E") and west) then strip(o, sq, i) end
            end
        end
    end
end
local function isWall(sq, o) return sq:getWall(true) == o or sq:getWall(false) == o or instanceof(o, "IsoDoor") or instanceof(o, "IsoWindow") or instanceof(o, "IsoCurtain") or instanceof(o, "IsoThumpable") and (o:isDoor() or o:isWall() or o:isWindow()) end
local function breakOne(q)
    local sq = grid(q.x, q.y, q.z)
    if not sq then return end
    local o, i = find(sq, q.n)
    if not o then return end
    who = q.p
    if instanceof(o, "IsoTree") then o:toppleTree(q.p); return end
    if q.op == 2 or isWall(sq, o) or o:isStairsObject() then
        local t = {}
        local m = (instanceof(o, "IsoDoor") or o:isStairsObject()) and 4 or 1
        for d = -m, m do snap(t, q.x + d, q.y, q.z); snap(t, q.x, q.y + d, q.z) end
        local wall = sq:getWall(true) == o or sq:getWall(false) == o
        take(o)
        compare(t)
        if wall then unhang(q.x, q.y, q.z) end
    else strip(o, sq, i) end
end
-- \230\168\147\230\157\191\229\161\140\228\186\134\239\188\154\233\128\153\228\184\128\230\160\188\231\154\132\230\157\177\232\165\191\229\133\168\233\131\168\230\178\146\228\186\134\239\188\140\229\156\176\228\184\138\231\154\132\231\137\169\229\147\129\229\146\140\229\177\141\233\171\148\230\142\137\229\136\176\228\184\139\233\157\162\228\184\128\229\177\164
local function dropSquare(q)
    local sq = grid(q.x, q.y, q.z)
    if not sq then return end
    who = q.p
    local pl = getOnlinePlayers()
    for i = 0, pl:size() - 1 do local p = pl:get(i); if floor(p:getZ()) == q.z and (p:getX() - q.x - 0.5) ^ 2 + (p:getY() - q.y - 0.5) ^ 2 < 4.4 then return end end          -- \230\156\137\228\186\186\231\171\153\232\145\151\231\154\132\230\168\147\230\157\191\228\184\141\229\161\140
    local t = {}
    for d = -1, 1 do snap(t, q.x + d, q.y, q.z); snap(t, q.x, q.y + d, q.z) end
    local l, base = sq:getObjects(), nil
    for i = l:size() - 1, 0, -1 do
        local o = i < l:size() and l:get(i) or nil
        local pr = o and o:getProperties()
        if o and not instanceof(o, "IsoWorldInventoryObject") and pr and not o:isStairsObject() then
            if pr:has(F.solidfloor) then base = o elseif isWall(sq, o) then take(o) else spill(o); del(sq, o) end
        end
    end
    if base then del(sq, base) end
    compare(t)
    local low
    for k = q.z - 1, min(0, q.z - 1), -1 do local s = grid(q.x, q.y, k); if s and s:hasFloor() then low = s; break end end
    if not low then return end
    local w = sq:getWorldObjects()
    for i = w:size() - 1, 0, -1 do local o = w:get(i); local it = o and o:getItem(); if it then sq:transmitRemoveItemFromSquare(o); o:removeFromWorld(); o:removeFromSquare(); it:setWorldItem(nil); low:AddWorldInventoryItem(it, rnd(0.2, 0.8), rnd(0.2, 0.8), 0) end end
    local b = sq:getDeadBodys()
    for i = b:size() - 1, 0, -1 do local d = b:get(i); sq:removeCorpse(d, false); d:setX(low:getX() + 0.5); d:setY(low:getY() + 0.5); d:setZ(low:getZ()); low:addCorpse(d, false) end
end
local breakSafe, dropSafe = guard(_L("\230\139\134\230\157\177\232\165\191", 3993), breakOne), guard(_L("\229\161\140\230\168\147", 2689), dropSquare)
-- { \228\184\173\229\191\131 x, y, \231\162\142\229\161\138\229\164\154\229\191\171, \230\128\142\233\186\188\229\163\158, { { x, y, z, \232\178\188\229\156\150\229\144\141, 1 \230\153\174\233\128\154 / 2 \231\137\134\233\150\128\231\170\151 }, ... } }
function H.ruin(p, a)
    if not may(p) or type(a.l) ~= "table" then return end
    others(p, "shards", a, 70)
    for _, q in pairs(a.l) do if abs(q[1] - p:getX()) < 70 and abs(q[2] - p:getY()) < 70 then push({ fn = breakSafe, p = p, x = q[1], y = q[2], z = q[3], n = q[4], op = q[5] }) end end
end
function H.drop(p, a)
    if not may(p) or type(a.l) ~= "table" then return end
    others(p, "falls", a, 70)
    for _, q in pairs(a.l) do if q[3] > 0 and abs(q[1] - p:getX()) < 70 and abs(q[2] - p:getY()) < 70 then push({ fn = dropSafe, p = p, x = q[1], y = q[2], z = q[3] }) end end
end
function H.repair(p, a)
    if not may(p) then return end
    local keep, n = {}, 0
    for i = #PH.log, 1, -1 do
        local q = PH.log[i]
        if (not a.sec or clock - q.t <= a.sec) and grid(q.x, q.y, q.z) and abs(q.x - p:getX()) < 90 and abs(q.y - p:getY()) < 90 then n = n + #q.gone; putSafe(q) else table.insert(keep, 1, q) end
    end
    PH.log = keep
    reply(p, "repaired", { n = n })
end

-- =====================================================================
-- \230\177\189\232\187\138\239\188\154\232\161\128\233\135\143\232\168\152\229\156\168\230\156\141\229\139\153\229\153\168\239\188\140\230\137\147\231\169\186\228\186\134\230\143\155\230\136\144\230\146\158\230\137\129\231\154\132\230\136\150\232\128\133\231\135\146\231\169\186\231\154\132\232\187\138\230\174\188
-- =====================================================================
local carHp = {}
local BURNT = { Van = "Base.VanBurnt", PickUpVan = "Base.PickUpVanBurnt", PickUpTruck = "Base.PickupBurnt", SUV = "Base.SUVBurnt", OffRoad = "Base.OffRoadBurnt", SmallCar02 = "Base.SmallCar02Burnt", CarSmall02 = "Base.SmallCar02Burnt", CarSmall = "Base.SmallCarBurnt", SmallCar = "Base.SmallCarBurnt",
    SportsCar = "Base.SportsCarBurnt", CarLuxury = "Base.LuxuryCarBurnt", ModernCar02 = "Base.ModernCar02Burnt", ModernCar = "Base.ModernCarBurnt", Taxi = "Base.TaxiBurnt", Ambulance = "Base.AmbulanceBurnt", StepVan = "Base.VanBurnt", RaceCar = "Base.RaceCarBurnt", CarLights = "Base.NormalCarBurntPolice" }
local function burntOf(v)
    local n = v:getScriptName():gsub("^.*%.", "")
    local best, len = "Base.CarNormalBurnt", 0
    for k, b in pairs(BURNT) do if #k > len and n:sub(1, #k) == k then best, len = b, #k end end
    return best
end
local function carById(id) local it = getCell():getVehicles():iterator(); while it:hasNext() do local v = it:next(); if v and v:getId() == id then return v end end end
local function reshell(v, name)
    local x, y, z, sq = v:getX(), v:getY(), v:getZ(), v:getSquare()
    if not sq then return end
    for i = 0, v:getPartCount() - 1 do
        local c = v:getPartByIndex(i):getItemContainer()
        if c then local l = c:getItems(); for k = l:size() - 1, 0, -1 do local it = l:get(k); c:Remove(it); sq:AddWorldInventoryItem(it, rnd(0.1, 0.9), rnd(0.1, 0.9), 0) end end
    end
    local ax, ay, az, h, s, b = v:getAngleX(), v:getAngleY(), v:getAngleZ(), v:getColorHue(), v:getColorSaturation(), v:getColorValue()
    v:permanentlyRemove()
    local w = addVehicleDebug(name, IsoDirections.N, nil, sq)
    if not w then return end
    w:setX(x); w:setY(y); w:setZ(z); w:setAngles(ax, ay, az)
    if name:find("Smashed", 1, true) then w:setColorHSV(h, s, b); w:transmitColorHSV() end
end
function H.car(p, a)
    if not may(p) then return end
    local v = carById(a.id)
    if not v or not v:getSquare() or v:getDriver() or p:getInventory():haveThisKeyId(v:getKeyId()) then return end
    local dmg, lv = min(tonumber(a.d) or 0, 1000000), tonumber(a.lv) or 3
    local full = v:isBurnt() and 34 or 24 + v:getMass() / 45
    local hp = (carHp[a.id] or full) - dmg
    carHp[a.id] = hp
    for _ = 1, min(12, 2 + floor(dmg / 8)) do local q = v:getPartByIndex(ZombRand(v:getPartCount())); if q and q:getCondition() > 0 then q:setCondition(max(0, floor(q:getCondition() - dmg * rnd(1, 3)))); v:transmitPartCondition(q) end end
    if hp > 0 then return end
    carHp[a.id] = nil
    local x, y, z = v:getX(), v:getY(), v:getZ()
    if v:isBurnt() then
        local sq = v:getSquare()
        for _, n in ipairs({ "Base.ScrapMetal", "Base.ScrapMetal", "Base.SheetMetal", "Base.MetalPipe" }) do local it = instanceItem(n); if it then sq:AddWorldInventoryItem(it, rnd(0.1, 0.9), rnd(0.1, 0.9), 0) end end
        v:permanentlyRemove(); everyone("car", { x = x, y = y, z = z, k = 1 })
    elseif lv >= 6 or v:isSmashed() then everyone("car", { x = x, y = y, z = z, k = 3 }); reshell(v, burntOf(v))
    else
        local ang = v:getAngleY() * math.pi / 180
        local dx, dy = (a.x or x) - x, (a.y or y) - y
        local f, s = dx * math.sin(ang) + dy * math.cos(ang), dx * math.cos(ang) - dy * math.sin(ang)
        local name = v:getScriptName() .. "Smashed" .. (abs(f) > abs(s) and (f > 0 and "Front" or "Rear") or (s > 0 and "Left" or "Right"))
        everyone("car", { x = x, y = y, z = z, k = 2 })
        if getScriptManager():getVehicle(name) then reshell(v, name) end
    end
end

-- =====================================================================
-- \232\186\171\233\171\148\239\188\154\230\178\187\231\153\130\227\128\129\232\173\183\233\171\148\227\128\129\229\143\151\229\130\183\227\128\129\229\177\172\230\128\167\229\138\160\230\136\144
-- =====================================================================
local ALLBITS = 2 ^ 52 - 1
local function syncBody(p) local l = p:getBodyDamage():getBodyParts(); for i = 0, l:size() - 1 do pcall(syncBodyPart, l:get(i), ALLBITS) end end
local function heal(p, n, cure)
    local bd = p:getBodyDamage()
    if p:isDead() then return end
    addHealth(bd, n)
    local l = bd:getBodyParts()
    if cure >= 1 then
        for i = 0, l:size() - 1 do
            local b = l:get(i)
            if b:bleeding() then b:setBleedingTime(0); b:setBleeding(false) end
            if cure >= 2 then
                if b:haveGlass() then b:setHaveGlass(false) end
                if b:haveBullet() then b:setHaveBullet(false, 0) end
                if b:getFractureTime() > 0 then b:setFractureTime(0) end
                if b:deepWounded() then b:setDeepWounded(false); b:setDeepWoundTime(0) end
                if b:isInfectedWound() then b:setInfectedWound(false); b:setWoundInfectionLevel(0) end
            end
        end
        if cure >= 3 then ES.cureVirus(p); bd:RestoreToFullHealth() end
        syncBody(p)
    end
end
function H.heal(p, a) if may(p) then heal(p, min(100, tonumber(a.n) or 0), tonumber(a.c) or 0) end end
function H.team(p, a)
    if not may(p) then return end
    local l = getOnlinePlayers()
    for i = 0, l:size() - 1 do local q = l:get(i); if q ~= p and q:DistTo(p) <= min(30, tonumber(a.r) or 6) then heal(q, min(100, tonumber(a.n) or 0), 1); reply(q, "healed", { n = a.n }) end end
end
local safe = {}
function H.safe(p, a) if may(p) then safe[p] = max(safe[p] or 0, clock + min(30, tonumber(a.s) or 1)); p:setAvoidDamage(true) end end
-- \232\151\165\229\138\145\227\128\129\229\141\183\232\187\184\229\143\141\229\153\172\239\188\154\228\187\187\228\189\149\231\142\169\229\174\182\233\131\189\230\156\131\229\143\151\229\130\183
function H.wound(p, a)
    local s = max(1, min(3, floor(tonumber(a.sev) or 1)))
    who = p
    local ok, names = pcall(WD.hurt, p, s, a.how == "scroll" and "scroll" or "drink")
    if not ok then print(_L("[\232\182\133\232\131\189\229\138\155] \230\156\141\229\139\153\229\153\168 \229\143\151\229\130\183 \229\135\186\233\140\175: ", 3994) .. tostring(names)); names = {} end
    syncBody(p)
    reply(p, "wounded", { names = names, sev = s })
end
function H.die(p) p:setAvoidDamage(false); p:setGodMod(false); p:getBodyDamage():setOverallBodyHealth(0); p:setHealth(0) end
-- \232\162\171\229\139\149\229\146\140\232\151\165\229\138\145\231\154\132\229\177\172\230\128\167\239\188\154\229\174\162\230\136\182\231\171\175\231\174\151\229\165\189\231\184\189\230\149\184\231\153\188\233\129\142\228\190\134\239\188\140\229\156\168\233\128\153\232\163\161\231\148\159\230\149\136
local sums, last = {}, {}
function H.sum(p, a) sums[p] = may(p) and a or nil; if not sums[p] then last[p] = nil end end
local function damp(st, o, id, cut)
    local v = st:get(CharacterStat[id])
    if o[id] and cut > 0 and v > o[id] then v = o[id] + (v - o[id]) * (1 - min(1, cut)); st:set(CharacterStat[id], v) end
    o[id] = v
end
local function bodyTick(p, s, dt)
    local bd, st = p:getBodyDamage(), p:getStats()
    local o = last[p]
    if not o then o = { hp = bd:getOverallBodyHealth(), slow = 0, carry = 0 }; last[p] = o end
    local hp = bd:getOverallBodyHealth()
    if hp < o.hp - 0.05 then
        local k = clock < (safe[p] or 0) and 1 or min(0.95, tonumber(s.guard) or 0)
        if k > 0 then addHealth(bd, (o.hp - hp) * k); hp = bd:getOverallBodyHealth() end
    end
    if (s.regen or 0) > 0 and hp < 100 then addHealth(bd, min(20, s.regen) * dt); hp = bd:getOverallBodyHealth() end
    o.hp = hp
    if s.notire then if st:get(CharacterStat.ENDURANCE) < 1 then st:set(CharacterStat.ENDURANCE, 1) end
    else
        local e = st:get(CharacterStat.ENDURANCE)
        if o.e then
            if e < o.e and (s.stamina or 0) > 0 then e = o.e + (e - o.e) * (1 - min(1, s.stamina)); st:set(CharacterStat.ENDURANCE, e)
            elseif e > o.e and (s.endreg or 0) > 0 then e = min(1, e + (e - o.e) * s.endreg); st:set(CharacterStat.ENDURANCE, e) end
        end
        o.e = e
    end
    if s.nofood then st:set(CharacterStat.HUNGER, 0); st:set(CharacterStat.THIRST, 0) else damp(st, o, "HUNGER", s.hunger or 0); damp(st, o, "THIRST", s.thirst or 0) end
    if s.nosleep then st:set(CharacterStat.FATIGUE, 0) else damp(st, o, "FATIGUE", s.fatigue or 0) end
    damp(st, o, "STRESS", s.stress or 0); damp(st, o, "PANIC", s.panic or 0); damp(st, o, "PAIN", s.pain or 0); damp(st, o, "BOREDOM", s.mood or 0); damp(st, o, "UNHAPPINESS", s.mood or 0)
    if clock < o.slow then return end
    o.slow = clock + 1
    local l, w, ch = bd:getBodyParts(), (s.wound or 0) * 0.02, false
    if s.nobleed or s.noinfect or s.nobreak or w > 0 then
        for i = 0, l:size() - 1 do
            local b = l:get(i)
            if s.nobleed and b:bleeding() then b:setBleedingTime(0); b:setBleeding(false); ch = true end
            if s.noinfect and b:isInfectedWound() then b:setInfectedWound(false); b:setWoundInfectionLevel(0); ch = true end
            if s.nobreak and b:getFractureTime() > 0 then b:setFractureTime(0); ch = true end
            if w > 0 and b:HasInjury() then
                for _, k in ipairs({ "Scratch", "Cut", "Bite", "DeepWound", "Burn", "Fracture" }) do local g = b["get" .. k .. "Time"](b); if g > 0 then b["set" .. k .. "Time"](b, max(0, g - w * 10)) end end
            end
        end
    end
    if ch then syncBody(p) end
    if s.novirus and (bd:isInfected() or st:get(CharacterStat.ZOMBIE_INFECTION) > 0) then ES.cureVirus(p) end
    if s.nopoison then st:set(CharacterStat.POISON, 0); st:set(CharacterStat.FOOD_SICKNESS, 0) end
    if s.god then heal(p, 100, 3); st:set(CharacterStat.SICKNESS, 0); st:set(CharacterStat.DISCOMFORT, 0); st:set(CharacterStat.INTOXICATION, 0); st:set(CharacterStat.WETNESS, 0) end
    if s.cold then if bd:isHasACold() then bd:setHasACold(false) end; bd:setCatchACold(0); if st:get(CharacterStat.TEMPERATURE) < 36.6 then st:set(CharacterStat.TEMPERATURE, 36.8) end end
    if s.heat and st:get(CharacterStat.TEMPERATURE) > 37.4 then st:set(CharacterStat.TEMPERATURE, 37.1) end
    local want = floor((s.carry or 0) / max(0.2, p:getWeightMod() * p:getMaxWeightDelta()) + 0.5)
    if want ~= o.carry then p:setMaxWeightBase(p:getMaxWeightBase() - o.carry + want); o.carry = want end
end
local bodySafe = guard(_L("\232\186\171\233\171\148", 3995), bodyTick)

-- =====================================================================
-- \230\138\128\232\131\189\230\137\147\229\136\176\229\133\182\228\187\150\231\142\169\229\174\182\239\188\154\232\161\128\229\156\168\233\128\153\232\163\161\230\137\163\239\188\155\229\128\146\229\156\176\227\128\129\230\142\168\233\150\139\227\128\129\229\174\154\228\189\143\229\145\138\232\168\180\230\140\168\230\137\147\231\154\132\228\186\186\239\188\140\231\148\177\228\187\150\232\135\170\229\183\177\231\154\132\233\155\187\232\133\166\228\190\134\229\129\154
-- =====================================================================
local MANHP = 42                                                      -- \229\130\183\229\174\179 1.0 \230\137\163 42 \233\187\158\232\161\128\239\188\140\229\146\140\230\137\147\230\149\181\229\176\141\231\154\132\228\186\186\228\184\128\230\168\163
local function online(p) local l = getOnlinePlayers(); for i = 0, l:size() - 1 do if l:get(i) == p then return true end end return false end
local function cutHealth(bd, n)
    local l, all, W = bd:getBodyParts(), 0, {}
    for i = 0, l:size() - 1 do W[i] = l:get(i):getHealth() > 0 and BPT.getDamageModifyer(i) or 0; all = all + W[i] end
    if all <= 0 then return end
    for i = 0, l:size() - 1 do if W[i] > 0 then local b = l:get(i); b:SetHealth(max(0, b:getHealth() - n / all)) end end
    bd:calculateOverallHealth()
end
local function noPvp(q)
    if ModData.getOrCreate("EsperSrv").noPvp or getServerOptions():getBoolean("PVP") == false then return true end
    return q ~= nil and NonPvpZone ~= nil and NonPvpZone.getNonPvpZone(floor(q:getX()), floor(q:getY())) ~= nil
end
-- \230\137\147\228\184\141\229\130\183\231\154\132\239\188\154\228\184\138\229\184\157\230\168\161\229\188\143\227\128\129\232\173\183\231\189\169\232\163\161\227\128\129\231\179\187\231\181\177\231\180\154
local function tough(q) return q:isGodMod() or clock < (safe[q] or 0) or sums[q] ~= nil and (sums[q].god == true or sums[q].sys == true) end
local synced = {}
function H.pv(p, a)
    if not may(p) or type(a.l) ~= "table" then return end
    for _, r in pairs(a.l) do
        local q = getPlayerByOnlineID(tonumber(r.id) or -1)
        if q and q ~= p and not q:isDead() and q:DistTo(p) < 80 then
            if noPvp(q) then reply(p, "pvno", { id = r.id, off = true })
            elseif tough(q) then reply(p, "pvno", { id = r.id })
            else
                local o = { h = r.h, k = r.k, f = r.f, dn = r.dn, px = r.px, py = r.py, tx = r.tx, ty = r.ty }
                local d = max(0, min(100000, tonumber(r.d) or 0)) * MANHP
                if d > 0 then
                    o.d = d * (1 - min(0.95, sums[q] and tonumber(sums[q].guard) or 0))                 -- \228\187\150\232\135\170\229\183\177\231\154\132\230\184\155\229\130\183
                    local bd = q:getBodyDamage()
                    q:setAttackedBy(p)
                    if bd:getOverallBodyHealth() - o.d <= 0.5 then H.die(q); reply(p, "pvkill", { name = q:getUsername() })
                    else
                        cutHealth(bd, o.d)
                        if last[q] then last[q].hp = bd:getOverallBodyHealth() end                 -- \230\184\155\229\130\183\229\183\178\231\182\147\231\174\151\233\129\142\228\186\134\239\188\140bodyTick \228\184\141\232\166\129\229\134\141\231\174\151\228\184\128\230\172\161
                        if clock - (synced[q] or -9) > 0.25 then synced[q] = clock; syncBody(q) end
                    end
                end
                reply(q, "pv", o)
                if type(r.s) == "table" then others(p, "pst", { who = r.id, s = r.s }, 90) end
            end
        end
    end
end
-- \230\153\130\233\150\147\229\129\156\228\189\143\239\188\154\229\144\140\228\184\128\230\153\130\233\150\147\229\143\170\230\156\137\228\184\128\229\128\139\228\186\186\232\131\189\229\129\156\227\128\130\229\129\156\230\153\130\233\150\147\231\154\132\228\186\186\230\175\143\231\167\146\229\160\177\228\184\128\230\172\161\229\185\179\229\174\137\239\188\140\230\142\137\231\183\154\227\128\129\230\173\187\228\186\134\229\176\177\230\148\190\233\150\139\229\164\167\229\174\182
local halt = nil
local function sysIds() local r, l = {}, getOnlinePlayers(); for i = 0, l:size() - 1 do local q = l:get(i); if sums[q] and sums[q].sys then r[#r + 1] = q:getOnlineID() end end return r end
local function tellHalt() others(halt.p, "world", { on = true, who = halt.p:getOnlineID(), free = sysIds() }); reply(halt.p, "world", { mine = true, free = sysIds() }) end
function H.world(p, a)
    if not may(p) then return end
    if not a.on then if halt and halt.p == p then halt = nil; others(p, "world", {}) end return end
    if halt and halt.p ~= p then if a.sec then reply(p, "world", { deny = true }) end return end
    local sec = a.sec and min(1000000, tonumber(a.sec) or 1)
    if halt then halt.beat = clock; if sec then halt.till = clock + sec + 0.5 end return end
    if not sec then return end
    if noPvp() then reply(p, "world", { mine = true, all = true }); return end                 -- \233\151\156\230\142\137\228\186\134\239\188\154\229\143\170\229\129\156\228\187\150\232\135\170\229\183\177\233\130\163\233\130\138\231\154\132\230\174\173\229\177\141\239\188\140\229\133\182\228\187\150\231\142\169\229\174\182\231\133\167\232\181\176
    halt = { p = p, till = clock + sec + 0.5, beat = clock, next = clock + 1, tod = min(23.95, getGameTime():getTimeOfDay()) }          -- \229\164\170\233\157\160\232\191\145\233\155\182\233\187\158\231\154\132\232\169\177\239\188\140\230\175\143\228\184\128\232\188\170\233\131\189\230\156\131\232\183\168\233\129\142\233\155\182\233\187\158\239\188\140\230\151\165\230\156\159\228\184\128\231\155\180\229\190\128\229\190\140\232\183\179
    tellHalt()
end
local function haltTick()
    if not halt then return end
    if clock > halt.till or clock - halt.beat > 4 or not online(halt.p) or halt.p:isDead() then local p = halt.p; halt = nil; others(p, "world", {}); return end
    if clock >= halt.next then halt.next = clock + 1; tellHalt() end
    getGameTime():setTimeOfDay(halt.tod)
end
local haltSafe = guard(_L("\230\153\130\233\150\147\229\129\156\230\173\162", 3597), haltTick)
-- \231\182\147\233\169\151
local xpBusy = false
function H.xp(p, a)
    if not may(p) then return end
    for _, q in pairs(a.l or {}) do
        local k = Perks[q[1]]
        if k then xpBusy = true; addXp(p, k, max(0, min(400000, tonumber(q[2]) or 0))); xpBusy = false end
    end
end
local function onXp(p, k, n)
    local s = p and sums[p]
    if xpBusy or not s or (s.xp or 0) <= 0 or not n or n <= 0 then return end
    xpBusy = true; pcall(addXp, p, k, n * min(5, s.xp)); xpBusy = false
end
Events.AddXP.Add(onXp)

-- =====================================================================
-- \231\137\169\229\147\129
-- =====================================================================
-- { { \233\161\158\229\158\139, \229\185\190\229\128\139, { modData }, \229\144\141\229\173\151 }, ... }
function H.give(p, a)
    if not may(p) then return end
    local inv, n = p:getInventory(), 0
    for _, q in pairs(a.l or {}) do
        local grade = tostring(q[1]):find("EsperPotion", 1, true) or tostring(q[1]):find("EsperScroll", 1, true)
        if boss(p) or not grade and not (type(q[3]) == "table" and q[3].esw) then
            for _ = 1, min(boss(p) and 500 or 40, tonumber(q[2]) or 1) do
                local it = instanceItem(q[1])
                if it then
                    if type(q[3]) == "table" then for k, v in pairs(q[3]) do it:getModData()[k] = v end end
                    if q[4] then it:setName(q[4]); if q[5] then it:setCustomName(true) end end
                    inv:AddItem(it); sendAddItemToContainer(inv, it); n = n + 1
                end
            end
        end
    end
    reply(p, "given", { n = n })
end
-- \230\156\141\228\184\187\230\138\138\229\141\183\232\187\184\227\128\129\232\151\165\229\138\145\231\155\180\230\142\165\230\148\190\233\128\178\229\136\165\228\186\186\231\154\132\232\131\140\229\140\133
function H.gift(p, a)
    if not boss(p) then return end
    local l, who, n, to = getOnlinePlayers(), {}, 0, tonumber(a.to)
    for i = 0, l:size() - 1 do local q = l:get(i); if q ~= p and not q:isDead() and (a.to == "all" or q:getOnlineID() == to) then who[#who + 1] = q end end
    for _, q in ipairs(who) do
        local inv, c, name = q:getInventory(), 0, nil
        for _, r in pairs(a.l or {}) do
            if tostring(r[1]):find("^Base%.Esper") then
                for _ = 1, min(50, tonumber(r[2]) or 1) do
                    local it = instanceItem(r[1])
                    if it then
                        if type(r[3]) == "table" then for k, v in pairs(r[3]) do it:getModData()[k] = v end end
                        if r[4] then it:setName(r[4]) end
                        inv:AddItem(it); sendAddItemToContainer(inv, it); c = c + 1; name = name or r[1]
                    end
                end
            end
        end
        if c > 0 then reply(q, "gift", { n = c, id = name }) end
        n = n + c
    end
    reply(p, "gave", { n = n, who = #who, name = who[1] and who[1]:getUsername() })
end
-- \230\137\139\232\163\161\231\154\132\230\167\141\239\188\154\231\132\161\233\153\144\229\173\144\229\189\136\227\128\129\231\156\129\229\173\144\229\189\136
function H.ammo(p, a)
    local w = p:getPrimaryHandItem()
    if not may(p) or not w or not instanceof(w, "HandWeapon") or not w:isRanged() then return end
    w:setCurrentAmmoCount(max(0, min(w:getMaxAmmo(), tonumber(a.n) or 0)))
    if a.c and w:haveChamber() then w:setRoundChambered(true) end
    if w:isJammed() then w:setJammed(false) end
    syncHandWeaponFields(p, w)
end
function H.fix(p, a)
    if not may(p) then return end
    local n = 0
    local function one(it) if it and it:getConditionMax() > 0 and it:getCondition() < it:getConditionMax() then it:setCondition(it:getConditionMax()); n = n + 1; pcall(sendItemStats, it) end end
    one(p:getPrimaryHandItem()); one(p:getSecondaryHandItem())
    local wn = p:getWornItems()
    for i = 0, wn:size() - 1 do one(wn:getItemByIndex(i)) end
    reply(p, "fixed", { n = n })
end

-- =====================================================================
-- \229\143\170\230\152\175\232\189\137\229\145\138\229\136\165\228\186\186\239\188\154\230\148\190\228\186\134\228\187\128\233\186\188\230\138\128\232\131\189\227\128\129\230\137\147\229\136\176\228\186\134\230\173\184\229\136\165\228\186\186\231\174\151\231\154\132\230\174\173\229\177\141
-- =====================================================================
-- \229\150\157\230\142\137\231\154\132\232\151\165\227\128\129\232\174\128\233\129\142\231\154\132\229\141\183\232\187\184\239\188\140\229\190\158\232\131\140\229\140\133\232\163\161\230\139\191\232\181\176
function H.use(p, a)
    local it = p:getInventory():getItemWithIDRecursiv(tonumber(a.id) or -1)
    if not it or not it:getFullType():find("^Base%.Esper") then return end
    used[p:getUsername()] = true
    local box = it:getContainer() or p:getInventory()
    box:DoRemoveItem(it); sendRemoveItemFromContainer(box, it)
end
function H.cast(p, a) if may(p) then a.who = p:getOnlineID(); others(p, "cast", a, 80) end end
function H.hurt(p, a) if may(p) then others(p, "hurt", a, 120) end end
-- \230\156\141\228\184\187\231\154\132\232\168\173\231\189\174\239\188\136\230\142\137\232\144\189\233\150\139\233\151\156\227\128\129\230\166\130\231\142\135\239\188\137\229\173\152\229\156\168\230\156\141\229\139\153\229\153\168
function H.conf(p, a) if boss(p) then local g = ModData.getOrCreate("EsperSrv"); for _, k in ipairs({ "noPotion", "scrOn", "potAll", "awkAll", "washF", "potLuck", "scrLuck", "noPvp" }) do g[k] = a[k] end end end
function H.hello(p) reply(p, "hello", { boss = boss(p) }) end
function H.time(p, a) if boss(p) then getGameTime():setTimeOfDay(max(0, min(23.99, tonumber(a.h) or 12))) end end

-- =====================================================================
-- \233\135\142\229\164\150\230\142\137\232\144\189\239\188\154\232\151\165\229\138\145\229\146\140\229\150\174\230\169\159\228\184\128\230\168\163\239\188\140\229\143\170\230\156\137 F \231\180\154\227\128\130\229\141\183\232\187\184\233\187\152\232\170\141\230\178\146\230\156\137\239\188\140\229\143\170\230\156\137\230\156\141\228\184\187\231\148\168\228\191\174\230\148\185\229\153\168\231\181\166\239\188\136\228\187\150\229\143\175\228\187\165\229\156\168\232\168\173\231\189\174\232\163\161\230\137\147\233\150\139\239\188\137
-- =====================================================================
local PT, SC = {}, {}
do
local ROOM = { pharmacy = 0.008, pharmacystorage = 0.011, medical = 0.0072, medicalstorage = 0.011, medicaloffice = 0.0064, oldmedical = 0.0064, hospitalroom = 0.0048, hospitalstorage = 0.01, hospitalhallway = 0.0032, morgue = 0.0056, laboratory = 0.014,
    dentist = 0.004, dentiststorage = 0.0048, armystorage = 0.0072, armysurplus = 0.004, armytent = 0.0048, oldarmy = 0.0056, policestorage = 0.004, policegunstorage = 0.0032, druglab = 0.013, drugshack = 0.01 }
local BOX = { medicine = 0.003, militarylocker = 0.003, militarycrate = 0.003, swatlocker = 0.0024, locker = 0.00045, crate = 0.0003 }
-- \230\174\173\229\177\141\232\186\171\228\184\138\239\188\154\233\134\171\231\148\159\227\128\129\232\173\183\229\163\171\227\128\129\232\151\165\229\138\145\229\184\171\227\128\129\233\152\178\232\173\183\230\156\141\227\128\129\232\187\141\228\186\186\232\186\171\228\184\138\230\155\180\229\174\185\230\152\147\230\156\137
local MEDIC = { "doctor", "nurse", "pharmac", "hospital", "hazmat", "army", "scient", "surgeon", "paramedic", "ambulance" }
function PT.odds(room, kind)
    room, kind = tostring(room or ""):lower(), tostring(kind or ""):lower()
    if room == "zombie" then
        for _, k in ipairs(MEDIC) do if kind:find(k, 1, true) then return 0.003 end end
        return 0.0002
    end
    return max(ROOM[room] or 0, BOX[kind] or 0, 0.0003)
end
end
do
local ROOM = { library = 0.0048, universitylibrary = 0.0064, policelibrary = 0.004, bookstore = 0.004, church = 0.0096, officechurch = 0.0096, pawnshop = 0.004, pawnshopstorage = 0.0056, laboratory = 0.0056, schoollab = 0.004, morgue = 0.0048, coroneroffice = 0.0048,
    artstore = 0.0024, theatre = 0.0024, theatrestorage = 0.004, comicstore = 0.0024, comicstorage = 0.0032, musicschool = 0.0016, classroom = 0.00096, secondaryclassroom = 0.00096, elementaryclassroom = 0.00064, judgematthassset = 0.0064, mayorwestpointoffice = 0.0064,
    hoarderbedroom = 0.0024, hoarderoffice = 0.0024, policearchive = 0.004, attic = 0.004, giftstore = 0.0012, armystorage = 0.0032, armytent = 0.0024, oldarmy = 0.004 }
function SC.odds(room, kind)
    room, kind = tostring(room or ""):lower(), tostring(kind or ""):lower()
    if room == "zombie" then
        for _, k in ipairs({ "priest", "nun", "monk", "wizard", "scient", "professor", "librar" }) do if kind:find(k, 1, true) then return 0.0025 end end
        return 0.00015
    end
    if ROOM[room] then return ROOM[room] end
    if kind == "shelves" or kind == "bookshelf" then return 0.0006 end
    return 0.0002
end
end
local KEYS = { "F", "E", "D", "C", "B", "A", "S", "N", "L", "G" }
local NAME = { _L("F \231\180\154", 3996), _L("E \231\180\154", 3997), _L("D \231\180\154", 3998), _L("C \231\180\154", 3999), _L("B \231\180\154", 4000), _L("A \231\180\154", 4001), _L("S \231\180\154", 4002), _L("\233\157\158\229\135\161\231\180\154", 2661), _L("\229\130\179\232\170\170\231\180\154", 2662), _L("\231\165\158\231\180\154", 2663) }
local MARK = { "-", "", "+" }
local ODDS = { 34, 26, 18, 11, 6.2, 3, 1.4, 0.7, 0.35, 0.15 }
local function pick() local all = 0; for t = 1, 10 do all = all + ODDS[t] end; local r = random(0, all); for t = 1, 10 do if r < ODDS[t] then return t end r = r - ODDS[t] end return 1 end
-- \229\144\141\229\173\151\230\140\137\230\156\141\229\139\153\229\153\168\231\154\132\232\170\158\232\168\128\232\181\183\239\188\140\231\142\169\229\174\182\230\137\147\233\150\139\232\131\140\229\140\133\230\153\130\229\134\141\230\143\155\230\136\144\232\135\170\229\183\177\231\154\132\232\170\158\232\168\128
local EX = { [8] = "EX", [9] = "Legendary", [10] = "Divine" }
local function nameOf(t, s, what) if EndLang.en then return (EX[t] or KEYS[t]) .. (s and MARK[s] or "") .. " Rank " .. EndLang.plain(what) end return EndLang.plain((s and (t >= 8 and NAME[t] .. MARK[s] or KEYS[t] .. MARK[s] .. _L(" \231\180\154", 254)) or NAME[t]) .. what) end
local function drop(box, id, name, s) local it = instanceItem(id); if not it then return end if s then it:getModData().espS = s end it:setName(name); box:AddItem(it) end
local onFill = guard(_L("\230\142\137\232\144\189", 4003), function(room, kind, box)
    if not instanceof(box, "ItemContainer") then return end
    local g = ModData.getOrCreate("EsperSrv")
    if not g.noPotion and random(0, 1) < PT.odds(room, kind) * (g.potLuck or 1) then
        local t, r = g.potAll and pick() or 1, ZombRand(100)
        local s = r < 45 and 1 or r < 85 and 2 or 3
        drop(box, "Base.EsperPotion" .. KEYS[t], nameOf(t, s, _L("\229\188\183\229\140\150\232\151\165\229\138\145", 5903)), s)
    end
    if g.scrOn and random(0, 1) < SC.odds(room, kind) * (g.scrLuck or 1) then
        local k = ZombRand(2) == 0 and "A" or "W"
        local t = (k == "A" and not g.awkAll or k == "W" and g.washF) and 1 or pick()
        drop(box, "Base.EsperScroll" .. k .. KEYS[t], nameOf(t, nil, k == "A" and _L("\232\166\186\233\134\146\229\141\183\232\187\184", 3718) or _L("\230\184\133\230\180\151\229\141\183\232\187\184", 3719)))
    end
end)
Events.OnFillContainer.Add(onFill)

-- =====================================================================
-- \230\175\143\228\184\128\232\188\170
-- =====================================================================
local lastMs = getTimestampMs()
local function onTick()
    local now = getTimestampMs()
    local dt = min(0.5, max(0, (now - lastMs) / 1000))
    lastMs = now
    clock = clock + dt
    local n = #queue
    if qi < n then
        while qi < n and getTimestampMs() - now < 14 do qi = qi + 1; local q = queue[qi]; queue[qi] = false; q.fn(q) end
        if qi >= #queue then queue, qi = {}, 0 end
    end
    for p, t in pairs(safe) do if clock >= t then safe[p] = nil; if not p:isGodMod() then p:setAvoidDamage(false) end end end
    for p, s in pairs(sums) do if p:isDead() or not p:getCurrentSquare() then sums[p], last[p] = nil, nil else bodySafe(p, s, dt) end end
    haltSafe()
end
Events.OnTick.Add(onTick)
local function onCommand(m, cmd, p, a)
    if m ~= M or not p then return end
    local fn = H[cmd]
    if not fn then return end
    local ok, e = pcall(fn, p, a or {})
    if not ok then print(_L("[\232\182\133\232\131\189\229\138\155] \230\156\141\229\139\153\229\153\168 ", 3992) .. tostring(cmd) .. _L(" \229\135\186\233\140\175: ", 12) .. tostring(e)) end
end
Events.OnClientCommand.Add(onCommand)
-- \233\135\141\230\150\176\232\188\137\229\133\165\232\133\179\230\156\172\230\153\130\231\148\168
function ESPSRV_OFF() Events.OnTick.Remove(onTick); Events.OnClientCommand.Remove(onCommand); Events.AddXP.Remove(onXp); Events.OnFillContainer.Remove(onFill) end
print(_L("[\232\182\133\232\131\189\229\138\155] \230\156\141\229\139\153\229\153\168\233\131\168\229\136\134\229\183\178\232\188\137\229\133\165", 4004))
