-- =====================================================================
--  \232\182\133\232\131\189\229\138\155 \194\183 \231\160\180\229\163\158\239\188\154\230\175\143\230\168\163\230\157\177\232\165\191\230\140\137\230\157\144\232\179\170\227\128\129\233\135\141\233\135\143\230\156\137\232\135\170\229\183\177\231\154\132\232\128\144\228\185\133\227\128\130\230\137\147\228\184\141\229\139\149\229\176\177\232\163\130\227\128\129\230\137\147\231\169\191\229\176\177\231\162\142\239\188\155\231\137\134\230\156\131\230\149\180\233\157\162\229\128\146\239\188\140\233\155\187\231\183\154\230\161\191\227\128\129\232\183\175\231\137\140\227\128\129\230\168\185\230\156\131\229\128\146\228\184\139\228\190\134\229\163\147\230\173\187\230\174\173\229\177\141\239\188\140
--  \231\137\134\230\178\146\228\186\134\239\188\140\228\184\138\233\157\162\231\154\132\230\168\147\230\157\191\229\146\140\229\177\139\233\160\130\232\183\159\232\145\151\229\161\140\239\188\155\230\178\185\230\179\181\227\128\129\231\153\188\233\155\187\230\169\159\230\156\131\231\136\134\231\130\184\239\188\155\230\176\180\231\174\161\230\156\131\229\153\180\230\176\180\239\188\155\230\177\189\232\187\138\230\156\131\230\142\137\233\155\182\228\187\182\227\128\129\230\146\158\230\137\129\227\128\129\231\135\146\230\136\144\231\169\186\230\174\188\227\128\130\233\131\189\232\131\189\231\148\168\227\128\140\228\191\174\229\190\169\227\128\141\230\148\190\229\155\158\229\142\187
--  Project Zomboid B42
-- =====================================================================
local ES = Esper
if not ES or not ES.phys then return end
local PH, FX, Z = ES.phys, ES.fx, ES.z
local T, S = FX.T, FX.S
local floor, sin, cos, sqrt, abs, max, min, pi = math.floor, math.sin, math.cos, math.sqrt, math.abs, math.max, math.min, math.pi
local TAU = pi * 2
local rnd, rint = FX.rnd, FX.rint
local F = IsoFlagType
local function grid(x, y, z) return getCell():getGridSquare(x, y, z) end
-- \229\190\158\229\156\176\229\156\150\228\184\138\229\142\187\230\142\137\227\128\130\229\164\167\228\187\182\229\174\182\229\133\183\231\188\186\228\186\134\228\184\128\229\161\138\228\187\165\229\190\140\239\188\140\233\129\138\230\136\178\232\135\170\229\183\177\231\154\132\232\190\166\230\179\149\229\176\177\229\142\187\228\184\141\230\142\137\229\137\169\228\184\139\231\154\132\239\188\140\232\166\129\231\161\172\230\139\191
local function del(sq, o)
    sq:transmitRemoveItemFromSquare(o)
    if sq:getObjects():contains(o) then sq:RemoveTileObject(o, false) end
end

-- =====================================================================
-- \229\168\129\229\138\155\239\188\154\232\131\189\229\138\155\231\173\137\231\180\154 -> \229\176\141\230\157\177\232\165\191\231\154\132\231\160\180\229\163\158\229\138\155\227\128\130\230\157\177\232\165\191\231\154\132\232\128\144\228\185\133\232\166\139\228\184\139\233\157\162
-- =====================================================================
--               F  E  D  C  B   A   S   \233\157\158\229\135\161 \229\130\179\232\170\170 \231\165\158   \231\179\187\231\181\177
local FORCE = { 0, 0, 5, 9, 16, 26, 44, 75, 120, 240, 1000000 }
function PH.force(lv) return FORCE[max(1, min(11, floor(lv)))] end

-- =====================================================================
-- \232\170\141\230\157\177\232\165\191\239\188\154\230\157\144\232\179\170\227\128\129\232\128\144\228\185\133\227\128\129\229\164\154\233\135\141\227\128\129\230\142\155\229\156\168\229\147\170\233\157\162\231\137\134\228\184\138
-- =====================================================================
-- \233\129\138\230\136\178\232\135\170\229\183\177\231\181\166\232\178\188\229\156\150\230\168\153\231\154\132\230\157\144\232\179\170 -> { \230\128\142\233\186\188\231\162\142, \232\128\144\228\185\133 }
local KIND = {
    Concrete = { "stone", 18 }, Stone = { "stone", 17 }, Cinderblock = { "stone", 15 }, Brick = { "stone", 14 },
    Plaster = { "plaster", 9 }, Wood = { "wood", 6 }, Wood_Solid = { "wood", 9 },
    Metal_Light = { "metal", 7 }, Metal = { "metal", 10 }, Metal_Large = { "metal", 17 }, Metal_Solid = { "metal", 18 },
    Glass_Light = { "glass", 1 }, Glass = { "glass", 1.5 }, Glass_Solid = { "glass", 4 },
    Plastic = { "plastic", 3 }, Ceramic = { "ceramic", 4 }, Fabric = { "cloth", 2.5 }, Grass = { "leaf", 0.5 },
}
local STUFF = {
    Wood = { "wood", 5 }, Log = { "wood", 9 }, Nails = { "wood", 5 }, Door = { "wood", 6 }, MetalPlates = { "metal", 10 }, MetalBars = { "metal", 9 }, MetalPipe = { "metal", 8 }, Pipes = { "metal", 7 },
    SmallMetalPlates = { "metal", 7 }, MetalScrap = { "metal", 7 }, AluminumScrap = { "metal", 5 }, Steel = { "metal", 12 }, Fridge = { "metal", 9 }, Mechanical = { "metal", 10 }, MetalWire = { "metal", 4 }, Electric = { "metal", 5 },
    Fabric = { "cloth", 2.5 }, Leather = { "cloth", 3 }, Foam = { "cloth", 2 }, Paper = { "paper", 0.6 }, Brick = { "stone", 12 }, Stone = { "stone", 14 }, Natural = { "leaf", 1 }, Plumbing = { "ceramic", 5 }, Sink = { "ceramic", 5 },
    Glass = { "glass", 1.5 }, PlasticHard = { "plastic", 3 }, Plastic = { "plastic", 2 }, PlasticBag = { "plastic", 1 },
}
local PLANTS = { "vegetation_", "newgrass", "f_bushes", "d_plants", "d_generic", "flowerbed", "floorleaves", "wallvines", "plants_" }
local function has(low, list) for _, k in ipairs(list) do if low:find(k, 1, true) then return true end end return false end
local function sideOf(o, pr)
    if instanceof(o, "IsoDoor") or instanceof(o, "IsoWindow") then return o:getNorth() and "N" or "W" end
    if instanceof(o, "IsoThumpable") and (o:isDoor() or o:isWindow() or o:isWall()) then return o:getNorth() and "N" or "W" end
    if pr:has(F.WallNW) then return "NW" end
    if pr:has(F.WallN) or pr:has(F.WallNTrans) or pr:has(F.DoorWallN) or pr:has(F.WindowN) or pr:has(F.windowN) or pr:has(F.HoppableN) or pr:has(F.TallHoppableN) or pr:has(F.cutN) or pr:has(F.collideN) then return "N" end
    if pr:has(F.WallW) or pr:has(F.WallWTrans) or pr:has(F.DoorWallW) or pr:has(F.WindowW) or pr:has(F.windowW) or pr:has(F.HoppableW) or pr:has(F.TallHoppableW) or pr:has(F.cutW) or pr:has(F.collideW) then return "W" end
