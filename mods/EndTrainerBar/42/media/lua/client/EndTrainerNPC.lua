-- =====================================================================
--  \231\156\159\228\186\186 NPC\239\188\154\232\186\171\233\171\148\227\128\129\232\163\157\229\130\153\227\128\129\229\173\152\230\170\148\227\128\129\233\169\133\229\139\149   Project Zomboid B42 -- \229\131\133\229\150\174\230\169\159
--
--  \228\187\165\229\137\141\231\154\132\232\183\159\231\143\173\230\152\175\227\128\140\230\180\151\228\185\190\230\183\168\231\154\132\230\174\173\229\177\141\227\128\141\227\128\130\231\143\190\229\156\168\230\175\143\229\128\139 NPC \233\131\189\230\152\175\231\156\159\230\173\163\231\154\132 IsoPlayer\239\188\140\229\146\140\228\184\187\232\167\146\230\152\175\229\144\140\228\184\128\231\168\174\232\167\146\232\137\178\239\188\154
--  \231\156\159\232\161\163\230\156\141\239\188\136\232\131\189\231\169\191\232\131\189\232\132\171\239\188\137\227\128\129\231\156\159\232\131\140\229\140\133\227\128\129\231\156\159\230\138\128\232\131\189\227\128\129\231\156\159\229\130\183\229\143\163\239\188\155\232\181\176\232\183\175\227\128\129\230\137\147\233\172\165\227\128\129\233\150\139\230\167\141\227\128\129\230\143\155\229\189\136\227\128\129\229\144\131\233\163\175\227\128\129\229\140\133\231\180\174\239\188\140
--  \231\148\168\231\154\132\233\131\189\230\152\175\228\184\187\232\167\146\231\154\132\229\139\149\228\189\156\229\146\140\228\184\187\232\167\146\231\154\132\232\166\143\229\137\135\239\188\140\230\174\173\229\177\141\228\185\159\230\156\131\229\131\143\230\148\187\230\147\138\228\184\187\232\167\146\228\184\128\230\168\163\230\148\187\230\147\138\228\187\150\229\128\145\227\128\130
--
--  \233\129\138\230\136\178\229\150\174\230\169\159\229\143\170\231\133\167\231\174\161\228\184\128\229\128\139\231\142\169\229\174\182\239\188\140\229\133\182\233\164\152\231\154\132\228\186\139\231\148\177\233\128\153\232\163\161\232\163\156\228\184\138\239\188\154
--    \230\155\180\230\150\176  \230\175\143\229\185\128\232\135\170\229\183\177\232\170\191\231\148\168 preupdate / update / postupdate\239\188\136\232\166\139 driveOne\239\188\137
--    \231\149\171\233\157\162  \233\129\138\230\136\178\229\143\170\231\149\171\228\184\187\232\167\146\239\188\140NPC \229\156\168 RenderOpaqueObjectsInWorld \232\163\161\232\163\156\231\149\171
--    \233\141\181\231\155\164  \230\150\176\232\167\146\232\137\178\233\187\152\232\170\141\232\129\189\233\141\181\231\155\164\231\154\132\239\188\140\229\137\181\229\187\186\229\190\140\232\166\129\230\138\138\232\188\184\229\133\165\231\181\132\228\187\182\230\145\152\230\142\137\239\188\136freeInput\239\188\137
--    \229\135\186\230\137\139  \230\148\187\230\147\138\231\181\144\231\174\151\233\130\163\228\184\128\229\136\187\232\135\168\230\153\130\230\138\138 0 \232\153\159\231\142\169\229\174\182\230\143\155\230\136\144 NPC\239\188\140\229\174\140\228\186\134\233\166\172\228\184\138\230\143\155\229\155\158\228\190\134
--    \229\173\152\230\170\148  \230\175\143\229\128\139 NPC \229\150\174\231\141\168\229\173\152\230\136\144 et_npc_\231\183\168\232\153\159.bin\239\188\136\231\148\168\233\129\138\230\136\178\232\135\170\229\183\177\229\173\152\228\184\187\232\167\146\231\154\132\229\135\189\230\149\184\239\188\137
--
--  \232\161\140\231\130\186\229\156\168 EndTrainerNPCBrain\239\188\140\233\160\129\233\157\162\229\146\140\229\143\179\233\141\181\232\143\156\229\150\174\229\156\168 EndTrainerNPCUI\227\128\130
-- =====================================================================
local ET = EndTrainer
if not ET or not ET.util then return end
local U = ET.util
local say, warn, data, now, clamp, pick = U.say, U.warn, U.data, U.now, U.clamp, U.pick
local floor, sqrt, max, min, abs = math.floor, math.sqrt, math.max, math.min, math.abs

local NPC = {}
ET.npc = NPC
ET.fobj = {}              -- uid -> \233\129\139\232\161\140\230\153\130\230\149\184\230\147\154 o\239\188\136o.z \230\152\175\232\186\171\233\171\148\239\188\140o.f \230\152\175\232\168\173\231\189\174\239\188\137
NPC.live = {}             -- \230\173\163\229\156\168\228\184\150\231\149\140\232\163\161\231\154\132 o
NPC.byBody = {}           -- \232\186\171\233\171\148 -> o
NPC.frame = 0
NPC.swapping = false

-- =====================================================================
-- \232\168\173\231\189\174
-- =====================================================================
NPC.VER = 11
NPC.DEFAULT = {
    role = "mate",          -- mate \232\183\159\231\143\173 / soldier \229\163\171\229\133\181 / guard \229\174\136\232\161\155 / civil \229\185\179\230\176\145 / bandit \230\149\181\228\186\186
    outfit = "ArmyCamoGreen", gender = 0, weapon = nil,
    mode = "follow",        -- follow \232\183\159\233\154\168 / stay \229\190\133\229\145\189 / guard \229\174\136\232\161\155 / roam \233\150\146\233\128\155
    fight = true, run = true, engage = 12,
    skill = 5,              -- \230\136\176\233\172\165\227\128\129\229\138\155\233\135\143\227\128\129\233\171\148\232\131\189\231\173\137\230\138\128\232\131\189 0~10
    invul = true,           -- \231\132\161\230\149\181
    zTarget = true,         -- \230\156\131\232\162\171\230\174\173\229\177\141\230\148\187\230\147\138
    needs = true,           -- \230\156\131\233\164\147\227\128\129\230\156\131\230\184\180\227\128\129\230\156\131\231\180\175
    infect = true,          -- \232\162\171\229\146\172\230\156\131\230\132\159\230\159\147
    zombify = true,         -- \230\132\159\230\159\147\232\128\140\230\173\187\230\156\131\232\174\138\230\136\144\230\174\173\229\177\141
    infAmmo = true,         -- \229\173\144\229\189\136\232\135\170\229\139\149\232\163\156\230\187\191
    infMed = true,          -- \231\185\131\229\184\182\232\135\170\229\139\149\232\163\156
    gunNoise = false,       -- \230\167\141\232\129\178\230\156\131\229\188\149\228\190\134\230\174\173\229\177\141
    showName = true, talk = true, sneak = true, ride = true,
    autoRevive = true, reviveDelay = 10,
    oneHit = false,         -- \228\184\128\230\147\138\229\191\133\230\174\186
    dmg = 1, acc = 1, atkSpeed = 1, range = 0, multi = 1, armor = 0, regen = 0,
}
NPC.ROLE_CN = { mate = _L("\232\183\159\231\143\173", 1837), soldier = _L("\229\163\171\229\133\181", 1838), guard = _L("\229\174\136\232\161\155", 1839), civil = _L("\229\185\179\230\176\145", 1840), bandit = _L("\230\149\181\228\186\186", 1841) }
NPC.MODE_CN = { follow = _L("\232\183\159\233\154\168", 1842), stay = _L("\229\190\133\229\145\189", 1843), guard = _L("\229\174\136\232\161\155", 1839), roam = _L("\233\150\146\233\128\155", 1844) }

-- \232\136\138\231\137\136\239\188\136\230\174\173\229\177\141\232\186\171\233\171\148\239\188\137\232\183\159\231\143\173\231\154\132\232\168\173\231\189\174\232\189\137\230\136\144\230\150\176\231\137\136\239\188\155\228\187\165\229\137\141\231\181\166\228\187\150\229\128\145\231\154\132\230\157\177\232\165\191\232\174\138\230\136\144\231\156\159\231\137\169\229\147\129\230\148\190\233\128\178\232\131\140\229\140\133
local function migrate(f)
    if (f._v or 0) < 10 then
        f.role = f.role or (f.soldier and "soldier") or (f.armedNpc and "guard") or "mate"
        if f.survival ~= nil then f.needs = f.survival end
        if f.sv and f.sv.inv and #f.sv.inv > 0 then
            f.gifts = {}
            for _, e in ipairs(f.sv.inv) do
                table.insert(f.gifts, { full = e.full, n = e.n, water = e.water, tainted = e.tainted })
            end
        end
        -- \232\136\138\231\137\136\230\175\143\228\184\139\229\191\133\230\173\187\239\188\140\230\149\184\229\128\188\229\146\140\231\156\159\228\186\186\229\174\140\229\133\168\228\184\141\229\144\140\239\188\140\228\184\128\229\190\139\229\190\158\230\150\176\231\154\132\233\187\152\232\170\141\229\128\188\233\150\139\229\167\139
        for _, k in ipairs({ "sv", "hp", "hpMax", "dmgTaken", "regen", "svRate", "survival", "soldier", "armedNpc",
            "range", "multi", "atkSpeed", "downed", "home" }) do f[k] = nil end
        f.saved = nil
    end
    for k, v in pairs(NPC.DEFAULT) do if f[k] == nil then f[k] = v end end
    f._v = NPC.VER
end

function ET.followers(player)
    local d = data(player)
    if d.follower and not d.followers then        -- \230\156\128\230\151\169\231\154\132\231\137\136\230\156\172\229\143\170\230\156\137\228\184\128\229\128\139\232\183\159\231\143\173
        d.followers = { { uid = 1, name = _L("\232\183\159\231\143\173 1", 1845), outfit = d.follower.outfit, gender = d.follower.gender,
                          fight = d.follower.fight, mode = d.follower.stay and "stay" or "follow" } }
        d.follower = nil
    end
    d.followers = d.followers or {}
    for _, f in ipairs(d.followers) do if f._v ~= NPC.VER then migrate(f) end end
    return d.followers
end

function NPC.find(player, uid)
    for i, f in ipairs(ET.followers(player)) do if f.uid == uid then return f, i end end
end

-- \231\183\168\232\153\159\229\156\168\230\149\180\229\128\139\229\173\152\230\170\148\232\163\161\228\184\141\233\135\141\232\164\135\239\188\136\232\186\171\233\171\148\231\154\132\229\173\152\230\170\148\230\150\135\228\187\182\231\148\168\231\183\168\232\153\159\229\145\189\229\144\141\239\188\140\230\143\155\228\186\134\230\150\176\232\167\146\232\137\178\228\185\159\228\184\141\230\156\131\230\146\158\239\188\137
function NPC.newUid(player)
    -- \231\148\168\230\156\128\229\176\143\231\154\132\231\169\186\232\153\159\239\188\154\230\175\143\229\128\139\228\186\186\230\156\137\228\184\128\229\128\139\229\173\152\230\170\148\230\150\135\228\187\182\239\188\140\231\183\168\232\153\159\233\135\141\232\164\135\229\136\169\231\148\168\239\188\140\230\150\135\228\187\182\229\176\177\228\184\141\230\156\131\232\182\138\231\169\141\232\182\138\229\164\154
    local used = {}
    for _, f in ipairs(ET.followers(player)) do used[f.uid] = true end
    local uid = 1
    while used[uid] or ET.fobj[uid] do uid = uid + 1 end
    return uid
end

function NPC.byRole(player, role)
    local out = {}
    for _, f in ipairs(ET.followers(player)) do if f.role == role then table.insert(out, f) end end
    return out
end

-- \232\129\189\228\189\160\230\140\135\230\143\174\231\154\132\228\186\186\239\188\136\232\183\159\231\143\173\227\128\129\229\163\171\229\133\181\227\128\129\229\174\136\232\161\155\239\188\137
function NPC.isMine(f) return f.role ~= "bandit" and f.role ~= "civil" end

-- =====================================================================
-- \232\186\171\233\171\148
-- =====================================================================
local function restoreMe()
    local me = NPC.me
    if not me then return end
    IsoPlayer.setLocalPlayer(0, me)
    IsoPlayer.setInstance(me)
    IsoCamera.setCameraCharacter(me)
    NPC.swapping = false
end
NPC.restoreMe = restoreMe

-- \230\145\152\230\142\137\233\141\181\231\155\164\232\188\184\229\133\165\231\181\132\228\187\182\239\188\136\231\149\153\229\156\168\231\181\132\228\187\182\232\161\168\232\163\161\228\189\134\228\184\141\229\134\141\232\129\189\233\141\181\231\155\164\239\188\137\239\188\140\229\144\166\229\137\135\228\189\160\230\140\137 W \228\187\150\228\185\159\230\156\131\232\183\159\232\145\151\232\181\176
local function freeInput(n)
    local comp = n:getCharacterInputComponent()
    if not comp then return end
    local map, cls = n:getECSComponentMap(), nil
    for k, v in pairs(transformIntoKahluaTable(map)) do if v == comp then cls = k end end
    n:removeECSComponent(comp)
    if cls then map:put(cls, comp) end
end

function NPC.place(n, x, y, z)
    n:setX(x); n:setY(y); n:setNextX(x); n:setNextY(y); n:setLastX(x); n:setLastY(y)
    if z then n:setZ(z) end
    n:setCurrentSquareFromPosition()
end

-- \230\137\190\228\184\128\229\161\138\232\131\189\231\171\153\228\186\186\231\154\132\229\156\176\230\150\185\239\188\154\233\155\162 (x, y) \230\156\128\232\191\145\231\154\132\231\169\186\229\156\176
function NPC.freeSpot(x, y, z, minR, maxR)
    x, y, z = floor(x), floor(y), floor(z)
    local cell = getCell()
    for r = minR or 0, maxR or 6 do
        local spots = {}
        for dx = -r, r do for dy = -r, r do
            if max(math.abs(dx), math.abs(dy)) == r then
                local sq = cell:getGridSquare(x + dx, y + dy, z)
                if ET._canStand(sq) then
                    table.insert(spots, sq)
                end
            end
        end end
        if #spots > 0 then
            local sq = pick(spots)
            return sq:getX() + 0.5, sq:getY() + 0.5, z
        end
    end
    return nil
end

-- \231\181\166 NPC \232\163\157\229\130\153\230\157\177\232\165\191\230\156\131\232\167\184\231\153\188 OnEquipPrimary\239\188\155\229\142\159\231\137\136\233\135\163\233\173\154\227\128\129\230\148\182\233\159\179\230\169\159\231\154\132\232\153\149\231\144\134\229\135\189\230\149\184\233\187\152\232\170\141\233\130\163\230\152\175\228\184\187\232\167\146\239\188\140\233\129\135\229\136\176 NPC \230\156\131\229\160\177\233\140\175\239\188\140\229\133\136\230\145\152\228\184\139\228\190\134
function NPC.quietEquip(fn)
    local removed = {}
    local list = {}
    if Fishing and Fishing.Handler and Fishing.Handler.onEquipPrimary then table.insert(list, { Events.OnEquipPrimary, Fishing.Handler.onEquipPrimary }) end
    if ISRadioWindow and ISRadioWindow.onEquip then
        table.insert(list, { Events.OnEquipPrimary, ISRadioWindow.onEquip })
        table.insert(list, { Events.OnEquipSecondary, ISRadioWindow.onEquip })
    end
    for _, h in ipairs(list) do h[1].Remove(h[2]); table.insert(removed, h) end
    local ok, err = pcall(fn)
    for _, h in ipairs(removed) do h[1].Add(h[2]) end
    if not ok then print(_L("[EndTrainer] NPC \232\163\157\229\130\153: ", 1846) .. tostring(err)) end
end

-- \228\184\128\229\160\134\231\137\169\229\147\129\232\163\161\229\147\170\228\186\155\230\152\175\228\189\160\231\181\166\228\187\150\231\154\132\239\188\154\231\153\188\231\154\132\232\163\157\229\130\153\239\188\136ET_kit\239\188\137\229\146\140\231\149\171\229\130\183\229\143\163\231\148\168\231\154\132\233\154\177\229\189\162\232\161\163\230\156\141\228\184\141\231\174\151\239\188\155\231\153\188\231\154\132\232\131\140\229\140\133\232\163\161\232\163\157\231\154\132\230\157\177\232\165\191\231\174\151
local function ownThings(list, out)
    out = out or {}
    for i = 0, list:size() - 1 do
        local it = list:get(i)
        if not it:getModData().ET_kit then
            if not it:isHidden() then table.insert(out, it) end
        elseif instanceof(it, "InventoryContainer") then
            ownThings(it:getInventory():getItems(), out)
        end
    end
    return out
end

NPC.ownThings = ownThings

-- \231\169\191\228\184\138\228\184\128\230\149\180\229\165\151\230\156\141\232\163\157\239\188\154\229\133\136\231\148\177\233\129\138\230\136\178\233\154\168\230\169\159\229\135\186\229\164\150\232\167\128\239\188\140\229\134\141\232\174\138\230\136\144\231\156\159\230\173\163\231\154\132\232\161\163\230\156\141\231\137\169\229\147\129\239\188\136\232\131\189\232\132\171\227\128\129\232\131\189\230\142\137\227\128\129\232\131\189\233\152\178\232\173\183\239\188\137
-- fresh\239\188\154\229\137\155\229\129\154\229\165\189\231\154\132\232\186\171\233\171\148\239\188\140\229\142\159\228\190\134\231\154\132\229\133\168\233\131\168\228\184\141\232\166\129\227\128\130\229\144\166\229\137\135\229\143\170\230\148\182\232\181\176\228\191\174\230\148\185\229\153\168\231\153\188\231\154\132\232\161\163\230\156\141\239\188\140\228\189\160\231\181\166\228\187\150\231\154\132\239\188\136\229\140\133\230\139\172\232\163\157\229\156\168\231\153\188\231\154\132\232\131\140\229\140\133\232\163\161\231\154\132\239\188\137\233\131\189\231\149\153\229\156\168\228\187\150\232\186\171\228\184\138\239\188\154
-- \230\150\176\230\156\141\232\163\157\230\178\146\228\189\148\231\148\168\233\130\163\229\128\139\233\131\168\228\189\141\229\176\177\231\133\167\230\168\163\231\169\191\232\145\151\239\188\136\233\152\178\229\189\136\232\161\163\227\128\129\232\131\140\229\140\133......\239\188\137\239\188\140\228\189\148\231\148\168\228\186\134\229\176\177\230\148\182\233\128\178\232\131\140\229\140\133
function NPC.dress(n, outfit, fresh)
    local worn, inv = n:getWornItems(), n:getInventory()
    local old, hidden, mine = {}, {}, {}
    for i = 0, worn:size() - 1 do table.insert(old, worn:getItemByIndex(i)) end
    for _, it in ipairs(old) do
        if fresh then inv:Remove(it)
        elseif it:isHidden() then table.insert(hidden, it)                 -- \229\130\183\229\143\163\227\128\129\231\185\131\229\184\182\231\154\132\232\178\188\229\156\150
        else
            n:removeWornItem(it, false)
            if it:getModData().ET_kit then
                if instanceof(it, "InventoryContainer") then
                    for _, x in ipairs(ownThings(it:getInventory():getItems())) do x:getContainer():Remove(x); inv:AddItem(x) end
                end
                inv:Remove(it)
            else table.insert(mine, it) end
        end
    end
    worn:clear()
    if outfit then n:dressInNamedOutfit(ET.outfitFor(outfit, n:isFemale())) else n:dressInRandomOutfit() end
    local iv = n:getItemVisuals()
    worn:setFromItemVisuals(iv)
    worn:addItemsToItemContainer(inv)
    iv:clear()
    for i = 0, worn:size() - 1 do
        local it = worn:getItemByIndex(i)
        if it then
            pcall(function() it:setCondition(it:getConditionMax()) end)
            it:getModData().ET_kit = true
        end
    end
    for _, it in ipairs(hidden) do n:setWornItem(it:getBodyLocation(), it) end
    local group = worn:getBodyLocationGroup()
    for _, it in ipairs(mine) do
        local loc, free = instanceof(it, "InventoryContainer") and it:canBeEquipped() or it:getBodyLocation(), true
        for i = 0, worn:size() - 1 do
            local l = worn:get(i):getLocation()
            if l == loc and not group:isMultiItem(loc) or group:isExclusive(loc, l) then free = false end
        end
        if free then n:setWornItem(loc, it) end
    end
    local v = n:getHumanVisual()
    v:removeBlood(); v:removeDirt()
    n:onWornItemsChanged()
    n:resetModelNextFrame()
end

local function twoHanded(it)
    local r = false
    pcall(function() r = it:isTwoHandWeapon() or it:isRequiresEquippedBothHands() end)
    return r
end

-- \230\137\139\232\163\161\230\139\191\228\187\128\233\186\188\239\188\136nil = \231\169\186\230\137\139\239\188\137
function NPC.hold(n, it)
    NPC.quietEquip(function()
        n:setPrimaryHandItem(it)
        n:setSecondaryHandItem(it and twoHanded(it) and it or nil)
        n:resetEquippedHandsModels()
    end)
end

NPC.SKILLS = { "Strength", "Fitness", "Sprinting", "Lightfoot", "Nimble", "Sneak", "Axe", "Blunt", "SmallBlunt",
    "LongBlade", "SmallBlade", "Spear", "Maintenance", "Aiming", "Reloading", "Doctor" }