end
PH.sideOf = sideOf
local function study(o, n)
    local pr = o:getProperties()
    if not pr or pr:has(F.water) then return false end
    local low = n:lower()
    local tx = getTexture(n)
    local q = { name = n, kg = (tonumber(pr:get("PickUpWeight") or "") or 0) / 10, tall = tx and tx:getHeight() or 0, wide = tx and tx:getWidth() or 0 }
    local mt, m1, m2, m3 = pr:get("MaterialType"), pr:get("Material"), pr:get("Material2"), pr:get("Material3")
    local k = mt and KIND[mt] or m1 and STUFF[m1] or m2 and STUFF[m2] or nil
    local move = pr:get("MoveType")
    q.elec = m1 == "Electric" or m2 == "Electric" or m3 == "Electric"
    q.wet = pr:has("waterAmount") or low:find("hydrant", 1, true) ~= nil
    q.fuel = pr:has("fuelAmount")
    q.solid = pr:has(F.solid) or pr:has(F.solidtrans)
    q.multi = o:getSprite():getSpriteGrid() ~= nil
    -- \230\142\155\229\156\168\231\137\134\228\184\138\231\154\132\230\156\157\229\147\170\233\130\138\239\188\140\229\176\177\230\142\155\229\156\168\229\176\141\233\157\162\233\130\163\229\160\181\231\137\134\228\184\138\239\188\155\229\144\138\229\156\168\229\164\169\232\138\177\230\157\191\228\184\138\231\154\132\232\183\159\232\145\151\229\164\169\232\138\177\230\157\191\230\142\137
    if move == "WallObject" then q.hang = pr:get("Facing") elseif pr:has(F.attachedN) then q.hang = "S" elseif pr:has(F.attachedW) then q.hang = "E" elseif pr:has(F.attachedS) then q.hang = "N" elseif pr:has(F.attachedE) then q.hang = "W" end
    q.ceil = not q.hang and low:find("lighting_indoor", 1, true) ~= nil and pr:has("IsHigh")
    if instanceof(o, "IsoTree") then q.kind, q.mat, q.hp = "tree", "wood", 7 + min(8, o:getSize()) * 2.2; return q end
    if o:isStairsObject() then q.kind, q.mat, q.hp = "stairs", k and k[1] or "wood", 26; return q end
    if pr:has(F.solidfloor) then q.kind, q.mat, q.hp = "floor", k and k[1] == "stone" and "stone" or "wall", 14; return q end
    if move == "FloorRug" then q.kind, q.mat, q.hp = "deco", "cloth", 1; return q end
    if instanceof(o, "IsoWindow") then q.kind, q.mat, q.hp, q.side = "glass", "glass", 1.4, sideOf(o, pr); return q end
    if instanceof(o, "IsoCurtain") then q.kind, q.mat, q.hp, q.side = "curtain", "cloth", 1, nil; return q end
    if pr:has(F.vegitation) or move == "Vegitation" or has(low, PLANTS) then q.kind, q.mat, q.hp = "plant", "leaf", pr:has("Bush") and 2.5 or 0.6; return q end
    if low:find("trash_0", 1, true) or low:find("d_trash", 1, true) or low:find("papernotice", 1, true) or low:find("poster", 1, true) then q.kind, q.mat, q.hp = "deco", "paper", 0.5; return q end
    if low:find("doors_frames", 1, true) or low:find("detailing", 1, true) then q.kind, q.mat, q.hp = "deco", k and k[1] or "wood", 3; return q end
    if low:find("brokenglass", 1, true) then q.kind, q.mat, q.hp = "deco", "glass", 0.4; return q end
    q.side = sideOf(o, pr)
    local door = instanceof(o, "IsoDoor") or instanceof(o, "IsoThumpable") and o:isDoor()
    if not k then
        if low:find("glass", 1, true) then k = KIND.Glass
        elseif has(low, { "metal", "appliance", "industr", "garage", "wire", "military", "security", "street_", "signs_", "lighting", "ventilation", "machine" }) then k = KIND.Metal_Light
        elseif q.side and has(low, { "brick", "stone", "concrete", "exterior", "commercial" }) then k = KIND.Brick
        elseif q.side and has(low, { "interior" }) then k = KIND.Plaster
        elseif has(low, { "bathroom", "sinks", "toilet" }) then k = KIND.Ceramic
        elseif low:find("roofs_", 1, true) then k = KIND.Wood
        else k = KIND.Wood end
    end
    q.mat = k[1]
    if door then q.kind, q.hp = "door", k[2] * 0.85
    elseif q.side then
        if pr:has(F.HoppableN) or pr:has(F.HoppableW) or pr:has(F.TallHoppableN) or pr:has(F.TallHoppableW) then q.kind, q.hp = "fence", k[2] * 0.75
        else
            q.kind, q.hp = "wall", k[2] * 1.2
            -- \229\143\170\230\152\175\232\178\188\229\156\168\231\137\134\228\184\138\231\154\132\231\183\154\230\162\157\227\128\129\232\163\157\233\163\190\239\188\140\228\184\141\230\152\175\232\131\189\230\147\139\232\183\175\231\154\132\231\137\134
            if not (pr:has(F.WallN) or pr:has(F.WallW) or pr:has(F.WallNW) or pr:has(F.WallNTrans) or pr:has(F.WallWTrans) or pr:has(F.DoorWallN) or pr:has(F.DoorWallW) or pr:has(F.WindowN) or pr:has(F.WindowW) or pr:has(F.cutN) or pr:has(F.cutW)) then q.kind, q.hp = "trim", k[2] * 0.6 end
            if q.mat == "cloth" or q.mat == "leaf" then q.mat = "wood" end
        end
    elseif q.solid or o:getContainer() or q.tall >= 150 then q.kind, q.hp = "stuff", k[2] * (0.55 + min(1.7, q.kg / 40)) + (q.solid and q.kg == 0 and 2 or 0)
    else q.kind, q.hp = "deco", k[2] * 0.45 end
    return q
end
local INFO, INFOT = {}, {}
local NEVER = { "IsoWorldInventoryObject", "IsoMovingObject", "IsoDeadBody", "IsoFire", "IsoHutch", "IsoTrap", "IsoBarricade", "IsoCarBatteryCharger", "IsoFeedingTrough" }
local badClass = {}
local function infoOf(o)
    local sp = o:getSprite()
    local n = sp and sp:getName()
    if not n then return nil end
    local c = instanceof(o, "IsoThumpable") and INFOT or INFO
    local q = c[n]
    if q == nil then
        for _, k in ipairs(NEVER) do if instanceof(o, k) then return nil end end
        q = study(o, n)
        c[n] = q
    elseif q and q.kind ~= "floor" and q.kind ~= "plant" and (instanceof(o, "IsoWorldInventoryObject") or instanceof(o, "IsoHutch") or instanceof(o, "IsoTrap")) then return nil end
    return q or nil
end
PH.infoOf = infoOf

--@@world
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
--@@world end
local marks, wrecks, lost, hurt, nHurt = {}, {}, {}, {}, 0
-- \232\131\189\230\148\190\229\155\158\229\142\187\229\185\190\228\187\182\239\188\136sec\239\188\154\229\143\170\231\174\151\230\156\128\232\191\145\229\185\190\231\167\146\230\137\147\231\162\142\231\154\132\239\188\137
function PH.broken(sec)
    if ES.mp then return PH.mpBroken end
    local n, now = 0, ES.clock()
    for _, q in ipairs(PH.log) do if not sec or now - q.t <= sec then n = n + #q.gone end end
    for _, q in ipairs(wrecks) do if not sec or now - q.t <= sec then n = n + 1 end end
    return n
end
--@@put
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
--@@put end
local putSafe = ES.guard(_L("\228\191\174\231\137\134", 2687), put)
-- \230\136\145\232\178\188\228\184\138\229\142\187\231\154\132\232\163\130\231\180\139\230\139\191\230\142\137
local function unmark(o, n)
    local l = o:getAttachedAnimSprite()
    if not l then return end
    for i = l:size() - 1, 0, -1 do local e = l:get(i); local s = e:getParentSprite(); if s and s:getName() == n then l:remove(i) end end
    if o:getSquare() then o:invalidateRenderChunkLevel(FBORenderChunk.DIRTY_REDRAW) end
end
-- \229\133\168\233\131\168\230\148\190\229\155\158\229\142\159\228\189\141\239\188\140\229\190\140\231\162\142\231\154\132\229\133\136\228\191\174\227\128\130\230\178\146\232\188\137\229\133\165\231\154\132\229\156\176\230\150\185\239\188\136\232\181\176\233\129\160\228\186\134\239\188\137\229\133\136\231\149\153\232\145\151\239\188\140\229\155\158\228\190\134\229\134\141\228\191\174\227\128\130\232\191\148\229\155\158\228\191\174\228\186\134\229\185\190\228\187\182
function PH.repair(sec)
    local p, now, cell = ES.me(), ES.clock(), getCell()
    if not p then return 0 end
    if ES.mp then
        for i = #marks, 1, -1 do pcall(unmark, marks[i].o, marks[i].n); marks[i] = nil end
        local n = PH.mpBroken
        lost, hurt, nHurt, pend = {}, {}, 0, {}
        ES.send("repair", { sec = sec })
        return n, 0
    end
    local keep, last, n, far = {}, {}, 0, 0
    for i = #marks, 1, -1 do local m = marks[i]; if not sec or now - m.t <= sec then pcall(unmark, m.o, m.n); table.remove(marks, i) end end
    if not sec then hurt, nHurt = {}, 0 end
    lost = {}
    for i = #wrecks, 1, -1 do local w = wrecks[i]; if not sec or now - w.t <= sec then if PH.carBack and PH.carBack(w) then n = n + 1; table.remove(wrecks, i) end end end
    for i = #PH.log, 1, -1 do
        local q = PH.log[i]
        local sq = (not sec or now - q.t <= sec) and cell:getGridSquare(q.x, q.y, q.z) or nil
        if not sq then table.insert(keep, 1, q); if not sec then far = far + #q.gone end
        else
            local key = q.z * 1e10 + q.x * 100000 + q.y
            local wait = max(min(2.2, sqrt((q.x - p:getX()) ^ 2 + (q.y - p:getY()) ^ 2) * 0.07 + q.z * 0.12), (last[key] or -1) + 0.05)
            last[key] = wait
            for _, g in ipairs(q.gone) do
                n = n + 1
                hurt[g.o] = nil
                local pr = g.o:getProperties()
                local s = pr and sideOf(g.o, pr)
                if pr and pr:has(F.solidfloor) then s = "F" end
                if s == "NW" then PH.assemble(g.o, "N", sq, wait, 0.9); PH.assemble(g.o, "W", sq, wait, 0.9) elseif pr and not pr:has(F.vegitation) then PH.assemble(g.o, s, sq, wait, 0.9) end
            end
            ES.after(wait + 0.9, function()
                putSafe(q)
                FX.ring(q.x + 0.5, q.y + 0.5, q.z, 0.1, 0.8, 0.35, { 1, 0.86, 0.45 }, 0, 0.7)
            end)
        end
    end
    PH.log = keep
    if n > 0 then FX.sound("timego", p:getX(), p:getY(), p:getZ()) end
    return n, far