function NPC.setSkills(n, lv)
    lv = clamp(floor(lv or 5), 0, 10)
    for _, id in ipairs(NPC.SKILLS) do
        local pk = Perks[id]
        if pk then
            local v = lv
            if id == "Strength" or id == "Fitness" then v = max(5, lv) end
            pcall(function() n:setPerkLevelDebug(pk, v); n:getXp():setXPToLevel(pk, v) end)
        end
    end
end

-- ---------------- \231\137\169\229\147\129 ----------------
function NPC.addItem(n, full, kit)
    local it = instanceItem(full)
    if not it then return nil end
    n:getInventory():AddItem(it)
    if kit then it:getModData().ET_kit = true end
    return it
end

function NPC.isGun(it) return it ~= nil and instanceof(it, "HandWeapon") and it:isRanged() end

function NPC.gunLoaded(g) return g:isRoundChambered() or g:getCurrentAmmoCount() > 0 end

-- \230\137\163\230\137\179\230\169\159\229\176\177\232\131\189\233\159\191\239\188\154\230\178\146\229\141\161\230\174\188\239\188\140\232\166\129\228\184\138\232\134\155\231\154\132\230\167\141\229\183\178\231\182\147\228\184\138\232\134\155\239\188\136\230\179\181\229\139\149\227\128\129\230\160\147\229\139\149\231\154\132\230\167\141\230\175\143\230\137\147\228\184\128\231\153\188\233\131\189\232\166\129\230\139\137\228\184\128\230\172\161\230\167\141\230\169\159\239\188\137
function NPC.canShoot(g)
    if g:isJammed() then return false end
    if g:haveChamber() then return g:isRoundChambered() end
    return g:getCurrentAmmoCount() > 0
end

-- \233\150\139\232\145\151\228\191\157\233\154\170\229\176\177\230\137\147\233\150\139
function NPC.unlockGun(g)
    if not g:isSelectFire() or g:getFireMode() ~= "Safe" then return end
    local l = g:getFireModePossibilities()
    for i = 0, l:size() - 1 do if l:get(i) ~= "Safe" then g:setFireMode(l:get(i)); return end end
end

-- \230\142\146\233\153\164\229\141\161\230\174\188\239\188\140\229\189\136\229\140\163\232\163\161\230\156\137\229\173\144\229\189\136\229\176\177\228\184\138\232\134\155\228\184\128\231\153\188
function NPC.chamber(g)
    if not NPC.isGun(g) then return end
    g:setJammed(false)
    if g:haveChamber() and not g:isRoundChambered() and g:getCurrentAmmoCount() > 0 then
        g:setRoundChambered(true)
        g:setCurrentAmmoCount(g:getCurrentAmmoCount() - 1)
    end
end

function NPC.fillGun(g)
    pcall(function()
        if g:getMagazineType() and g:getMagazineType() ~= "" then g:setContainsClip(true) end
        g:setCurrentAmmoCount(g:getMaxAmmo())
        if g:haveChamber() then g:setRoundChambered(true) end
        g:setJammed(false)
    end)
end

-- \229\130\153\231\148\168\229\189\136\232\151\165\239\188\154\229\189\136\229\140\163\230\167\141\229\130\153\228\184\128\229\128\139\230\187\191\229\189\136\229\140\163\239\188\140\229\133\182\233\164\152\231\154\132\230\167\141\229\130\153\229\164\160\228\184\128\230\172\161\232\163\157\230\187\191\231\154\132\229\173\144\229\189\136
function NPC.stockAmmo(n, g)
    local inv = n:getInventory()
    pcall(function()
        local mt = g:getMagazineType()
        if mt and mt ~= "" then
            local mag = inv:getFirstTypeRecurse(mt) or NPC.addItem(n, mt, true)
            if mag:getCurrentAmmoCount() < mag:getMaxAmmo() then mag:setCurrentAmmoCount(mag:getMaxAmmo()) end
        else
            local key = g:getAmmoType():getItemKey()
            local need = g:getMaxAmmo() - inv:getItemCountRecurse(key)
            for _ = 1, need do NPC.addItem(n, key, true) end
        end
    end)
end

function NPC.hasSpareAmmo(n, g)
    local ok, r = pcall(function()
        local inv = n:getInventory()
        local mt = g:getMagazineType()
        if mt and mt ~= "" then
            local mag = g:getBestMagazine(n)
            if mag and mag:getCurrentAmmoCount() > 0 then return true end
        end
        return inv:getItemCountRecurse(g:getAmmoType():getItemKey()) > 0
    end)
    return ok and r
end

-- \230\167\141\232\129\178\239\188\154\233\129\138\230\136\178\230\140\137\230\173\166\229\153\168\232\135\170\229\183\177\231\154\132\227\128\140\229\153\170\233\159\179\229\141\138\229\190\145\227\128\141\233\128\154\231\159\165\230\174\173\229\177\141\239\188\140\228\184\141\230\131\179\229\188\149\230\128\170\229\176\177\230\138\138\229\174\131\232\170\191\229\176\143
function NPC.applyNoise(f, g)
    if not NPC.isGun(g) then return end
    pcall(function()
        local md = g:getModData()
        md.ET_noise = md.ET_noise or g:getSoundRadius()
        g:setSoundRadius(f.gunNoise and md.ET_noise or 5)
    end)
end
function NPC.restoreNoise(g)
    if not NPC.isGun(g) then return end
    pcall(function()
        local md = g:getModData()
        if md.ET_noise then g:setSoundRadius(md.ET_noise); md.ET_noise = nil end
    end)
end

-- \231\153\188\228\184\128\230\138\138\230\173\166\229\153\168\239\188\136\228\191\174\230\148\185\229\153\168\231\181\166\231\154\132\239\188\140\228\184\141\228\189\148\228\189\160\231\154\132\231\137\169\229\147\129\239\188\137\227\128\130old = true \230\153\130\229\133\136\230\148\182\229\155\158\228\184\138\228\184\128\230\138\138\231\153\188\231\154\132
function NPC.issueWeapon(o, full, keepOld)
    local n, f = o.z, o.f
    local inv = n:getInventory()
    if not keepOld then
        local items, drop = inv:getItems(), {}
        for i = 0, items:size() - 1 do
            local it = items:get(i)
            local md = it:getModData()
            if md.ET_weapon then table.insert(drop, it) end
        end
        for _, it in ipairs(drop) do
            if n:getPrimaryHandItem() == it or n:getSecondaryHandItem() == it then NPC.hold(n, nil) end
            inv:Remove(it)
        end
    end
    if not full then NPC.hold(n, nil); return nil end
    local it = NPC.addItem(n, full, true)
    if not it then return nil end
    it:getModData().ET_weapon = true
    if NPC.isGun(it) then
        NPC.fillGun(it)
        NPC.stockAmmo(n, it)
        NPC.applyNoise(f, it)
    end
    NPC.hold(n, it)
    return it
end

-- \233\154\168\232\186\171\231\154\132\229\176\143\230\157\177\232\165\191\239\188\154\231\185\131\229\184\182\227\128\129\229\144\131\231\154\132\227\128\129\230\176\180\227\128\129\232\191\145\230\136\176\229\130\153\231\148\168\230\173\166\229\153\168
local SNACKS = { "Base.Crisps", "Base.GranolaBar", "Base.Chocolate", "Base.BeefJerky", "Base.Peanuts", "Base.Apple" }
function NPC.issueKit(o)
    local n, f = o.z, o.f
    for _ = 1, 3 do NPC.addItem(n, "Base.Bandage", true) end
    if f.needs ~= false then
        NPC.addItem(n, pick(SNACKS), true)
        NPC.addItem(n, "Base.WaterBottle", true)
    end
    local w = n:getPrimaryHandItem()
    if NPC.isGun(w) then NPC.addItem(n, f.role == "soldier" and "Base.HuntingKnife" or pick({ "Base.HuntingKnife", "Base.Crowbar", "Base.HandAxe" }), true) end
end

-- \232\136\138\231\137\136\232\183\159\231\143\173\232\131\140\229\140\133\232\163\161\231\154\132\230\157\177\232\165\191
local function giveGifts(o)
    local f, n = o.f, o.z
    for _, e in ipairs(f.gifts or {}) do
        for _ = 1, e.n or 1 do
            pcall(function()
                local it = instanceItem(e.full)
                if e.water ~= nil then
                    local fc = it:getFluidContainer()
                    fc:Empty()
                    if e.water > 0 then fc:addFluid(e.tainted and FluidType.TaintedWater or FluidType.Water, e.water) end
                end
                n:getInventory():AddItem(it)
            end)
        end
    end
    f.gifts = nil
end

-- =====================================================================
-- \229\173\152\230\170\148\230\150\135\228\187\182
-- =====================================================================
local function fileName(uid) return "et_npc_" .. uid .. ".bin" end
local function filePath(uid) return getCurrentSaveName() .. getFileSeparator() .. fileName(uid) end

-- \228\189\141\231\189\174\227\128\129\229\174\136\232\161\155\233\187\158\233\154\168\230\153\130\232\168\152\233\128\178\229\144\141\229\150\174\239\188\154\233\128\128\229\135\186\230\153\130\233\129\138\230\136\178\229\133\136\229\173\152\228\184\187\232\167\146\239\188\136\229\144\141\229\150\174\229\156\168\232\163\161\233\157\162\239\188\137\239\188\140\228\185\139\229\190\140\230\137\141\233\128\154\231\159\165\230\136\145\229\128\145\229\173\152\233\154\138\229\147\161\239\188\140\233\130\163\230\153\130\229\134\141\232\168\152\229\176\177\230\153\154\228\186\134
function NPC.rememberPos(o)
    local n, f = o.z, o.f
    if not n then return end
    f.pos = f.pos or {}
    f.pos[1], f.pos[2], f.pos[3] = floor(n:getX() * 100) / 100, floor(n:getY() * 100) / 100, floor(n:getZ())
    if o.home then
        f.homePos = f.homePos or {}
        f.homePos[1], f.homePos[2], f.homePos[3] = o.home.x, o.home.y, o.home.z
    end
end

function NPC.saveBody(o)
    local n, f = o.z, o.f
    if not n or n:isDead() then return false end
    local ok, err = pcall(n.save, n, filePath(f.uid))
    if not ok then print(_L("[EndTrainer] \228\191\157\229\173\152 ", 1847) .. tostring(f.name) .. ": " .. tostring(err)); return false end
    f.saved = true
    NPC.rememberPos(o)
    return true
end

-- =====================================================================
-- \231\148\159\230\136\144 / \231\167\187\233\153\164
-- =====================================================================
function NPC.setName(n, name)
    name = name or "NPC"
    local desc = n:getDescriptor()
    if desc then desc:setForename(name); desc:setSurname("") end
    n:setUsername(name)                          -- \228\184\141\232\168\173\231\154\132\232\169\177\229\142\159\231\137\136\231\170\151\229\143\163\232\163\161\230\156\131\229\143\171\228\187\150 Bob
    n:setDisplayName(name)
end

-- \230\138\138\232\168\173\231\189\174\232\144\189\229\175\166\229\136\176\232\186\171\233\171\148\228\184\138\239\188\136\230\148\185\228\186\134\232\168\173\231\189\174\229\190\140\228\185\159\232\170\191\231\148\168\239\188\137
function NPC.apply(o)
    local n, f = o.z, o.f
    if not n or n:isDead() then return end
    o.hostile = f.role == "bandit"
    n:setGodMod(f.invul == true, true)
    n:setInvisible(f.zTarget == false, true)
    if o.skill ~= f.skill then NPC.setSkills(n, f.skill); o.skill = f.skill end
    f.bodySkill = f.skill                        -- \232\186\171\233\171\148\231\143\190\229\156\168\230\152\175\230\140\137\229\185\190\231\180\154\231\183\180\231\154\132\239\188\136\228\186\186\228\184\141\229\156\168\230\153\130\230\148\185\228\186\134\231\173\137\231\180\154\239\188\140\229\155\158\228\190\134\230\137\141\231\156\139\229\190\151\229\135\186\228\190\134\239\188\137
    NPC.setName(n, f.name)
    local items = n:getInventory():getItems()
    for i = 0, items:size() - 1 do NPC.applyNoise(f, items:get(i)) end
    NPC.updatePvp()
end

-- \230\156\137\230\149\181\229\176\141\231\154\132\228\186\186\230\153\130\230\137\141\230\137\147\233\150\139\227\128\140\231\142\169\229\174\182\228\186\146\231\155\184\229\130\183\229\174\179\227\128\141\239\188\140\230\178\146\230\156\137\229\176\177\233\151\156\230\142\137\239\188\140\229\133\141\229\190\151\228\189\160\232\170\164\229\130\183\229\144\140\228\188\180
function NPC.updatePvp()
    local need = false
    for _, o in ipairs(NPC.live) do if o.hostile then need = true; break end end
    if NPC.pvp ~= need then
        NPC.pvp = need
        IsoPlayer.setCoopPVP(need)
    end
end

local function newBody(f, x, y, z)
    local female = f.gender == 2 or (f.gender ~= 1 and ZombRand(2) == 0)
    -- \230\178\146\230\140\135\229\174\154\231\148\183\229\165\179\230\153\130\239\188\140\232\183\159\232\145\151\232\161\163\230\156\141\232\181\176\239\188\136\230\156\137\231\154\132\229\143\170\230\156\137\231\148\183\230\172\190\230\136\150\229\165\179\230\172\190\239\188\137
    if f.gender ~= 1 and f.gender ~= 2 and f.outfit and not ET.outfitFits(f.outfit, female) then female = not female end
    local desc = SurvivorFactory.CreateSurvivor(SurvivorType.Neutral, female)
    local n = IsoPlayer.new(getCell(), desc, floor(x), floor(y), floor(z))
    freeInput(n)
    restoreMe()
    NPC.place(n, x, y, z)
    n:setSceneCulled(false)            -- \229\137\181\229\187\186 3D \230\168\161\229\158\139
    return n
end

-- \231\148\159\230\136\144\228\184\128\229\128\139 NPC \231\154\132\232\186\171\233\171\148\227\128\130\230\156\137\229\173\152\230\170\148\230\150\135\228\187\182\229\176\177\230\140\137\230\150\135\228\187\182\230\129\162\229\190\169\239\188\136\232\131\140\229\140\133\227\128\129\229\130\183\229\139\162\227\128\129\230\138\128\232\131\189\233\131\189\229\156\168\239\188\137\239\188\140\230\178\146\230\156\137\229\176\177\230\150\176\229\129\154\228\184\128\229\128\139
-- \232\174\128\230\170\148\230\153\130\233\129\138\230\136\178\230\156\131\230\138\138\231\185\131\229\184\182 / \229\130\183\229\143\163\231\154\132\232\178\188\229\156\150\229\134\141\229\138\160\228\184\128\233\129\141\239\188\136\233\154\177\232\151\143\231\137\169\229\147\129\239\188\137\239\188\140\230\175\143\231\168\174\229\143\170\231\149\153\228\184\128\228\187\182\239\188\140\229\133\141\229\190\151\232\182\138\229\173\152\232\182\138\229\164\154
local function dropDoubles(n)
    local seen, extra = {}, {}
    local worn = n:getWornItems()
    for i = 0, worn:size() - 1 do
        local it = worn:getItemByIndex(i)
        if it and it:isHidden() then
            if seen[it:getType()] then table.insert(extra, it) end
            seen[it:getType()] = true
        end
    end
    for _, it in ipairs(extra) do n:removeWornItem(it, false); n:getInventory():Remove(it) end
end

function NPC.spawn(player, f, x, y, z)
    if not NPC.me then NPC.me = player end
    ET.removeFollowerObj(f.uid)
    x, y, z = x or player:getX(), y or player:getY(), floor(z or player:getZ())
    local n, loaded = nil, false
    local ok, err = pcall(function()
        n = newBody(f, x, y, z)
        if f.saved and checkSaveFileExists(fileName(f.uid)) then
            local okL, errL = pcall(n.load, n, filePath(f.uid))
            restoreMe()
            if okL then
                loaded = true
                freeInput(n)
                restoreMe()
                NPC.place(n, x, y, z)
                dropDoubles(n)
            else
                print(_L("[EndTrainer] \232\174\128\229\143\150 ", 1848) .. tostring(f.name) .. _L(" \229\164\177\230\149\151\239\188\140\233\135\141\230\150\176\231\148\159\230\136\144: ", 1849) .. tostring(errL))
                n:removeFromWorld(); n:removeFromSquare()
                n = newBody(f, x, y, z)
            end
        end
    end)
    restoreMe()
    if not ok or not n then
        print(_L("[EndTrainer] \231\148\159\230\136\144 NPC \229\164\177\230\149\151: ", 1850) .. tostring(err))
        return nil
    end
    local o = ET.fobj[f.uid] or {}
    ET.fobj[f.uid] = o
    o.z, o.f, o.uid = n, f, f.uid
    o.born, o.errs, o.deadAt, o.respawnAt, o.away = now(), 0, nil, nil, nil
    o.corpse, o.corpseBox = nil, nil
    o.goal, o.tgt, o.face, o.swap, o.recalling, o.offMap = nil, nil, nil, nil, nil, nil
    o.kills0 = n:getZombieKills()
    local todo = loaded and f.later or {}            -- \228\187\150\228\184\141\229\156\168\231\154\132\230\153\130\229\128\153\228\189\160\230\148\185\233\129\142\231\154\132\229\164\150\232\167\128\227\128\129\230\128\167\229\136\165\227\128\129\230\173\166\229\153\168
    f.later = nil
    f.sid = f.uid .. "-" .. getTimestampMs()          -- \231\183\168\232\153\159\230\156\131\233\135\141\232\164\135\229\136\169\231\148\168\239\188\140\233\128\153\229\128\139\228\184\141\230\156\131\239\188\154\233\135\141\233\128\178\233\129\138\230\136\178\229\190\140\233\157\160\229\174\131\232\170\141\229\177\141\233\171\148
    n:getModData().ET_uid, n:getModData().ET_sid = f.uid, f.sid
    local okD, errD = pcall(function()
        if not loaded then
            NPC.dress(n, f.outfit, true)
            NPC.issueWeapon(o, f.weapon)
            NPC.issueKit(o)
            giveGifts(o)
            o.skill = nil
        else
            o.skill = f.bodySkill or f.skill
            if f.healOnLoad then NPC.healOne(o); f.healOnLoad = nil end
            if todo.outfit then NPC.dress(n, f.outfit) end
            if todo.weapon then NPC.issueWeapon(o, f.weapon) end
            n:resetEquippedHandsModels()
            n:resetModelNextFrame()
        end
    end)
    restoreMe()
    if not okD then print(_L("[EndTrainer] NPC \232\163\157\229\130\153: ", 1846) .. tostring(errD)) end
    if f.homePos then o.home = { x = f.homePos[1], y = f.homePos[2], z = f.homePos[3] } end
    if f.mode ~= "follow" and not o.home then o.home = { x = x, y = y, z = z } end
    table.insert(NPC.live, o)
    NPC.byBody[n] = o
    pcall(NPC.apply, o)
    f.downed = nil
    if todo.gender then return NPC.rebuild(player, f) end
    return o
end

-- \228\186\186\228\184\141\229\156\168\232\186\171\233\130\138\230\153\130\230\148\185\231\154\132\229\164\150\232\167\128\227\128\129\230\128\167\229\136\165\227\128\129\230\173\166\229\153\168\239\188\154\229\133\136\232\168\152\228\184\139\239\188\140\228\187\150\229\155\158\228\190\134\233\130\163\228\184\128\229\136\187\229\134\141\230\143\155\227\128\130\229\128\146\228\184\139\231\154\132\228\186\186\228\184\141\231\148\168\232\168\152\239\188\140\229\155\158\228\190\134\230\153\130\230\156\172\228\190\134\229\176\177\230\152\175\231\133\167\232\168\173\231\189\174\233\135\141\230\150\176\229\129\154\231\154\132\232\186\171\233\171\148
function NPC.later(player, f, what)
    if f.downed then return end
    f.later = f.later or {}
    f.later[what] = true
    if player then say(player, f.name .. _L(" \231\143\190\229\156\168\228\184\141\229\156\168\232\186\171\233\130\138\239\188\140\229\155\158\228\190\134\230\153\130\229\176\177\230\156\131\230\143\155\229\165\189", 1851)) end
end

-- \228\187\150\228\184\141\229\156\168\228\186\134\239\188\140\231\155\175\232\145\151\228\187\150\231\154\132\230\174\173\229\177\141\232\166\129\233\166\172\228\184\138\229\191\152\230\142\137\228\187\150\227\128\130\228\184\141\231\132\182\233\129\138\230\136\178\230\156\131\232\174\147\229\174\131\230\142\165\232\145\151\229\146\172\239\188\140\230\137\190\228\184\141\229\136\176\228\187\150\231\171\153\231\154\132\230\160\188\229\173\144\229\176\177\230\149\180\229\128\139\233\128\128\229\155\158\228\184\187\232\143\156\229\150\174
function NPC.forget(n)
    local list = getCell():getZombieList()
    for i = 0, list:size() - 1 do
        local z = list:get(i)
        if z:getTarget() == n then z:setTarget(nil) end
    end
end

-- \229\190\158\228\184\150\231\149\140\232\163\161\230\139\191\232\181\176\232\186\171\233\171\148\239\188\136\228\184\141\229\136\170\232\168\173\231\189\174\239\188\137
function ET.removeFollowerObj(uid)
    local o = ET.fobj[uid]
    if not o or not o.z then return end
    local n = o.z
    NPC.forget(n)
    o.z = nil
    for i = #NPC.live, 1, -1 do if NPC.live[i] == o then table.remove(NPC.live, i) end end
    NPC.byBody[n] = nil
    pcall(function()
        if ISTimedActionQueue.isPlayerDoingAction(n) then ISTimedActionQueue.clear(n) end
    end)
    pcall(function()
        local v = n:getVehicle()
        if v then v:exit(n) end
    end)
    pcall(function()
        if not n:isDead() then n:removeFromWorld() end
        n:removeFromSquare()
    end)
    pcall(function() getCell():getObjectList():remove(n) end)
    restoreMe()
    NPC.updatePvp()