end

-- =====================================================================
-- \230\137\147\232\163\130\239\188\154\230\178\146\230\137\147\231\169\191\231\154\132\231\137\134\231\149\153\228\184\139\232\163\130\231\180\139\239\188\136\233\129\138\230\136\178\232\135\170\229\183\177\231\154\132\232\163\130\231\180\139\232\178\188\229\156\150\239\188\137\239\188\140\228\184\139\230\172\161\230\155\180\229\174\185\230\152\147\230\137\147\231\169\191
-- =====================================================================
local CRACK = { W = { { 47, 54, 27, 19, 28 }, { 37, 18, 20, 1, 46 } }, N = { { 13, 69, 59, 22 }, { 40, 49, 5, 14 } } }
local cracked = {}
local function stick(o, n)
    o:addAttachedAnimSpriteByName(n)
    o:invalidateRenderChunkLevel(FBORenderChunk.DIRTY_REDRAW)
    marks[#marks + 1] = { o = o, n = n, t = ES.clock() }
    if #marks > 900 then table.remove(marks, 1) end
end
local function crack(o, q, left)
    if q.kind ~= "wall" or q.mat == "glass" or q.mat == "metal" then return end
    local st = left < 0.45 and 2 or 1
    if (cracked[o] or 0) >= st then return end
    cracked[o] = st
    for _, s in ipairs(q.side == "NW" and { "N", "W" } or { q.side }) do local l = CRACK[s] and CRACK[s][st]; if l then pcall(stick, o, "d_wallcracks_1_" .. l[rint(#l)]) end end
end
local CHIP = { wall = S.earth, stone = S.earth, plaster = S.earth, wood = S.wood, metal = S.fire, glass = S.ice, ceramic = S.ice, plastic = S.ice, cloth = S.earth, paper = S.earth, leaf = S.wood }
local PUFF = { wall = { 0.74, 0.70, 0.64 }, stone = { 0.66, 0.64, 0.60 }, plaster = { 0.90, 0.88, 0.84 }, wood = { 0.62, 0.54, 0.44 }, metal = { 0.42, 0.42, 0.44 }, leaf = { 0.38, 0.46, 0.26 } }
local function puff(x, y, z, mat, n)
    local c = PUFF[mat]
    if c then for _ = 1, n or 1 do FX.mist(x + rnd(-0.5, 0.5), y + rnd(-0.5, 0.5), z, c, rnd(150, 260), rnd(1.2, 2.2), 0.42) end end
end
-- \230\178\146\230\137\147\231\169\191\239\188\154\230\142\137\233\187\158\230\184\163\227\128\129\229\134\146\233\187\158\231\129\176
local function chip(q, x, y, z, k)
    FX.bits(x, y, z, CHIP[q.mat] or S.earth, { n = 2 + floor(k * 5), r = 0.3, sp = 2.4, vz = 120, up = 70, size = q.mat == "metal" and 7 or 10, life = 0.6 })
    if ZombRand(3) == 0 then puff(x, y, z, q.mat, 1) end
end

-- =====================================================================
-- \231\137\185\229\136\165\231\154\132\230\157\177\232\165\191\239\188\154\230\178\185\230\179\181\229\146\140\231\153\188\233\155\187\230\169\159\231\136\134\231\130\184\227\128\129\230\176\180\231\174\161\229\153\180\230\176\180\227\128\129\233\155\187\229\153\168\229\134\146\231\129\171\232\138\177
-- =====================================================================
PH.booms = 0
-- k\239\188\1541 = \231\153\188\233\155\187\230\169\159\239\188\1401.6 = \230\178\185\230\179\181
function PH.explode(x, y, z, k)
    if PH.booms >= 6 then return end
    PH.booms = PH.booms + 1
    ES.after(0.6, function() PH.booms = max(0, PH.booms - 1) end)
    local r = 3.2 * k
    FX.boom(x, y, z, r, S.fire, {})
    FX.flash({ 1, 0.8, 0.5 }, 0.22 * k, 0.3); FX.shake(8 * k, 0.6)
    FX.light(x, y, z, { 1, 0.62, 0.25 }, 8 + 3 * k, 0.6)
    for _, o in ipairs(Z.near(x, y, z, r * 1.15)) do Z.hurt(o.z, 3.2 * k * (1 - 0.5 * sqrt(o.d) / r), { src = { x = x, y = y }, push = 5, down = true, up = true, st = "burn", sec = 6, c = { 1, 0.7, 0.3 } }) end
    PH.blast(x, y, z, r, 7, 7)
    -- \231\135\146\228\184\128\233\153\163\239\188\140\233\187\145\231\133\153\230\187\190\230\187\190
    local n, dur = floor(5 * k), 7 + 5 * k
    for i = 1, n do
        local a, d = rnd(0, TAU), rnd(0, r * 0.45)
        ES.after(0.25 + i * 0.04, function() FX.flame(x + cos(a) * d, y + sin(a) * d, z, S.fire, rnd(110, 200) * k, dur * rnd(0.6, 1)) end)
    end
    local nt = 0
    ES.during(dur, function(_, t) if t >= nt then nt = t + 0.16; FX.mist(x + rnd(-0.6, 0.6), y + rnd(-0.6, 0.6), z, { 0.10, 0.09, 0.09 }, rnd(200, 330), rnd(2.2, 3.4), 0.55, 90) end end)
end
-- \230\150\183\228\186\134\231\154\132\230\176\180\231\174\161\239\188\154\228\184\128\232\130\161\230\176\180\229\190\128\228\184\138\229\153\180\239\188\140\230\133\162\230\133\162\229\176\143\228\184\139\229\142\187
function PH.gush(x, y, z, big)
    if (PH.gushes or 0) >= 8 then return end
    PH.gushes = (PH.gushes or 0) + 1
    local dur, nt = big and 14 or 7, 0
    ES.during(dur, function(_, t, k)
        if t < nt then return end
        nt = t + 0.05
        local v = (big and 460 or 300) * (1 - k * 0.75)
        FX.bits(x, y, z, S.water, { n = big and 3 or 2, r = 0.05, sp = 0.9, vz = v, g = 627, up = 20, size = big and 17 or 12, life = 1.1 })
        if ZombRand(5) == 0 then FX.mist(x, y, z, { 0.75, 0.85, 0.95 }, rnd(90, 160), 0.8, 0.28, v * 0.12) end
    end, function() PH.gushes = PH.gushes - 1 end)
    FX.sound("water", x, y, z)
end
local function zap(x, y, z)
    FX.bits(x, y, z, S.thunder, { n = 8, r = 0.2, sp = 3.2, vz = 170, g = 500, up = 60, size = 9, life = 0.6 })
    FX.light(x, y, z, { 0.6, 0.8, 1 }, 4, 0.08)
    if ZombRand(3) == 0 then FX.sound("arc", x, y, z) end
end

-- =====================================================================
-- \230\139\191\230\142\137\228\184\128\228\187\182
-- =====================================================================
-- \232\129\175\230\169\159\239\188\154\230\157\177\232\165\191\230\173\184\230\156\141\229\139\153\229\153\168\231\174\161\227\128\130\233\128\153\233\130\138\229\133\136\230\138\138\231\162\142\231\154\132\230\168\163\229\173\144\230\188\148\229\135\186\228\190\134\239\188\140\229\134\141\230\138\138\230\184\133\229\150\174\231\153\188\233\129\142\229\142\187\239\188\140\230\156\141\229\139\153\229\153\168\230\139\191\230\142\137\228\187\165\229\190\140\229\164\167\229\174\182\233\131\189\231\156\139\229\190\151\229\136\176
local pend = {}                                     -- \229\183\178\231\182\147\229\160\177\228\184\138\229\142\187\227\128\129\233\130\132\230\178\146\230\182\136\229\164\177\231\154\132
local function gone(o) local t = pend[o]; return t ~= nil and t > ES.clock() end
PH.mpBroken = 0
local function tell(cmd, a) PH.mpBroken = PH.mpBroken + #a.l; ES.send(cmd, a) end
local function near(list, x, y, z, r)
    for _, q in ipairs(list) do if abs(q[3] - z) < 0.9 and (q[1] - x) ^ 2 + (q[2] - y) ^ 2 < r * r then return true end end
    return false
end
-- \228\189\160\229\146\140\233\154\138\229\143\139\232\133\179\228\184\139\231\154\132\230\168\147\230\157\191\228\184\141\230\156\131\229\161\140
local function folk()
    local l, p = {}, ES.me()
    l[1] = { p:getX(), p:getY(), p:getZ() }
    local n = EndTrainer and EndTrainer.npc
    for _, q in ipairs(n and n.live or {}) do local b = q.z; if b and not b:isDead() and not q.hostile then l[#l + 1] = { b:getX(), b:getY(), b:getZ() } end end
    return l
end
-- \230\153\174\233\128\154\230\157\177\232\165\191\239\188\154\231\155\180\230\142\165\230\139\191\230\142\137\228\184\166\232\168\152\233\128\178\230\184\133\229\150\174
local function strip(o, sq, i)
    local l = sq:getObjects()
    if i >= l:size() or l:get(i) ~= o then i = l:indexOf(o) end
    if i < 0 then return false end
    if ES.mp then
        if gone(o) then return false end
        pend[o] = ES.clock() + 3
        tell("ruin", { x = sq:getX() + 0.5, y = sq:getY() + 0.5, p = 4, l = { { sq:getX(), sq:getY(), sq:getZ(), o:getSprite():getName(), 1 } } })
        return true
    end
    spill(o)
    if instanceof(o, "IsoGenerator") then o:setActivated(false); if o:isConnected() then o:setConnected(false) end end
    note({ x = sq:getX(), y = sq:getY(), z = sq:getZ(), t = ES.clock(), gone = { { o = o, i = i, sp = sq:getSpecialObjects():contains(o) } }, added = {} })
    del(sq, o)
    return true
end
local function loseWall(z, x, y) local l = lost[z]; if not l then l = {}; lost[z] = l end; l[#l + 1] = { x, y }; if #l > 700 then table.remove(l, 1) end end

-- =====================================================================
-- \229\161\140\230\168\147\239\188\154\230\175\143\229\161\138\230\168\147\230\157\191\233\157\160\228\184\139\228\184\128\229\177\164 5 \230\160\188\228\187\165\229\133\167\231\154\132\231\137\134\230\146\144\232\145\151\227\128\130\230\146\144\229\174\131\231\154\132\231\137\134\230\178\146\228\186\134\228\184\128\229\164\167\229\141\138\239\188\140\233\128\153\229\161\138\229\176\177\229\184\182\232\145\151\228\184\138\233\157\162\231\154\132\230\157\177\232\165\191\228\184\128\232\181\183\230\142\137\228\184\139\228\190\134\239\188\140\229\134\141\228\184\138\228\184\128\229\177\164\230\142\165\232\145\151\231\174\151
-- =====================================================================
-- \230\168\147\230\157\191\230\178\146\228\186\134\239\188\140\228\184\138\233\157\162\230\148\190\232\145\151\231\154\132\230\157\177\232\165\191\227\128\129\232\186\186\232\145\151\231\154\132\229\177\141\233\171\148\230\142\137\229\136\176\228\184\139\233\157\162
local function rain(sq)
    local x, y, z = sq:getX(), sq:getY(), sq:getZ()
    local l = sq:getWorldObjects()
    for i = l:size() - 1, 0, -1 do
        local o = l:get(i)
        if o and o:getItem() then local it = PH.lift(o); PH.toss(it, x + rnd(0.2, 0.8), y + rnd(0.2, 0.8), z, 6, rnd(-0.6, 0.6), rnd(-0.6, 0.6), rnd(0, 60)) end
    end
    local low = PH.landing(x, y, z - 1)
    local b = sq:getDeadBodys()
    if low then for i = b:size() - 1, 0, -1 do local d = b:get(i); sq:removeCorpse(d, false); d:setX(low:getX() + 0.5); d:setY(low:getY() + 0.5); d:setZ(low:getZ()); low:addCorpse(d, false) end end
end
local rainSafe = ES.guard(_L("\230\168\147\228\184\138\231\154\132\230\157\177\232\165\191", 2688), rain)
local function dropSquare(ix, iy, z, cx, cy, ppl)
    local sq = grid(ix, iy, z)
    if not sq or near(ppl, ix + 0.5, iy + 0.5, z, 2.1) then return false end
    local before = {}
    if ES.mp then                                      -- \229\143\170\230\188\148\229\135\186\228\190\134\239\188\140\230\139\191\230\142\137\231\154\132\228\186\139\228\186\164\231\181\166\230\156\141\229\139\153\229\153\168
        local l, n = sq:getObjects(), 0
        for i = l:size() - 1, 0, -1 do
            local o = l:get(i)
            local q = infoOf(o)
            if q and q.kind ~= "stairs" and not gone(o) then
                n = n + 1
                pend[o] = ES.clock() + 3
                if q.kind == "wall" then loseWall(z, ix + (q.side == "N" and 0.5 or 0), iy + (q.side == "W" and 0.5 or 0)) end
                if q.kind ~= "plant" then for _, s in ipairs(q.kind == "floor" and { "F" } or q.side == "NW" and { "N", "W" } or { q.side or "" }) do PH.shatter(o, s ~= "" and s or nil, cx, cy, 0, q.kind == "floor" and "stone" or q.mat, { fall = true, sq = sq, size = q.kind ~= "floor" and 40 or nil }) end end
            end
        end
        if n == 0 then return false end
        tell("drop", { l = { { ix, iy, z } } })
        ES.after(0.3, function() PH.floorGone() end)
        return true
    end
    for d = -1, 1 do snap(before, ix + d, iy, z); snap(before, ix, iy + d, z) end
    local l, n, base = sq:getObjects(), 0, nil
    for i = l:size() - 1, 0, -1 do
        if i < l:size() then
            local o = l:get(i)
            local q = infoOf(o)
            if q and q.kind ~= "stairs" then
                n = n + 1
                if q.kind == "floor" then base = o; PH.shatter(o, "F", cx, cy, 0, "stone", { fall = true, sq = sq })
                else
                    if q.kind ~= "plant" then for _, s in ipairs(q.side == "NW" and { "N", "W" } or { q.side or "" }) do PH.shatter(o, s ~= "" and s or nil, cx, cy, 0, q.mat, { fall = true, sq = sq, size = 40 }) end end
                    if q.side and q.kind ~= "trim" then if q.kind == "wall" then loseWall(z, ix + (q.side == "N" and 0.5 or 0), iy + (q.side == "W" and 0.5 or 0)) end; takeSafe(o) else spill(o); del(sq, o) end
                end
            end
        end
    end
    if base then
        del(sq, base)
        local low = grid(ix, iy, z - 1)
        local b = low and low:getObjects()
        for i = b and b:size() - 1 or -1, 0, -1 do local o = b:get(i); local q = infoOf(o); if q and q.ceil then PH.shatter(o, nil, cx, cy, 0, q.mat, { fall = true, sq = low, size = 40 }); strip(o, low, i) end end
    end
    compare(before)
    if n == 0 then return false end
    rainSafe(sq)
    PH.floorGone()
    local g = PH.landing(ix, iy, z - 1)
    if g then puff(ix + 0.5, iy + 0.5, g:getZ(), "wall", 1); ES.after(0.6, function() puff(ix + 0.5, iy + 0.5, g:getZ(), "stone", 2) end) end
    return true
end
local dropSafe = ES.guard(_L("\229\161\140\230\168\147", 2689), dropSquare)
local function holds(sq) local p = sq:getProperties(); return p:has(F.cutN) or p:has(F.WallN) or p:has(F.WallNW) or p:has(F.DoorWallN) or p:has(F.WindowN), p:has(F.cutW) or p:has(F.WallW) or p:has(F.WallNW) or p:has(F.DoorWallW) or p:has(F.WindowW) end
local SPAN = 5
local settling = {}
-- \231\156\139 z \229\177\164\228\184\138\233\157\162\233\130\163\228\184\128\229\177\164\229\147\170\228\186\155\230\168\147\230\157\191\230\146\144\228\184\141\228\189\143\228\186\134
local function settle(x, y, z, r, depth)
    local L = lost[z]
    if not L or #L == 0 or depth > 6 or not ES.conf() or ES.conf().noFall then return end
    local cell = getCell()
    local R = floor(r + 3)
    local cx, cy = floor(x), floor(y)
    -- \228\184\138\233\157\162\230\156\137\230\178\146\230\156\137\230\157\177\232\165\191
    local cand = {}
    for ix = cx - R, cx + R do for iy = cy - R, cy + R do local sq = cell:getGridSquare(ix, iy, z + 1); if sq and sq:getObjects():size() > 0 then cand[#cand + 1] = { ix, iy, 0, 0 } end end end
    if #cand == 0 then return end
    local at = {}
    for _, c in ipairs(cand) do at[c[1] * 100000 + c[2]] = c end
    local function press(sx, sy, slot)
        for ix = floor(sx - SPAN), floor(sx + SPAN) do for iy = floor(sy - SPAN), floor(sy + SPAN) do
            local c = at[ix * 100000 + iy]
            if c then local d = (ix + 0.5 - sx) ^ 2 + (iy + 0.5 - sy) ^ 2; if d < SPAN * SPAN then c[slot] = c[slot] + 1 / (0.35 + d) end end
        end end
    end
    for ix = cx - R - SPAN, cx + R + SPAN do for iy = cy - R - SPAN, cy + R + SPAN do
        local sq = cell:getGridSquare(ix, iy, z)
        if sq then local n, w = holds(sq); if n then press(ix + 0.5, iy, 3) end; if w then press(ix, iy + 0.5, 3) end end
    end end
    for _, q in ipairs(L) do if abs(q[1] - x) < R + SPAN and abs(q[2] - y) < R + SPAN then press(q[1], q[2], 4) end end
    local fall = {}
    for _, c in ipairs(cand) do if c[4] > 0.12 and c[3] / (c[3] + c[4]) < 0.46 then fall[#fall + 1] = { c[1], c[2], (c[1] + 0.5 - x) ^ 2 + (c[2] + 0.5 - y) ^ 2 } end end
    if #fall == 0 then return end
    table.sort(fall, function(a, b) return a[3] < b[3] end)
    local ppl = folk()
    local i, any, t0 = 0, 0, 0
    FX.sound("crumble", x, y, z)
    ES.during(6, function(_, t)
        local c = 0
        while i < #fall and sqrt(fall[i + 1][3]) * 0.07 <= t and c < 9 and PH.left() > 0 do
            i, c = i + 1, c + 1
            local t1 = getTimestampMs()
            if dropSafe(fall[i][1], fall[i][2], z + 1, x, y, ppl) ~= false then any = any + 1 end
            PH.spend(getTimestampMs() - t1)
        end
        if t > t0 then t0 = t + 0.28; FX.shake(2 + min(7, #fall * 0.12), 0.3); if i < #fall then FX.sound("crumble", fall[i + 1][1], fall[i + 1][2], z) end end
        return i >= #fall
    end, function()
        FX.sound("deep", x, y, z)
        if any > 0 then ES.after(0.3, function() settle(x, y, z + 1, r + 1, depth + 1) end) end
    end)
end
local settleSafe = ES.guard(_L("\229\161\140\230\168\147", 2689), settle)
local function later(x, y, z, r)
    -- \233\128\163\232\145\151\231\130\184\231\154\132\229\144\136\229\156\168\228\184\128\232\181\183\231\174\151\228\184\128\230\172\161
    for _, s in ipairs(settling) do if s.z == z and (s.x - x) ^ 2 + (s.y - y) ^ 2 < 16 then s.r = max(s.r, r + 2); return end end
    local s = { x = x, y = y, z = z, r = r }
    settling[#settling + 1] = s
    ES.after(0.35, function()
        for i, q in ipairs(settling) do if q == s then table.remove(settling, i); break end end
        settleSafe(s.x, s.y, s.z, s.r, 1)
    end)
end

-- =====================================================================
-- \231\130\184\233\150\139\239\188\154\228\184\173\229\191\131 (x, y, z)\239\188\140\229\141\138\229\190\145 r\239\188\140lv \229\168\129\229\138\155\231\173\137\231\180\154\239\188\136\229\146\140\229\164\167\231\180\154\228\184\128\230\168\163 1\239\189\15811\239\188\137\239\188\140power \231\162\142\229\161\138\233\163\155\229\164\154\229\191\171\239\188\136\230\160\188/\231\167\146\239\188\137
-- \229\176\143\231\175\132\229\156\141\231\149\182\229\160\180\231\174\151\229\174\140\239\188\140\232\191\148\229\155\158\231\162\142\228\186\134\229\185\190\229\128\139\239\188\155\229\164\167\231\175\132\229\156\141\232\183\159\232\145\151\232\161\157\230\147\138\230\179\162\228\184\128\229\156\136\229\156\136\229\190\128\229\164\150\230\139\134\239\188\140\228\184\141\230\156\131\229\141\161\228\184\128\228\184\139
-- =====================================================================
local RINGS = {}
local function rings(r)
    local k = floor(r * 2 + 0.99)
    if RINGS[k] then return RINGS[k] end
    local l, q = {}, floor(k / 2 + 1)
    for dx = -q, q do for dy = -q, q do local d = sqrt(dx * dx + dy * dy); if d <= k / 2 + 1 then l[#l + 1] = { dx, dy, d } end end end
    table.sort(l, function(a, b) return a[3] < b[3] end)
    RINGS[k] = l
    return l
end
local STEP = 2.6                                    -- \228\184\128\229\177\164\230\168\147\230\156\137\229\185\190\230\160\188\233\171\152
-- \231\137\134\230\178\146\228\186\134\239\188\140\230\142\155\229\156\168\228\184\138\233\157\162\231\154\132\230\157\177\232\165\191\239\188\136\231\149\171\227\128\129\233\150\139\233\151\156\227\128\129\233\144\152\227\128\129\229\176\143\228\190\191\233\172\165\227\128\129\233\143\161\229\173\144\239\188\137\232\183\159\232\145\151\230\142\137\228\184\139\228\190\134
local function unhang(ix, iy, z, cx, cy)
    for a = 0, 2 do
        local x, y = ix - (a == 1 and 1 or 0), iy - (a == 2 and 1 or 0)
        local sq = grid(x, y, z)
        local l = sq and sq:getObjects()
        for i = l and l:size() - 1 or -1, 0, -1 do
            local o = i < l:size() and l:get(i) or nil
            local q = o and infoOf(o)
            local h = q and q.hang
            if h then
                local w = (h == "N" or h == "S") and grid(x, h == "N" and y + 1 or y, z) or grid(h == "W" and x + 1 or x, y, z)
                local n, west = false, false
                if w then n, west = holds(w) end
                if not ((h == "N" or h == "S") and n or (h == "W" or h == "E") and west) then
                    PH.shatter(o, nil, cx, cy, 0, q.mat, { fall = true, sq = sq, size = 40 })
                    if q.multi then spill(o); del(sq, o) else strip(o, sq, i) end
                end
            end
        end
    end
end
local function dismantle(j, v)                      -- \228\184\128\230\137\185\232\166\129\231\162\142\231\154\132\239\188\154\229\133\136\231\156\139\230\149\136\230\158\156\230\128\142\233\186\188\230\188\148\239\188\140\229\134\141\229\190\158\229\156\176\229\156\150\228\184\138\230\139\191\230\142\137
    local before
    local list = ES.mp and {} or nil
    for _, e in ipairs(ES.mp and {} or v) do
        local q = e.q
        if q.side and q.kind ~= "trim" or q.kind == "stairs" or q.multi or q.kind == "curtain" then
            before = before or {}
            local ix, iy, m = e.ix, e.iy, (q.kind == "door" or q.kind == "stairs" or q.multi) and 4 or 1          -- \233\155\153\233\150\139\233\150\128\227\128\129\232\187\138\229\186\171\233\150\128\227\128\129\230\168\147\230\162\175\227\128\129\229\164\167\228\187\182\229\174\182\229\133\183\228\184\128\231\162\142\229\176\177\230\152\175\228\184\128\230\149\180\230\142\146
            for d = -m, m do snap(before, ix + d, iy, e.z); snap(before, ix, iy + d, e.z) end
            if q.multi then for a = -2, 2 do for b = -2, 2 do snap(before, ix + a, iy + b, e.z) end end end
        end
    end
    for _, e in ipairs(v) do
        local o, q, sq = e.o, e.q, e.sq
        if o:getSquare() == sq and sq:getObjects():contains(o) and not (list and gone(o)) then
            j.n = j.n + 1
            hurt[o] = nil
            local x, y, z, far = e.x, e.y, e.z, e.far
            local out = j.suck and { j.x - x, j.y - y } or { x - j.x, y - j.y }                      -- \233\187\145\230\180\158\239\188\154\229\190\128\232\163\161\229\128\146
            local tall = not q.side and q.tall >= 150 and q.wide <= 120
            if q.kind == "tree" then
                j.wood = j.wood + 1
                FX.sound("crumble", x, y, z)
                PH.topple(o, nil, sq, out[1] + rnd(-0.2, 0.2), out[2] + rnd(-0.2, 0.2), "wood", { lean = 0.08, push = 0.5 + 0.02 * min(40, j.f), size = 46, snd = "crumble", leaves = true, done = function(a, b)
                    if not ES.mp then pcall(function() o:setSquare(sq); o:dropWood(); o:setSquare(nil) end) end
                    if q.hp > 14 then for k = 1, 3 do PH.breakAt(x + (a - x) * k * 0.62, y + (b - y) * k * 0.62, z, 1.4, 5, 6) end end            -- \229\164\167\230\168\185\231\160\184\229\136\176\228\187\128\233\186\188\239\188\140\228\187\128\233\186\188\229\176\177\231\162\142
                    FX.bits(a, b, z, S.wood, { n = 14, r = 1.2, sp = 2.2, vz = 120, up = 20, size = 16, life = 1.2 })
                end })
                for _ = 1, 3 do FX.bits(x, y, z, S.wood, { n = 4, r = 0.7, sp = 1.5, vz = 60, up = rnd(90, 200), size = 16, life = 1.5 }) end
            elseif q.kind == "plant" then
                if j.leaf < 26 then j.leaf = j.leaf + 1; FX.bits(x, y, z, S.wood, { n = 2, r = 0.4, sp = 2.6, vz = 120, up = 14, size = 11, life = 0.8 }); if j.leaf % 3 == 1 then PH.shatter(o, nil, j.x, j.y, j.p * 0.7, "leaf", { size = 44 }) end end
            elseif j.mode == "cut" and q.mat ~= "glass" and q.mat ~= "cloth" and q.mat ~= "paper" then                      -- \229\136\128\229\138\141\239\188\154\228\184\128\229\136\128\229\133\169\230\150\183\239\188\140\228\184\138\229\141\138\230\136\170\230\187\145\228\184\139\228\190\134
                for _, s in ipairs(q.side == "NW" and { "N", "W" } or { q.side or "" }) do PH.slice(o, s ~= "" and s or nil, sq, out[1], out[2], q.mat) end
            elseif (q.kind == "wall" or q.kind == "fence" or tall) and e.up == 0 and far > 0.42 and j.lv >= 4 and j.tip < 14 and ZombRand(4) > 0 then          -- \229\164\150\229\156\136\239\188\154\230\149\180\229\128\139\229\190\128\229\164\150\229\128\146
                j.tip = j.tip + 1
                for _, s in ipairs(q.side == "NW" and { "N", "W" } or { q.side or "" }) do PH.topple(o, s ~= "" and s or nil, sq, out[1], out[2], q.mat, { lean = 0.04 + rnd(0, 0.05), push = 0.25 + (1 - far) * 1.6 + rnd(0, 0.3), snd = j.tip > 3 and false or nil }) end
            elseif q.kind == "door" and far > 0.2 and j.hurl < 9 then j.hurl = j.hurl + 1; PH.hurl(o, sq, j.x, j.y, j.p * 1.15, q.mat, 25)
            elseif q.kind == "stuff" and q.kg >= 6 and q.mat ~= "cloth" and far > 0.22 and j.hurl < 9 and not q.multi then j.hurl = j.hurl + 1; PH.hurl(o, sq, j.x, j.y, j.p, q.mat, q.kg)
            else
                local size = (q.kind == "deco" or q.kind == "trim") and 40 or e.up > 0 and 40 or (j.n > 30 and 44) or nil
                for _, s in ipairs(q.side == "NW" and { "N", "W" } or { q.side or "" }) do PH.shatter(o, s ~= "" and s or nil, j.x, j.y, j.p, q.mat, { size = size, tint = j.mode == "burn" and { 0.34, 0.29, 0.26 } or j.mode == "freeze" and { 0.72, 0.92, 1.12 } or nil }) end
            end
            if j.mode == "burn" and j.lit < 7 and q.mat ~= "stone" and q.mat ~= "glass" and ZombRand(2) == 0 then j.lit = j.lit + 1; FX.flame(x + rnd(-0.3, 0.3), y + rnd(-0.3, 0.3), z, S.fire, rnd(80, 140), rnd(1.6, 3.4)) end
            if q.mat == "glass" then j.glass = j.glass + 1; if j.glass <= 8 then FX.bits(x, y, z, S.ice, { n = 8, r = 0.3, sp = 3.4, vz = 150, up = 90, size = 13, life = 0.9 }) end
            elseif q.kind == "wall" then j.wall = j.wall + 1; if j.wall <= 12 then puff(x, y, z, q.mat, 2) end
            elseif q.kind ~= "plant" then j.wood = j.wood + 1; if q.mat == "metal" then j.metal = j.metal + 1 end; if j.wood <= 6 then puff(x, y, z, q.mat, 1) end end
            if q.elec and j.zap < 5 then j.zap = j.zap + 1; zap(x, y, z) end
            if q.wet then PH.gush(x, y, z, q.name:lower():find("hydrant", 1, true) ~= nil) end
            -- \230\156\131\231\130\184\231\154\132
            local fuel = instanceof(o, "IsoGenerator") and o:getFuel() > 0 and 1 or q.fuel and 1.6 or instanceof(o, "IsoBarbecue") and o:isPropaneBBQ() and o:hasPropaneTank() and 0.8 or nil
            if fuel then ES.after(rnd(0.12, 0.5), function() PH.explode(x, y, z, fuel) end) end
            if q.kind == "wall" or q.kind == "stairs" then loseWall(z, x, y) end
            if list then pend[o] = ES.clock() + 3; list[#list + 1] = { e.ix, e.iy, z, q.name, (q.side and q.kind ~= "trim" or q.kind == "stairs" or q.kind == "curtain") and 2 or 1 }
            elseif q.side and q.kind ~= "trim" or q.kind == "stairs" or q.kind == "curtain" then takeSafe(o)
            elseif q.multi then spill(o); del(sq, o)
            else strip(o, sq, e.i) end
        end
    end
    if list and #list > 0 then tell("ruin", { x = j.x, y = j.y, p = j.p, l = list }) end
    if before then
        compare(before)
        for _, e in ipairs(v) do if e.q.kind == "wall" then unhang(e.ix, e.iy, e.z, j.x, j.y) end end
    end
end
-- \231\156\139\228\184\128\230\160\188\232\163\161\230\156\137\228\187\128\233\186\188\232\166\129\231\162\142
local function look(j, v, ix, iy, z, up, rr)
    local sq = grid(ix, iy, z)
    if not sq then return end
    local l = sq:getObjects()
    for i = l:size() - 1, 0, -1 do
        local o = l:get(i)
        local q = infoOf(o)
        if q and not (ES.mp and gone(o)) then
            -- \231\137\134\233\149\183\229\156\168\230\160\188\229\173\144\231\154\132\229\140\151\233\130\138\230\136\150\232\165\191\233\130\138\239\188\140\230\140\137\231\137\134\231\154\132\228\184\173\233\187\158\231\174\151\233\129\160\232\191\145
            local x, y = ix + 0.5, iy + 0.5
            if q.side == "N" then y = iy elseif q.side == "W" then x = ix elseif q.side == "NW" then x, y = ix + 0.2, iy + 0.2 end
            local d = sqrt((x - j.x) ^ 2 + (y - j.y) ^ 2)
            if d <= rr then
                if q.kind == "floor" then
                    if j.lv >= 6 and (up > 0 or z > 0 and j.lv >= 7 and d < rr * 0.5) and j.f * (1 - 0.6 * (d / rr) ^ 2) >= q.hp then j.fl[#j.fl + 1] = { ix, iy, z } end
                    -- \229\156\176\233\157\162\228\185\159\232\163\130\233\150\139
                    if up == 0 and j.lv >= 5 and j.mark < 9 and d < rr * 0.8 and ZombRand(3) == 0 and q.mat == "stone" then j.mark = j.mark + 1; pcall(stick, o, "d_streetcracks_1_" .. ZombRand(20)) end
                elseif q.kind ~= "stairs" or j.lv >= 9 then
                    local dm = j.f * (1 - 0.6 * (d / rr) ^ 2)
                    local have = hurt[o] or q.hp
                    if dm >= have then v[#v + 1] = { o = o, q = q, i = i, ix = ix, iy = iy, x = x, y = y, z = z, sq = sq, far = d / rr, up = up }
                    elseif dm > q.hp * 0.05 then
                        if not hurt[o] then nHurt = nHurt + 1; if nHurt > 3000 then hurt, nHurt = {}, 1 end end
                        hurt[o] = have - dm
                        j.hit = j.hit + 1
                        crack(o, q, (have - dm) / q.hp)
                        if j.hit <= 10 then chip(q, x, y, z, dm / q.hp) end
                    end
                end
            end
        end
    end
end
local lookSafe, dismantleSafe = ES.guard(_L("\231\160\180\229\163\158", 2690), look), ES.guard(_L("\231\160\180\229\163\158", 2690), dismantle)
-- \230\175\143\229\185\128\230\156\128\229\164\154\232\138\177\233\128\153\233\186\188\229\164\154\230\175\171\231\167\146\230\139\134\230\157\177\232\165\191\239\188\140\230\139\134\228\184\141\229\174\140\231\154\132\228\184\139\228\184\128\229\185\128\230\142\165\232\145\151\230\139\134\239\188\140\228\184\141\230\156\131\229\141\161\228\189\143
local BUDGET = 9
local frameAt, spent = -1, 0
local function left() local t = ES.clock(); if t ~= frameAt then frameAt, spent = t, 0 end return BUDGET - spent end
local function work(j)
    local q = j.q
    while j.qi < #q and left() > 0 do
        local v, t = {}, getTimestampMs()
        for _ = 1, 4 do j.qi = j.qi + 1; v[#v + 1] = q[j.qi]; if j.qi >= #q then break end end
        dismantleSafe(j, v)
        spent = spent + max(0.4, getTimestampMs() - t)
    end
    return j.qi >= #q
end
local function finish(j)
    if #j.fl > 0 then
        local ppl = folk()
        ES.after(0.1, function() for _, q in ipairs(j.fl) do dropSafe(q[1], q[2], q[3], j.x, j.y, ppl) end end)
    end
    local x, y, z = j.x, j.y, j.z
    if j.wall > 0 then FX.sound("crumble", x, y, z); FX.shake(3 + min(9, j.wall), 0.45) elseif j.wood > 0 then FX.sound(j.metal > j.wood / 2 and "swords" or "impact", x, y, z) elseif j.hit > 0 then FX.sound("impact", x, y, z) end
    if j.glass > 0 then local sq = grid(floor(x), floor(y), z); if sq then sq:playSound("SmashWindow") end end
    if j.wall > 0 and j.lv >= 4 then for k = z, z + j.top do if lost[k] and #lost[k] > 0 then later(x, y, k, j.r) end end end
end
-- \232\186\186\229\156\168\233\153\132\232\191\145\231\154\132\229\177\141\233\171\148\228\185\159\232\162\171\230\176\163\230\181\170\230\142\168\233\150\139
local function bodies(x, y, z, r, k)
    if ES.mp then return end
    local n = 0
    for ix = floor(x - r), floor(x + r) do for iy = floor(y - r), floor(y + r) do
        local sq = grid(ix, iy, z)
        if sq then
            local b = sq:getDeadBodys()
            for i = b:size() - 1, 0, -1 do
                local d = b:get(i)
                local dx, dy = d:getX() - x, d:getY() - y
                local L = max(0.3, sqrt(dx * dx + dy * dy))
                if L <= r and n < 24 then
                    n = n + 1
                    local go = rnd(0.5, 1) * k * (1.2 - L / r)
                    local cx, cy, to = d:getX(), d:getY(), sq
                    for s = 1, max(1, floor(go / 0.5)) do                                  -- \229\141\138\230\160\188\229\141\138\230\160\188\229\190\128\229\164\150\230\140\170\239\188\140\231\162\176\229\136\176\231\137\134\229\176\177\229\129\156
                        local nx, ny = cx + dx / L * 0.5, cy + dy / L * 0.5
                        local q = grid(floor(nx), floor(ny), z)
                        if not q or not q:hasFloor() or q:isSolid() or q ~= to and to:isBlockedTo(q) then break end
                        cx, cy, to = nx, ny, q
                    end
                    if to ~= sq then sq:removeCorpse(d, false); d:setX(cx); d:setY(cy); to:addCorpse(d, false); PH.blood(cx, cy, z, 2) else d:setX(cx); d:setY(cy); d:invalidateCorpse() end
                end
            end
        end
    end end
end
local bodiesSafe = ES.guard(_L("\229\177\141\233\171\148", 1501), bodies)
PH.left = left
function PH.spend(ms) spent = spent + max(0.4, ms) end
function PH.breakAt(x, y, z, r, lv, power, k)
    if ES.conf().noBreak or lv < 3 then return 0 end
    z = floor(z)
    r = min(r, 17)
    local j = { x = x, y = y, z = z, r = r, lv = lv, p = power or 8, f = PH.force(lv) * (k or 1) * max(0.6, min(1.5, (power or 8) / (7.8 + lv * 0.49))), n = 0, hit = 0, wall = 0, wood = 0, metal = 0, glass = 0, leaf = 0, tip = 0, hurl = 0, zap = 0, mark = 0, top = 0, fl = {}, q = {}, qi = 0, suck = PH.suck, mode = PH.mode, lit = 0 }
    local list, i, n = rings(r), 0, 0
    n = #list
    local bx, by = floor(x), floor(y)
    local up = {}
    for k2 = 0, 6 do local q = r * r - (STEP * k2) ^ 2; if q > (k2 > 0 and 0.6 or 0) then up[#up + 1] = sqrt(q); j.top = k2 end end
    if lv < 5 then up = { up[1] }; j.top = 0 end
    local function go(reach, most)
        local c = 0
        while i < n and list[i + 1][3] <= reach and c < most do
            i = i + 1
            local e = list[i]
            for q = 1, #up do if e[3] <= up[q] + 1 then c = c + 1; lookSafe(j, j.q, bx + e[1], by + e[2], z + q - 1, q - 1, up[q]) end end
        end
        return work(j)
    end
    if r > 2 and not Z.worldStopped() then bodiesSafe(x, y, z, r, min(5, (power or 8) * 0.28)) end
    if r <= 2.4 then
        if go(99, 9999) then finish(j) else ES.during(4, function() return work(j) end, function() finish(j) end) end
        return #j.q
    end
    go(2, 60)
    ES.during(6, function(_, t) return go(2 + t * 44, 170) and i >= n end, function() finish(j) end)
    return #j.q
end
-- \228\184\128\228\184\139\230\137\147\230\147\138\232\185\173\229\136\176\230\151\129\233\130\138\239\188\154\229\176\143\231\175\132\229\156\141\227\128\129\230\140\137\229\130\183\229\174\179\231\174\151\229\138\155\233\129\147\239\188\140\230\175\143\229\185\128\230\156\128\229\164\154\228\184\137\230\172\161
local nickAt, nicks = -1, 0
function PH.nick(x, y, z, dmg)
    local t = ES.clock()
    if t ~= nickAt then nickAt, nicks = t, 0 end
    nicks = nicks + 1
    if nicks > 3 then return end
    PH.breakAt(x, y, z, 0.95, 5, 5, min(6, dmg * 0.40))
end
-- \230\138\138\233\153\132\232\191\145\230\178\146\229\155\186\229\174\154\231\154\132\230\157\177\232\165\191\230\139\148\232\181\183\228\190\134\239\188\140\230\181\174\229\156\168\229\141\138\231\169\186\239\188\136\230\156\128\229\164\154 n \228\187\182\239\188\137\239\188\140\232\191\148\229\155\158\233\128\153\228\186\155\230\157\177\232\165\191
function PH.loosen(x, y, z, r, lv, n, vz, mat)
    local out = {}
    if ES.conf().noBreak or ES.conf().noPhysics then return out end
    z = floor(z)
    local f = PH.force(lv)
    for _, e in ipairs(rings(r)) do
        if #out >= n then break end
        local sq = grid(floor(x) + e[1], floor(y) + e[2], z)
        local l = sq and sq:getObjects()
        for i = l and l:size() - 1 or -1, 0, -1 do
            local o = i < l:size() and l:get(i) or nil
            local q = o and infoOf(o)
            if q and #out < n and (not mat or q.mat == mat) and not q.side and not q.multi and (q.kind == "stuff" or q.kind == "deco" and q.kg >= 1) and q.hp <= f and not instanceof(o, "IsoGenerator") and strip(o, sq, i) then
                local c = PH.raise(o, sq, q.mat, (vz or 90) * rnd(0.7, 1.3))
                if c then out[#out + 1] = c end
            end
        end
    end
    return out
end
-- \232\131\189\228\184\141\232\131\189\231\162\142\239\188\136\231\181\166\229\136\165\231\154\132\229\156\176\230\150\185\229\149\143\239\188\137
function PH.kindOf(o, lv) local q = infoOf(o); if not q or q.kind == "floor" and lv < 6 then return nil end return q.kind end

-- =====================================================================
-- \230\177\189\232\187\138\239\188\154\230\156\137\232\161\128\233\135\143\227\128\130\231\142\187\231\146\131\227\128\129\232\187\138\233\150\128\227\128\129\229\188\149\230\147\142\232\147\139\227\128\129\232\188\170\232\131\142\228\184\128\228\187\182\228\187\182\233\163\155\230\142\137\239\188\155\230\137\147\231\169\186\228\186\134\230\146\158\230\137\129\239\188\140\229\168\129\229\138\155\229\164\160\229\164\167\231\155\180\230\142\165\231\135\146\230\136\144\231\169\186\230\174\188
-- =====================================================================
local carHp, dying = {}, {}
-- \228\189\160\230\156\137\233\145\176\229\140\153\231\154\132\232\187\138\227\128\129\230\173\163\229\157\144\232\145\151\231\154\132\232\187\138\228\184\141\230\156\131\232\162\171\230\137\147\229\163\158\239\188\140\229\143\170\230\156\131\232\162\171\230\142\168\233\150\139
local function mine(v)
    local p = ES.me()
    return v == p:getVehicle() or v:getDriver() ~= nil or p:getInventory():haveThisKeyId(v:getKeyId()) ~= nil
end
local LOOSE = { "DoorFrontLeft", "DoorFrontRight", "DoorRearLeft", "DoorRearRight", "EngineDoor", "TrunkDoor", "DoorRear", "TireFrontLeft", "TireFrontRight", "TireRearLeft", "TireRearRight", "Battery", "Muffler" }
local function tearOff(v, n, x, y)
    local l = {}
    for _, k in ipairs(LOOSE) do local p = v:getPartById(k); if p and p:getInventoryItem() then l[#l + 1] = p end end
    for _ = 1, min(n, #l) do
        local i = rint(#l)
        local p = table.remove(l, i)
        local it = p:getInventoryItem()
        p:setInventoryItem(nil); v:transmitPartItem(p)
        local vx, vy = v:getX(), v:getY()
        local dx, dy = vx - x + rnd(-1, 1), vy - y + rnd(-1, 1)
        local L = max(0.4, sqrt(dx * dx + dy * dy))
        PH.toss(it, vx + rnd(-0.6, 0.6), vy + rnd(-0.6, 0.6), floor(v:getZ()), 50, dx / L * rnd(2, 6), dy / L * rnd(2, 6), rnd(220, 420))
    end
end
--@@cars
local BURNT = { Van = "Base.VanBurnt", PickUpVan = "Base.PickUpVanBurnt", PickUpTruck = "Base.PickupBurnt", SUV = "Base.SUVBurnt", OffRoad = "Base.OffRoadBurnt", SmallCar02 = "Base.SmallCar02Burnt", CarSmall02 = "Base.SmallCar02Burnt", CarSmall = "Base.SmallCarBurnt", SmallCar = "Base.SmallCarBurnt",
    SportsCar = "Base.SportsCarBurnt", CarLuxury = "Base.LuxuryCarBurnt", ModernCar02 = "Base.ModernCar02Burnt", ModernCar = "Base.ModernCarBurnt", Taxi = "Base.TaxiBurnt", Ambulance = "Base.AmbulanceBurnt", StepVan = "Base.VanBurnt", RaceCar = "Base.RaceCarBurnt", CarLights = "Base.NormalCarBurntPolice" }
local function burntOf(v)
    local n = v:getScriptName():gsub("^.*%.", "")
    local best, len = "Base.CarNormalBurnt", 0
    for k, b in pairs(BURNT) do if #k > len and n:sub(1, #k) == k then best, len = b, #k end end
    return best
end
--@@cars end
-- \230\143\155\230\136\144\229\143\166\228\184\128\231\168\174\232\187\138\230\174\188\239\188\154\228\189\141\231\189\174\227\128\129\230\150\185\229\144\145\228\184\141\232\174\138\239\188\140\232\187\138\232\163\161\231\154\132\230\157\177\232\165\191\229\133\168\229\128\146\229\156\168\229\156\176\228\184\138
local function reshell(v, name)
    local x, y, z, sq = v:getX(), v:getY(), v:getZ(), v:getSquare()
    if not sq then return nil end
    local e = { t = ES.clock(), n = v:getScriptName(), skin = v:getSkinIndex(), h = v:getColorHue(), s = v:getColorSaturation(), b = v:getColorValue(), x = x, y = y, z = z, ax = v:getAngleX(), ay = v:getAngleY(), az = v:getAngleZ(), key = v:getKeyId(), parts = {} }
    for i = 0, v:getPartCount() - 1 do
        local p = v:getPartByIndex(i)
        e.parts[p:getId()] = p:getCondition()
        local c = p:getItemContainer()
        if c then
            local l = c:getItems()
            for k = l:size() - 1, 0, -1 do local it = l:get(k); c:Remove(it); PH.toss(it, x + rnd(-1.5, 1.5), y + rnd(-1.5, 1.5), floor(z), 20, rnd(-3, 3), rnd(-3, 3), rnd(80, 260)) end
        end
    end
    local w = addVehicleDebug(name, IsoDirections.N, nil, sq)
    if not w then return nil end
    v:permanentlyRemove()
    w:setX(x); w:setY(y); w:setZ(z)
    w:setAngles(e.ax, e.ay, e.az)
    if name:find("Smashed", 1, true) then w:setColorHSV(e.h, e.s, e.b); w:transmitColorHSV() end
    e.w = w
    wrecks[#wrecks + 1] = e
    return w
end
function PH.carBack(e)
    local w = e.w
    local sq = w and w:getSquare() or e.gone and grid(floor(e.x), floor(e.y), e.z) or nil
    if not sq then return false end
    local x, y, z = e.x, e.y, e.z
    if w then x, y, z = w:getX(), w:getY(), w:getZ() end
    local v = addVehicleDebug(e.n, IsoDirections.N, e.skin, sq)
    if not v then return false end
    if w then w:permanentlyRemove() end
    v:setX(x); v:setY(y); v:setZ(z); v:setAngles(e.ax, e.ay, e.az)
    v:setColorHSV(e.h, e.s, e.b); v:transmitColorHSV(); v:setKeyId(e.key)
    for i = 0, v:getPartCount() - 1 do local p = v:getPartByIndex(i); local c = e.parts[p:getId()]; if c then p:setCondition(c); v:transmitPartCondition(p) end end
    FX.ring(x, y, z, 0.2, 3, 0.5, { 1, 0.86, 0.45 }, 0, 0.9)
    return true
end
local told = {}
function PH.carHurt(v, dmg, lv, x, y)
    if ES.conf().noBreak or lv < 3 or not v:getSquare() or dying[v] then return end
    if ES.mp then
        if mine(v) or (told[v] or 0) > ES.clock() then return end
        told[v] = ES.clock() + 0.12
        FX.bits(v:getX() + rnd(-0.6, 0.6), v:getY() + rnd(-0.6, 0.6), floor(v:getZ()), S.fire, { n = 6, r = 0.5, sp = 3, vz = 150, g = 500, up = 40, size = 8, life = 0.5 })
        ES.send("car", { id = v:getId(), d = min(dmg, 1000000), lv = lv, x = x, y = y })
        return
    end
    if v:isBurnt() then                                -- \231\135\146\231\169\186\231\154\132\232\187\138\230\174\188\239\188\154\229\134\141\230\140\168\229\185\190\228\184\139\229\176\177\230\149\163\230\158\182\239\188\140\229\143\170\229\137\169\228\184\128\229\156\176\229\187\162\233\144\181
        local hp = (carHp[v] or 34) - dmg
        carHp[v] = hp
        local x1, y1, z1 = v:getX(), v:getY(), floor(v:getZ())
        FX.bits(x1, y1, z1, S.fire, { n = 6, r = 0.7, sp = 3, vz = 150, g = 500, up = 30, size = 8, life = 0.5 })
        if hp > 0 then return end
        carHp[v] = nil
        for _, n in ipairs({ "Base.ScrapMetal", "Base.ScrapMetal", "Base.ScrapMetal", "Base.SheetMetal", "Base.MetalBar", "Base.MetalPipe", "Base.SmallSheetMetal" }) do
            local it = instanceItem(n)
            if it then local a = rnd(0, TAU); PH.toss(it, x1 + rnd(-0.8, 0.8), y1 + rnd(-0.8, 0.8), z1, 30, cos(a) * rnd(2, 6), sin(a) * rnd(2, 6), rnd(200, 420)) end
        end
        FX.sound("swords", x1, y1, z1); FX.sound("crumble", x1, y1, z1); FX.shake(5, 0.3); puff(x1, y1, z1, "metal", 6)
        wrecks[#wrecks + 1] = { t = ES.clock(), n = v:getScriptName(), gone = true, skin = v:getSkinIndex(), h = 0, s = 0, b = 0, x = x1, y = y1, z = z1, ax = v:getAngleX(), ay = v:getAngleY(), az = v:getAngleZ(), key = v:getKeyId(), parts = {} }
        v:permanentlyRemove()
        return
    end
    if mine(v) then return end
    local full = 24 + v:getMass() / 45
    local hp = (carHp[v] or full) - dmg
    carHp[v] = hp
    local vx, vy, vz = v:getX(), v:getY(), floor(v:getZ())
    FX.bits(vx + rnd(-0.6, 0.6), vy + rnd(-0.6, 0.6), vz, S.fire, { n = 5, r = 0.4, sp = 3, vz = 150, g = 500, up = 40, size = 8, life = 0.5 })
    for _ = 1, 2 + floor(dmg / 8) do local p = v:getPartByIndex(ZombRand(v:getPartCount())); if p and p:getCondition() > 0 then p:setCondition(max(0, floor(p:getCondition() - dmg * rnd(1, 3)))); v:transmitPartCondition(p) end end
    if hp > 0 then
        if hp < full * 0.7 then tearOff(v, hp < full * 0.35 and 2 or 1, x, y) end
        if hp < full * 0.5 and not v:getModData().esSmoke then
            v:getModData().esSmoke = true
            local nt = 0
            ES.during(14, function(_, t) if not v:getSquare() then return true end; if t >= nt then nt = t + 0.22; FX.mist(v:getX(), v:getY(), floor(v:getZ()), { 0.22, 0.22, 0.23 }, rnd(110, 190), rnd(1.6, 2.6), 0.4, 60) end end, function() if v:getSquare() then v:getModData().esSmoke = nil end end)
        end
        return
    end
    carHp[v] = nil
    tearOff(v, 5, x, y)
    if lv >= 6 or v:isSmashed() then
        -- \230\178\185\231\174\177\231\130\184\233\150\139\239\188\154\232\145\151\232\145\151\231\129\171\232\161\157\228\184\138\229\164\169\239\188\140\230\145\148\228\184\139\228\190\134\231\154\132\230\153\130\229\128\153\231\135\146\230\136\144\231\169\186\230\174\188
        dying[v] = true
        FX.boom(vx, vy, vz, 3.4, S.fire, {}); FX.shake(9, 0.6); FX.flash({ 1, 0.8, 0.5 }, 0.2, 0.3)
        for _, o in ipairs(Z.near(vx, vy, vz, 3.6)) do Z.hurt(o.z, 2.6, { src = { x = vx, y = vy }, push = 4, down = true, up = true, st = "burn", sec = 5, c = { 1, 0.7, 0.3 } }) end
        v:applyImpulseGeneric(vx + rnd(-0.7, 0.7), vy + rnd(-0.7, 0.7), 0, rnd(-0.3, 0.3), rnd(-0.3, 0.3), 1, rnd(700, 1000) * v:getMass()); PH.track(v, 1)
        local w, nt, pos, landed = v, 0, Vector3f.new(), nil
        ES.during(12, function(_, t)
            if not w:getSquare() then return true end
            w:getWorldPos(0, 0, 0, pos)
            local a, b, c, h = w:getX(), w:getY(), floor(w:getZ()), max(0, pos:z()) * 78
            if not landed and t > 0.6 and (h < 12 or t > 2.6) then
                landed = t
                local n = reshell(w, burntOf(w))
                if n then w = n end
                FX.boom(a, b, c, 1.8, S.fire, { decal = false }); FX.sound("impact", a, b, c); FX.shake(5, 0.3); puff(a, b, c, "metal", 3)
            end
            if t >= nt then nt = t + 0.12; FX.flame(a + rnd(-0.9, 0.9), b + rnd(-0.9, 0.9), c, S.fire, rnd(90, 170) * (1 - t / 15), 0.5, h); FX.mist(a, b, c, { 0.10, 0.09, 0.09 }, rnd(180, 300), rnd(2, 3), 0.5, 80 + h) end
        end, function() dying[v] = nil end)
        PH.breakAt(vx, vy, vz, 2.4, 6, 9)
    else
        -- \230\146\158\230\137\129\239\188\154\233\129\138\230\136\178\232\135\170\229\183\177\231\154\132\230\146\158\230\175\128\232\187\138\229\158\139\239\188\140\229\136\134\229\137\141\229\190\140\229\183\166\229\143\179
        local a = v:getAngleY() * pi / 180
        local dx, dy = x - vx, y - vy
        local fx, fy = sin(a), cos(a)
        local f, s = dx * fx + dy * fy, dx * fy - dy * fx
        local loc = abs(f) > abs(s) and (f > 0 and "Front" or "Rear") or (s > 0 and "Left" or "Right")
        local full2 = v:getScriptName()
        local name = full2 .. "Smashed" .. loc
        if getScriptManager():getVehicle(name) then reshell(v, name) end
        FX.sound("impact", vx, vy, vz); puff(vx, vy, vz, "metal", 4)
    end
end
PH.carHurt = ES.guard(_L("\230\177\189\232\187\138", 2691), PH.carHurt)