end

-- =====================================================================
-- \233\169\133\229\139\149\239\188\154\228\187\163\230\155\191\233\129\138\230\136\178\231\133\167\231\174\161\233\128\153\228\186\155\227\128\140\231\142\169\229\174\182\227\128\141
-- =====================================================================
-- \229\135\186\230\137\139\231\154\132\230\150\185\229\144\145\229\146\140\228\187\176\232\167\146\227\128\130\230\148\190\229\156\168 update \228\185\139\229\190\140\239\188\140\229\155\160\231\130\186\230\139\191\230\167\141\230\153\130\233\129\138\230\136\178\230\156\131\230\138\138\228\186\186\232\189\137\229\144\145\228\189\160\231\154\132\233\188\160\230\168\153
local function aimAt(o)
    local e, n = o.face, o.z
    if not e then return end
    n:faceThisObject(e)
    if n:isAiming() then
        local dx, dy = e:getX() - n:getX(), e:getY() - n:getY()
        local d = max(0.3, sqrt(dx * dx + dy * dy))
        local dz = e:getZ() + (e:isProne() and 0.05 or 0.42) - n:getAimOriginPosZ()
        n:setTargetVerticalAimAngle(math.deg(math.atan(dz / d)) * 2.44949)
    end
end

-- \228\187\150\230\173\187\228\186\134\239\188\136OnCharacterDeath \228\186\139\228\187\182\239\188\140\230\136\150\232\128\133\233\169\133\229\139\149\230\153\130\231\153\188\231\143\190\239\188\137
local function died(o)
    if o.deadAt then return end
    o.deadAt = now()
    NPC.onDeath(o, o.deadAt)
end

-- \230\149\181\228\186\186\229\135\186\230\137\139\231\154\132\233\130\163\228\184\128\231\158\172\233\150\147\239\188\140\233\129\138\230\136\178\230\138\138\228\187\150\231\149\182\230\136\144\227\128\140\230\156\172\230\169\159\231\142\169\229\174\182\227\128\141\239\188\140\230\137\128\228\187\165\228\189\160\232\162\171\228\187\150\230\137\147\230\173\187\230\153\130\231\149\140\233\157\162\230\148\182\228\184\141\229\136\176\233\128\154\231\159\165\239\188\140\232\166\129\232\163\156\228\184\128\230\172\161
function NPC.meKilled(me)
    NPC.meDead = me
    local v = me:getVehicle()
    if v then v:exit(me) end
    triggerEvent("OnPlayerDeath", me)
end

-- \229\134\141\229\138\160\228\184\128\229\177\164\228\191\157\232\173\183\239\188\154\230\139\134\231\149\140\233\157\162\227\128\129\229\189\136\227\128\140\230\150\176\232\167\146\232\137\178\227\128\141\233\128\153\228\186\155\232\153\149\231\144\134\229\143\170\232\170\141\228\189\160\230\156\172\228\186\186\239\188\140\233\154\138\229\147\161\230\128\142\233\186\188\230\173\187\233\131\189\228\184\141\231\144\134
local function guardDeath()
    if NPC.deathGuarded then return end
    NPC.deathGuarded = true
    local function only(fn)
        if not fn then return end
        Events.OnPlayerDeath.Remove(fn)
        Events.OnPlayerDeath.Add(function(pl) if not NPC.byBody[pl] then fn(pl) end end)
    end
    only(destroyPlayerData)
    only(ISPostDeathUI and ISPostDeathUI.OnPlayerDeath)
    only(ISWorldMap and ISWorldMap.OnPlayerDeath)
    only(ISBuildWindow and ISBuildWindow.OnPlayerDeath)
    only(ISHandcraftWindow and ISHandcraftWindow.OnPlayerDeath)
    only(ISMakeUpUI and ISMakeUpUI.OnPlayerDeath)
    only(ISSearchManager and ISSearchManager.destroyUI)
    only(ISSearchWindow and ISSearchWindow.destroyUI)
    Events.OnPlayerDeath.Add(function(pl) if pl == NPC.me then NPC.meDead = pl end end)
end
Events.OnGameStart.Add(guardDeath)

-- \229\142\159\231\137\136\231\154\132\230\175\155\231\151\133\239\188\154\231\169\191\232\145\151\232\131\189\229\138\160\229\191\171\230\143\155\229\189\136\229\140\163\231\154\132\230\136\176\232\161\147\232\131\140\229\191\131\227\128\129\229\141\187\231\181\166\233\156\176\229\189\136\230\167\141\230\136\150\230\160\147\229\139\149\230\173\165\230\167\141\232\163\157\229\189\136\230\153\130\239\188\140\229\142\159\231\137\136\229\142\187\230\159\165\228\184\128\230\162\157\230\178\146\230\136\180\231\154\132\229\189\136\232\151\165\229\184\182\239\188\140\229\160\177\233\140\175\239\188\140\230\167\141\229\176\177\232\163\157\228\184\141\228\184\138\228\186\134\227\128\130
-- \233\154\138\229\147\161\229\146\140\228\189\160\233\131\189\230\156\131\231\162\176\229\136\176\227\128\130\233\128\153\231\168\174\230\131\133\230\179\129\231\155\180\230\142\165\230\140\137\227\128\140\230\178\146\230\156\137\229\138\160\230\136\144\227\128\141\231\174\151
if ISReloadWeaponAction and not ET._reloadSpeed0 then
    ET._reloadSpeed0 = ISReloadWeaponAction.setReloadSpeed
    ISReloadWeaponAction.setReloadSpeed = function(c, rack)
        local gun = c:getPrimaryHandItem()
        if gun and instanceof(gun, "HandWeapon") and not c:getWornItem(ItemBodyLocation.AMMO_STRAP) then
            local shell = gun:getAmmoType() == AmmoType.SHOTGUN_SHELLS
            local tag = shell and ItemTag.RELOAD_FAST_SHELLS or ItemTag.RELOAD_FAST_BULLETS
            if (shell or not gun:getMagazineType()) and not c:hasEquippedTag(tag) and not c:hasWornTag(tag) then
                local lv = c:getPerkLevel(Perks.Reloading)
                local s = rack and 0.8 + lv * 0.04 or 0.8 + lv * 0.10 - c:getMoodles():getMoodleLevel(MoodleType.PANIC) * 0.05
                if c:getVehicle() and c:getVehicle():getDriver() == c then s = s * 0.8 end
                c:setVariable("ReloadSpeed", s)
                return
            end
        end
        return ET._reloadSpeed0(c, rack)
    end
end

local function driveOne(o, t)
    local n, me = o.z, NPC.me
    if n:isDead() then
        died(o)
        if n:isOnDeathDone() or n:getCurrentSquare() == nil then return "gone" end      -- \229\177\141\233\171\148\229\183\178\231\182\147\230\148\190\229\165\189\239\188\140\233\128\153\229\128\139\232\186\171\233\171\148\231\148\168\229\174\140\228\186\134
    elseif n:getCurrentSquare() == nil then
        n:setCurrentSquareFromPosition()
        if n:getCurrentSquare() == nil then
            NPC.forget(n)
            o.offMap = o.offMap or t
            return "off"
        end
    end
    o.offMap = nil
    if n:isDead() then o.swap = nil else NPC.before(o, t) end       -- \229\164\167\232\133\166\239\188\154\230\175\143\229\185\128\231\154\132\230\177\186\229\174\154\239\188\136\229\135\186\230\137\139\227\128\129\230\143\155\229\189\136\239\188\137
    n:preupdate()
    IsoPlayer.setInstance(n)                   -- \233\163\162\233\164\147\227\128\129\229\143\163\230\184\180\227\128\129\231\150\178\229\139\158\227\128\129\231\132\161\232\129\138\239\188\140\233\129\138\230\136\178\229\143\170\231\181\166\227\128\140\231\149\182\229\137\141\231\142\169\229\174\182\227\128\141\231\174\151
    n:update()                                 -- \232\163\161\233\157\162\230\156\131\232\167\184\231\153\188 OnPlayerUpdate -> NPC.inUpdate\239\188\136\232\181\176\232\183\175\239\188\137
    IsoPlayer.setInstance(me); IsoCamera.setCameraCharacter(me)
    aimAt(o)
    -- \229\137\155\230\173\187\231\154\132\228\186\186\228\184\141\232\131\189\229\134\141\231\149\182\227\128\140\230\156\172\230\169\159\231\142\169\229\174\182\227\128\141\239\188\154\233\129\138\230\136\178\230\156\131\228\187\165\231\130\186\230\152\175\228\189\160\230\173\187\228\186\134\239\188\140\230\138\138\230\149\180\229\128\139\231\149\140\233\157\162\230\139\134\230\142\137\227\128\129\229\189\136\229\135\186\227\128\140\230\150\176\232\167\146\232\137\178\227\128\141
    if o.swap and not n:isDead() then
        NPC.swapping = true
        local off = NPC.proneOn()
        IsoPlayer.setLocalPlayer(0, n)
        local ok, err = pcall(n.postupdate, n)
        restoreMe()
        if off then getCore():setOptionAutoProneAtk(false) end
        if not ok then error(err) end
        if me:isOnKillDone() and NPC.meDead ~= me then NPC.meKilled(me); return end
        if o.shot then NPC.afterShot(o, t) end
    else
        n:postupdate()
        IsoPlayer.setInstance(me); IsoCamera.setCameraCharacter(me)
    end
    if n:getCurrentSquare() == nil then NPC.forget(n) end
end

-- \231\137\169\233\171\148\229\136\151\232\161\168\239\188\154NPC \228\184\141\232\131\189\232\174\147\233\129\138\230\136\178\232\135\170\229\183\177\230\155\180\230\150\176\239\188\136\230\156\131\230\155\180\230\150\176\229\133\169\230\172\161\227\128\129\233\130\132\230\156\131\232\129\189\233\141\181\231\155\164\239\188\137\239\188\140\228\189\134\231\149\171\233\160\173\233\160\130\230\150\135\229\173\151\227\128\129\232\162\171\228\189\160\230\137\147\228\184\173\233\131\189\232\166\129\230\177\130\228\187\150\229\156\168\229\136\151\232\161\168\232\163\161
local function listed(on, hostileOnly)
    local list = getCell():getObjectList()
    for _, o in ipairs(NPC.live) do
        local n = o.z
        if on then
            if (not hostileOnly or o.hostile) and not n:isDead() and not list:contains(n) then list:add(n) end
        else
            list:remove(n)
        end
    end
end

-- \232\135\170\229\183\177\228\186\186\231\171\175\232\145\151\230\173\166\229\153\168\232\161\140\229\139\149\230\153\130\239\188\140\229\133\136\230\138\138\228\189\160\227\128\129\233\153\132\232\191\145\231\154\132\232\187\138\229\146\140\231\137\178\231\149\156\229\190\158\227\128\140\230\137\147\229\190\151\229\136\176\231\154\132\230\157\177\232\165\191\227\128\141\232\163\161\230\139\191\230\142\137\239\188\140\232\188\170\229\174\140\233\166\172\228\184\138\230\148\190\229\155\158\239\188\154
-- \231\171\153\229\156\168\228\187\150\230\167\141\229\143\163\229\137\141\228\184\141\230\156\131\232\162\171\232\170\164\229\130\183\239\188\140\233\154\148\232\145\151\232\187\138\233\150\139\230\167\141\228\185\159\228\184\141\230\156\131\230\137\147\229\163\158\232\187\138\232\131\142\229\146\140\230\178\185\231\174\177
local spare, nextSpare, hidden = {}, 0, nil
local function unhide()
    if not hidden then return end
    local list = getCell():getObjectList()
    for i = 1, #hidden do list:add(hidden[i]) end
    hidden = nil
end
local function hide(me, t)
    local need = false
    for _, o in ipairs(NPC.live) do
        if not o.hostile and (o.tgt or o.aim or o.swap) then need = true; break end
    end
    if not need then return end
    if t >= nextSpare then
        nextSpare = t + 700
        spare = {}
        pcall(function()
            local mx, my = me:getX(), me:getY()
            local function keep(e)
                if abs(e:getX() - mx) < 60 and abs(e:getY() - my) < 60 then spare[#spare + 1] = e end
            end
            local it = getCell():getVehicles():iterator()
            while it:hasNext() do keep(it:next()) end
            local l = getCell():getAnimals()
            for i = 0, l:size() - 1 do keep(l:get(i)) end
        end)
    end
    local list = getCell():getObjectList()
    hidden = {}
    if NPC.pvp and list:remove(me) then hidden[1] = me end
    for i = 1, #spare do
        if list:remove(spare[i]) then hidden[#hidden + 1] = spare[i] end
    end
end

-- \230\175\143\229\185\128\230\156\128\230\151\169\231\154\132\228\186\139\228\187\182\239\188\154\230\138\138 NPC \229\190\158\229\136\151\232\161\168\232\163\161\230\139\191\229\135\186\228\190\134\239\188\140\233\129\138\230\136\178\229\176\177\228\184\141\230\156\131\232\135\170\229\183\177\230\155\180\230\150\176\228\187\150\229\128\145\239\188\155\230\154\171\229\129\156\230\153\130\230\148\190\229\155\158\229\142\187\239\188\136\228\184\141\230\155\180\230\150\176\239\188\140\229\143\170\231\149\171\239\188\137
local function onFrameStart()
    if NPC.swapping then restoreMe() end
    unhide()
    NPC.me = getSpecificPlayer(0)
    if #NPC.live == 0 or not NPC.me then return end
    listed(isGamePaused())
end

local function onPlayerUpdate(pl)
    if #NPC.live == 0 then return end
    if pl == NPC.me then
        if NPC.pvp then listed(true, true) end       -- \230\149\181\228\186\186\230\148\190\233\128\178\229\136\151\232\161\168\239\188\140\228\189\160\230\137\141\230\137\147\229\190\151\229\136\176
        return
    end
    local o = NPC.byBody[pl]
    if not o then return end
    IsoPlayer.setInstance(NPC.me); IsoCamera.setCameraCharacter(NPC.me)
    if not pl:isDead() then
        NPC.inUpdate(o, now())
        IsoPlayer.setInstance(pl)              -- \229\190\140\229\141\138\230\174\181\233\130\132\230\152\175\230\140\137\228\187\150\230\156\172\228\186\186\231\174\151
    end
end

-- NPC \230\155\180\230\150\176\230\153\130\228\185\159\230\156\131\231\174\151\228\184\128\233\129\141\227\128\140\231\156\139\229\190\151\232\166\139\232\170\176\227\128\141\239\188\140\228\184\166\230\138\138\231\156\139\228\184\141\232\166\139\231\154\132\228\186\186\229\146\140\230\174\173\229\177\141\232\168\173\230\136\144\233\128\143\230\152\142\227\128\130\233\130\163\230\152\175\231\181\166\228\187\150\232\135\170\229\183\177\231\154\132\229\177\143\229\185\149\231\148\168\231\154\132\239\188\140
-- \230\137\128\228\187\165\228\189\160\230\156\172\228\186\186\229\146\140\228\189\160\232\186\171\233\130\138\239\188\136\230\132\159\231\159\165\231\175\132\229\156\141\229\133\167\239\188\137\231\154\132\230\157\177\232\165\191\232\166\129\233\130\132\229\142\159\239\188\140\228\184\141\231\132\182\228\189\160\230\156\131\233\154\177\229\189\162\227\128\129\232\131\140\229\190\140\231\154\132\230\174\173\229\177\141\228\185\159\231\156\139\228\184\141\232\166\139
local near, nearA, nearN, nextNear = {}, {}, 0, 0
local function keepAlpha(me, t)
    if t >= nextNear then
        nextNear = t + 150
        nearN = 0
        local list = getCell():getObjectListForLua()
        local mx, my = me:getX(), me:getY()
        for i = 0, list:size() - 1 do
            local e = list:get(i)
            if instanceof(e, "IsoGameCharacter") and not NPC.byBody[e] then          -- \229\136\151\232\161\168\232\163\161\233\130\132\230\156\137\229\189\136\230\174\188\227\128\129\230\137\139\233\155\183\228\185\139\233\161\158\239\188\140\229\133\136\230\142\146\233\153\164
                local dx, dy = e:getX() - mx, e:getY() - my
                if dx < 8 and dx > -8 and dy < 8 and dy > -8 then nearN = nearN + 1; near[nearN] = e end
            end
        end
    end
    for i = 1, nearN do nearA[i] = near[i]:getTargetAlpha(0) end
end
local function restoreAlpha()
    for i = 1, nearN do
        local e = near[i]
        if e:getTargetAlpha(0) < nearA[i] then e:setTargetAlpha(0, nearA[i]) end
    end
end

-- \232\188\170\229\136\176\228\184\128\229\128\139\228\186\186\232\161\140\229\139\149
local function turn(o, t, hours)
    if o.stopTill then                       -- \232\162\171\232\182\133\232\131\189\229\138\155\229\174\154\228\189\143\239\188\136\230\153\130\229\129\156\227\128\129\229\134\176\229\135\141\227\128\129\231\156\169\230\154\136\239\188\137\239\188\154\233\128\153\228\184\128\229\185\128\228\184\141\229\139\149\239\188\140\228\191\157\230\140\129\229\142\159\228\190\134\231\154\132\229\167\191\229\139\162
        if t < o.stopTill and not o.z:isDead() then return end
        o.stopTill = nil
    end
    if not o.z:isDead() then o.z:setHoursSurvived(o.z:getHoursSurvived() + hours) end
    local ok, r = pcall(driveOne, o, t)
    if not ok then
        restoreMe()
        o.errs = (o.errs or 0) + 1
        if o.errs == 1 or o.errs % 60 == 0 then print("[EndTrainer] NPC " .. tostring(o.f.name) .. _L(" \229\135\186\233\140\175: ", 12) .. tostring(r)) end
        if o.errs > 120 then                -- \228\184\128\231\155\180\229\135\186\233\140\175\239\188\154\230\148\182\232\181\183\228\190\134\239\188\140\231\168\141\229\190\140\233\135\141\230\150\176\231\148\159\230\136\144
            NPC.rememberPos(o)
            o.f.saved = nil
            ET.removeFollowerObj(o.uid)
            o.respawnAt, o.errs = t + 5000, 0
        end
    elseif r == "gone" then
        ET.removeFollowerObj(o.uid)
    elseif o.errs and o.errs > 0 and NPC.frame % 30 == 0 then
        o.errs = o.errs - 1
    end
end

local function onTick()
    local me = NPC.me
    if not me then return end
    local t = now()
    NPC.frame = NPC.frame + 1
    if t >= (NPC.nextUpkeep or 0) then
        NPC.nextUpkeep = t + 150
        NPC.upkeep(me, t)
    end
    if #NPC.live == 0 then return end
    NPC.scan(t)
    keepAlpha(me, t)
    local drag = getCell():getDrag(0)                -- \228\189\160\230\137\139\228\184\138\230\173\163\229\156\168\230\147\186\231\154\132\229\174\182\229\133\183\227\128\129\229\187\186\231\175\137\239\188\154\230\156\137\228\186\186\229\128\146\228\184\139\230\153\130\233\129\138\230\136\178\230\156\131\233\160\134\230\137\139\229\143\150\230\182\136\239\188\140\233\128\153\232\163\161\230\148\190\229\155\158\229\142\187
    -- \229\173\152\230\180\187\230\153\130\233\150\147\233\129\138\230\136\178\229\143\170\231\181\166\228\184\187\232\167\146\232\181\176\239\188\140\233\154\138\229\147\161\231\154\132\232\166\129\232\135\170\229\183\177\232\181\176\239\188\154\230\132\159\230\159\147\231\153\188\231\151\133\227\128\129\227\128\140\230\180\187\228\186\134\229\164\154\228\185\133\227\128\141\233\131\189\231\156\139\233\128\153\229\128\139\233\144\152
    local gt = getGameTime()
    local hours = gt:getMultiplier() / gt:getMinutesPerDay() / 120
    hide(me, t)
    for i = #NPC.live, 1, -1 do
        local o = NPC.live[i]
        if o and not o.hostile then turn(o, t, hours) end
    end
    unhide()
    for i = #NPC.live, 1, -1 do
        local o = NPC.live[i]
        if o and o.hostile then turn(o, t, hours) end
    end
    restoreAlpha()
    listed(true)
    if drag and not me:isDead() and getCell():getDrag(0) == nil then getCell():setDrag(drag, 0) end
end

-- ---------------- \231\149\171\233\157\162 ----------------
local function onRender(pi)
    if pi ~= 0 or #NPC.live == 0 then return end
    for _, o in ipairs(NPC.live) do
        local n = o.z
        local sq = n:getCurrentSquare()
        if sq and n:isOnScreen() then
            -- \230\149\181\228\186\186\229\146\140\229\185\179\230\176\145\232\166\129\231\156\139\229\190\151\232\166\139\230\137\141\231\149\171\239\188\155\232\135\170\229\183\177\228\186\186\233\154\148\232\145\151\232\166\150\232\167\146\230\173\187\232\167\146\228\185\159\231\149\171\239\188\140\232\162\171\231\137\134\230\147\139\228\189\143\230\137\141\228\184\141\231\149\171
            local see = sq:isCanSee(0) or (not o.hostile and sq:isCouldSee(0))
            local a = o.alpha or (see and 1 or 0)
            if see then a = min(1, a + 0.12) else a = max(0, a - 0.08) end
            o.alpha = a
            if a > 0.01 then
                local li = sq:getLightInfo(0)
                if li then
                    n:setAlphaAndTarget(0, a)
                    local x, y, z = n:getX(), n:getY(), n:getZ()
                    if a > 0.5 then n:renderShadow(x, y, z) end
                    n:render(x, y, z, li, true, false, nil)
                end
            end
        end
    end
end

-- =====================================================================
-- \231\133\167\231\156\139\239\188\154\233\153\163\228\186\161\229\190\169\230\180\187\227\128\129\232\181\176\233\129\160\230\148\182\232\181\183\227\128\129\232\181\176\232\191\145\230\148\190\229\135\186\227\128\129\231\158\172\231\167\187\232\191\189\228\184\138
-- =====================================================================
NPC.TELEPORT_DIST = 38            -- \232\183\159\233\154\168\231\154\132\228\186\186\233\155\162\228\189\160\233\128\153\233\186\188\233\129\160\229\176\177\231\155\180\230\142\165\229\136\176\228\189\160\232\186\171\233\130\138
NPC.SLEEP_DIST = 75               -- \228\184\141\232\183\159\233\154\168\231\154\132\228\186\186\233\155\162\228\189\160\233\128\153\233\186\188\233\129\160\229\176\177\230\148\182\232\181\183\228\190\134\239\188\136\229\173\152\231\155\164\239\188\137\239\188\140\229\155\158\228\190\134\229\134\141\230\148\190\229\135\186\228\190\134
NPC.WAKE_DIST = 55

function NPC.teleportNear(o, x, y, z)
    local n = o.z
    local fx, fy, fz = NPC.freeSpot(x, y, z, 1, 6)
    if not fx then fx, fy, fz = x, y, floor(z) end
    if o.stopMove then o.stopMove() end
    o.goal, o.path, o.order = nil, nil, nil          -- \228\186\186\233\131\189\232\162\171\230\142\165\229\136\176\228\189\160\232\186\171\233\130\138\228\186\134\239\188\140\228\185\139\229\137\141\230\180\190\228\187\150\229\142\187\231\154\132\229\156\176\230\150\185\229\176\177\228\184\141\231\174\151\228\186\134
    pcall(function() n:setPath2(nil) end)
    NPC.place(n, fx, fy, fz)
end

local function dist2d(ax, ay, bx, by)
    local dx, dy = ax - bx, ay - by
    return sqrt(dx * dx + dy * dy)
end
NPC.dist2d = dist2d

function NPC.upkeep(me, t)
    if me:isDead() then return end
    local mx, my, mz = me:getX(), me:getY(), me:getZ()
    local list = ET.followers(me)
    -- \232\183\159\233\154\168\231\154\132\228\186\186\229\156\168\228\189\160\232\186\171\233\130\138\229\144\132\230\156\137\229\144\132\231\154\132\231\171\153\228\189\141
    local slot = 0
    for _, f in ipairs(list) do
        local o = ET.fobj[f.uid]
        if o and o.z and f.mode == "follow" and NPC.isMine(f) then slot = slot + 1; o.slot = slot end
    end
    local spawned, filed = false, false
    for i = #list, 1, -1 do
        local f = list[i]
        local o = ET.fobj[f.uid]
        if o and o.z then
            local n = o.z
            if not n:isDead() then
                if not f.temp then
                    NPC.rememberPos(o)
                    -- \230\150\176\228\190\134\231\154\132\228\186\186\233\166\172\228\184\138\229\133\136\229\173\152\228\184\128\228\187\189\230\150\135\228\187\182\239\188\140\229\144\141\229\150\174\232\163\161\230\137\141\230\156\131\232\168\152\228\184\139\227\128\140\230\156\137\229\173\152\230\170\148\227\128\141
                    if not f.saved and not filed and t - o.born > 1500 and t >= (o.nextFile or 0) then
                        filed, o.nextFile = true, t + 60000
                        NPC.saveBody(o)
                    end
                end
                local d = dist2d(n:getX(), n:getY(), mx, my)
                local lost = o.offMap and t - o.offMap > 1500
                if f.temp and (d > 95 or lost) then            -- \232\183\175\233\129\142\231\154\132\228\186\186\232\181\176\233\129\160\228\186\134\229\176\177\228\184\141\231\174\161\228\186\134
                    ET.deleteFollower(me, f.uid, true)
                elseif f.mode == "follow" and NPC.isMine(f) then
                    local v = me:getVehicle()
                    if (d > NPC.TELEPORT_DIST or lost) and not n:getVehicle() then
                        if not v then NPC.teleportNear(o, mx, my, mz)
                        elseif not NPC.board(o, v) and v:getCurrentSpeedKmHour() < 5 then NPC.teleportNear(o, mx, my, mz) end
                    end
                elseif (d > NPC.SLEEP_DIST or lost) and not n:getVehicle() then
                    NPC.saveBody(o)
                    ET.removeFollowerObj(f.uid)
                    o.away = true
                end
            end
        elseif not spawned then
            o = o or {}
            ET.fobj[f.uid] = o
            o.f, o.uid = f, f.uid
            local p = f.pos
            if f.downed then
                if f.autoRevive and o.respawnAt and t >= o.respawnAt then
                    NPC.revive(me, f)
                    spawned = true
                end
            elseif o.respawnAt and t < o.respawnAt then
                -- \233\130\132\230\178\146\229\136\176\230\153\130\233\150\147
            elseif f.mode ~= "follow" and p then
                if dist2d(p[1], p[2], mx, my) < NPC.WAKE_DIST and getCell():getGridSquare(floor(p[1]), floor(p[2]), p[3]) then
                    NPC.spawn(me, f, p[1], p[2], p[3])
                    spawned = true
                else
                    o.away = true
                end
            elseif not me:getVehicle() or me:getVehicle():getCurrentSpeedKmHour() < 5 then
                local x, y, z = nil, nil, nil
                if p and p[3] == floor(mz) and dist2d(p[1], p[2], mx, my) < 25 then x, y, z = p[1], p[2], p[3] end
                if not x then x, y, z = NPC.freeSpot(mx, my, mz, 2, 7) end
                NPC.spawn(me, f, x or mx, y or my, z or mz)
                spawned = true
            end
        end
    end
end

-- \229\128\146\228\184\139\228\186\134
function NPC.onDeath(o, t)
    local f, n = o.f, o.z
    f.downed = true
    f.deadCount = (f.deadCount or 0) + 1
    f.pos = { n:getX(), n:getY(), floor(n:getZ()) }
    o.goal, o.tgt, o.face, o.swap = nil, nil, nil, nil
    f.kills = (f.kills or 0) + (n:getZombieKills() - (o.kills0 or 0))
    o.kills0 = n:getZombieKills()
    -- \228\184\141\232\174\138\230\174\173\229\177\141\227\128\129\230\136\150\232\128\133\231\173\137\228\184\128\228\184\139\230\156\131\229\155\158\228\190\134\231\154\132\228\186\186\239\188\154\230\184\133\230\142\137\230\132\159\230\159\147\239\188\140\229\177\141\233\171\148\229\176\177\228\184\141\230\156\131\231\171\153\232\181\183\228\190\134\230\138\138\230\157\177\232\165\191\229\184\182\232\181\176
    local back = f.autoRevive and NPC.isMine(f)
    if f.zombify == false or back then NPC.cure(n) end
    if NPC.isMine(f) and NPC.me then
        if back then
            o.respawnAt = t + max(1, f.reviveDelay or 10) * 1000
            warn(NPC.me, f.name .. _L(" \229\128\146\228\184\139\228\186\134\239\188\140", 1852) .. floor(f.reviveDelay or 10) .. _L(" \231\167\146\229\190\140\229\155\158\228\190\134", 1853))
        else
            warn(NPC.me, f.name .. _L(" \233\153\163\228\186\161\228\186\134", 1854))
        end
    end
    NPC.updatePvp()
end

-- \229\177\141\233\171\148\229\183\178\231\182\147\231\171\153\232\181\183\228\190\134\232\174\138\230\136\144\230\174\173\229\177\141\239\188\154\229\174\185\229\153\168\230\149\180\229\128\139\230\144\172\229\136\176\228\186\134\233\130\163\229\143\170\230\174\173\229\177\141\232\186\171\228\184\138\239\188\140\230\140\137\229\174\185\229\153\168\230\138\138\229\174\131\230\137\190\229\135\186\228\190\134
local function risenFrom(box)
    local list = getCell():getZombieList()
    for i = 0, list:size() - 1 do
        if list:get(i):getInventory() == box then return list:get(i) end
    end
end

-- \233\135\141\233\128\178\233\129\138\230\136\178\228\187\165\229\190\140\230\178\146\230\156\137\232\168\152\233\140\132\228\186\134\239\188\154\229\156\168\228\187\150\229\128\146\228\184\139\231\154\132\229\156\176\230\150\185\230\140\137\232\168\152\232\153\159\230\137\190\239\188\136\229\177\141\233\171\148\230\156\131\229\184\182\232\145\151\228\187\150\232\186\171\228\184\138\231\154\132\232\168\152\232\153\159\239\188\137
local function corpseOf(f)
    local p = f.pos
    if not p then return nil end
    for x = floor(p[1]) - 1, floor(p[1]) + 1 do for y = floor(p[2]) - 1, floor(p[2]) + 1 do
        local sq = getCell():getGridSquare(x, y, p[3])
        local list = sq and sq:getDeadBodys()
        for i = 0, (list and list:size() or 0) - 1 do
            if f.sid and list:get(i):getModData().ET_sid == f.sid then return list:get(i) end
        end
    end end
end

-- \229\190\169\230\180\187\239\188\154\230\138\138\229\177\141\233\171\148\232\186\171\228\184\138\228\189\160\231\181\166\228\187\150\231\154\132\230\157\177\232\165\191\229\184\182\229\155\158\228\190\134\239\188\136\231\169\191\232\145\151\231\154\132\231\133\167\230\168\163\231\169\191\228\184\138\239\188\137\239\188\140\229\134\141\229\129\154\228\184\128\229\128\139\230\150\176\232\186\171\233\171\148
function NPC.revive(player, f)
    local o = ET.fobj[f.uid]
    local corpse, box = o and o.corpse or corpseOf(f), o and o.corpseBox
    if o then o.corpse, o.corpseBox, o.respawnAt = nil, nil, nil end
    local risen = nil
    if corpse and not corpse:getContainer() then risen = box and risenFrom(box) end
    local holder = risen or (corpse and corpse:getContainer() and corpse)      -- \230\157\177\232\165\191\231\143\190\229\156\168\229\156\168\232\170\176\232\186\171\228\184\138
    f.downed = nil
    f.saved = (corpse == nil) and f.saved or nil
    f.healOnLoad = f.saved             -- \229\190\158\229\173\152\230\170\148\230\150\135\228\187\182\230\129\162\229\190\169\231\154\132\232\186\171\233\171\148\229\143\175\232\131\189\229\184\182\232\145\151\232\135\168\230\173\187\229\137\141\231\154\132\229\130\183
    local x, y, z = NPC.freeSpot(player:getX(), player:getY(), player:getZ(), 2, 6)
    local keepOutfit, items, worn = f.outfit, nil, {}
    if holder then
        pcall(function()
            items = ownThings((risen and risen:getInventory() or corpse:getContainer()):getItems())
            local wi = holder:getWornItems()
            for i = 0, wi:size() - 1 do worn[wi:getItemByIndex(i)] = true end
        end)
    end
    local newO = NPC.spawn(player, f, x or player:getX(), y or player:getY(), z or player:getZ())
    f.outfit = keepOutfit
    if not newO then return nil end
    if holder then
        pcall(function()
            local inv = newO.z:getInventory()
            for _, it in ipairs(items or {}) do
                local src = it:getContainer()
                if src then
                    src:Remove(it)
                    inv:AddItem(it)
                    if worn[it] then NPC.wear(newO, it) end
                end
            end
            if risen then risen:removeFromWorld(); risen:removeFromSquare(); return end
            local sq = corpse:getSquare()
            if sq then sq:removeCorpse(corpse, false) end
        end)
    end
    say(player, f.name .. _L(" \229\155\158\228\190\134\228\186\134", 1855), 140, 220, 255)
    return newO
end

-- \228\187\150\232\166\129\233\155\162\233\150\139\239\188\136\230\136\150\230\143\155\230\150\176\232\186\171\233\171\148\239\188\137\228\186\134\239\188\154\228\189\160\231\181\166\233\129\142\228\187\150\231\154\132\230\157\177\232\165\191\230\148\190\229\155\158\228\189\160\232\131\140\229\140\133\239\188\140\228\191\174\230\148\185\229\153\168\231\153\188\231\154\132\232\183\159\232\145\151\228\187\150\232\181\176\227\128\130\232\191\148\229\155\158\230\148\190\229\155\158\228\186\134\229\185\190\228\187\182\227\128\130
-- \229\128\146\228\184\139\231\154\132\228\186\186\229\190\158\229\177\141\233\171\148\228\184\138\230\139\191\239\188\155\232\181\176\233\129\160\232\162\171\230\148\182\232\181\183\228\190\134\231\154\132\228\186\186\230\157\177\232\165\191\229\156\168\228\187\150\231\154\132\229\173\152\230\170\148\232\163\161\239\188\140\229\133\136\230\138\138\228\187\150\230\148\190\229\135\186\228\190\134\229\134\141\230\139\191
function NPC.returnThings(player, f)
    if f.temp or not NPC.isMine(f) then return 0 end
    local o = ET.fobj[f.uid]
    local n = o and o.z
    local box
    if f.downed or (n and n:isDead()) then
        local body = o and o.corpse or corpseOf(f)
        box = body and (body:getContainer() or (o and o.corpseBox))
    else
        if not n and f.saved then
            o = NPC.spawn(player, f, player:getX(), player:getY(), player:getZ())
            n = o and o.z
        end
        box = n and n:getInventory()
    end
    if not box then return 0 end
    local list, inv = ownThings(box:getItems()), player:getInventory()
    for _, it in ipairs(list) do
        if n and not n:isDead() then NPC.unequip(n, it) end
        NPC.restoreNoise(it)
        it:getContainer():Remove(it)
        ET.freshId(inv, it)
        inv:AddItem(it)
    end
    return #list
end
function NPC.backText(n) return n > 0 and (_L("\239\188\140\228\189\160\231\181\166\233\129\142\231\154\132 ", 1856) .. n .. _L(" \228\187\182\230\157\177\232\165\191\230\148\190\229\155\158\228\189\160\232\131\140\229\140\133\228\186\134", 1857)) or "" end

-- \229\177\141\233\171\148\231\148\159\230\136\144\230\153\130\232\168\152\228\184\139\228\190\134\239\188\140\229\190\169\230\180\187\230\153\130\229\165\189\230\138\138\230\157\177\232\165\191\229\184\182\229\155\158\228\190\134
local function onDeadBody(body)
    if not body or body:isZombie() then return end
    local uid = body:getModData().ET_uid
    local o = uid and ET.fobj[uid]
    if o and o.z and o.z:isDead() then o.corpse, o.corpseBox = body, body:getContainer() end
end

-- =====================================================================
-- \229\176\141\229\164\150\231\154\132\230\147\141\228\189\156\239\188\136\233\160\129\233\157\162\227\128\129\231\134\177\233\141\181\227\128\129\229\143\179\233\141\181\232\143\156\229\150\174\233\131\189\232\181\176\233\128\153\232\163\161\239\188\137
-- =====================================================================
function NPC.create(player, opts)
    local list = ET.followers(player)
    local f = {}
    for k, v in pairs(NPC.DEFAULT) do f[k] = v end
    for k, v in pairs(opts or {}) do f[k] = v end
    f.uid = NPC.newUid(player)
    f._v = NPC.VER
    f.name = f.name or (NPC.ROLE_CN[f.role] .. " " .. f.uid)
    table.insert(list, f)
    return f
end

function ET.addFollower(player, opts)
    local d = data(player)
    d.mateNo = (d.mateNo or #NPC.byRole(player, "mate")) + 1
    opts = opts or {}
    opts.name = opts.name or (_L("\232\183\159\231\143\173 ", 1858) .. d.mateNo)
    local f = NPC.create(player, opts)
    local x, y, z = NPC.freeSpot(player:getX(), player:getY(), player:getZ(), 2, 6)
    local o = NPC.spawn(player, f, x, y, z)
    if o then say(player, f.name .. _L(" \228\190\134\228\186\134", 1859)); NPC.greet(o) end
    return f
end

function ET.deleteFollower(player, uid, silent)
    local f, i = NPC.find(player, uid)
    if not f then return 0 end
    local back = 0
    U.try(function() back = NPC.returnThings(player, f) end)
    ET.removeFollowerObj(uid)
    ET.fobj[uid] = nil
    table.remove(ET.followers(player), i)
    if not silent then say(player, f.name .. _L(" \229\183\178\233\155\162\233\150\139", 1860) .. NPC.backText(back)) end
    return back
end

function ET.cloneFollower(player, src)
    local opts = {}
    for k, v in pairs(src) do
        if k ~= "uid" and k ~= "pos" and k ~= "homePos" and k ~= "downed" and k ~= "saved" and k ~= "kills"
            and k ~= "deadCount" and k ~= "gifts" and type(v) ~= "table" then opts[k] = v end
    end
    opts.name = src.name .. _L(" \229\137\175\230\156\172", 1861)
    return ET.addFollower(player, opts)
end

-- \233\135\141\230\150\176\229\129\154\228\184\128\229\128\139\232\186\171\233\171\148\239\188\136\230\143\155\229\164\150\232\167\128\227\128\129\230\143\155\230\128\167\229\136\165\230\153\130\231\148\168\239\188\137\239\188\155\232\131\140\229\140\133\232\163\161\228\189\160\231\181\166\231\154\132\230\157\177\232\165\191\230\156\131\229\184\182\233\129\142\229\142\187
function NPC.rebuild(player, f)
    local o = ET.fobj[f.uid]
    local n = o and o.z
    if not n or n:isDead() then NPC.later(player, f, "gender"); return nil end
    local x, y, z = n:getX(), n:getY(), n:getZ()
    local keep, worn = ownThings(n:getInventory():getItems()), {}
    for _, it in ipairs(keep) do
        worn[it] = n:isEquippedClothing(it)
        NPC.unequip(n, it)
        it:getContainer():Remove(it)
    end
    f.saved = nil
    local no = NPC.spawn(player, f, x, y, z)
    if no then
        for _, it in ipairs(keep) do
            no.z:getInventory():AddItem(it)
            if worn[it] then NPC.wear(no, it) end
        end
    end
    return no
end

function ET.respawnFollower(player, f)
    local back = 0
    U.try(function() back = NPC.returnThings(player, f) end)
    f.saved, f.downed, f.pos = nil, nil, nil
    local x, y, z = NPC.freeSpot(player:getX(), player:getY(), player:getZ(), 2, 6)
    if NPC.spawn(player, f, x, y, z) then say(player, f.name .. _L(" \229\183\178\233\135\141\230\150\176\231\148\159\230\136\144", 1862) .. NPC.backText(back)) end
end

-- \229\173\152\230\170\148 / \233\128\128\229\135\186\229\137\141\239\188\154\230\175\143\229\128\139\228\186\186\229\173\152\230\136\144\230\150\135\228\187\182\239\188\140\228\189\141\231\189\174\232\168\152\233\128\178\232\168\173\231\189\174
function NPC.saveAll()
    for _, o in ipairs(NPC.live) do
        if o.z and not o.z:isDead() and not o.f.temp then NPC.saveBody(o) end
    end
end

-- \233\128\178\233\129\138\230\136\178 / \230\143\155\228\186\134\230\150\176\232\167\146\232\137\178\239\188\154\230\140\137\232\168\173\231\189\174\232\163\161\231\154\132\228\189\141\231\189\174\233\153\184\231\186\140\230\148\190\229\135\186\228\190\134\239\188\136NPC.upkeep \230\175\143\230\172\161\230\148\190\228\184\128\229\128\139\239\188\137
function NPC.startAll(player, delay)
    NPC.me = player
    if #NPC.live > 0 then NPC.saveAll(); NPC.clearAll() end       -- \233\130\132\230\156\137\228\186\186\229\156\168\228\184\150\231\149\140\232\163\161\239\188\154\229\133\136\230\148\182\229\165\189\239\188\140\229\133\141\229\190\151\228\184\128\228\186\186\232\174\138\229\133\169\229\128\139
    local list = ET.followers(player)
    for i = #list, 1, -1 do if list[i].temp then table.remove(list, i) end end
    for i, f in ipairs(list) do
        local o = { f = f, uid = f.uid, respawnAt = now() + (delay or 2500) + i * 150 }
        if f.downed and f.autoRevive == false then o.respawnAt = nil end
        ET.fobj[f.uid] = o
    end
end

function NPC.clearAll()
    for uid in pairs(ET.fobj) do ET.removeFollowerObj(uid) end
    ET.fobj = {}
    NPC.live, NPC.byBody = {}, {}
end

Events.OnTickEvenPaused.Add(ET._guarded(_L("NPC \229\185\128\233\150\139\229\167\139", 1863), onFrameStart, "trainer"))
Events.OnPlayerUpdate.Add(ET._guarded(_L("NPC \230\155\180\230\150\176", 1864), onPlayerUpdate, "trainer"))
Events.OnTick.Add(ET._guarded(_L("NPC \233\169\133\229\139\149", 1865), onTick, "trainer"))
Events.RenderOpaqueObjectsInWorld.Add(ET._guarded(_L("NPC \231\149\171\233\157\162", 1866), onRender, "trainer"))
Events.OnDeadBodySpawn.Add(ET._guarded(_L("NPC \229\177\141\233\171\148", 1867), onDeadBody, "trainer"))
Events.OnCharacterDeath.Add(ET._guarded(_L("NPC \229\128\146\228\184\139", 1868), function(c)
    local o = NPC.byBody[c]
    if o then died(o) end
end))
