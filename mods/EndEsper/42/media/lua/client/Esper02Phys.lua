-- =====================================================================
--  \232\182\133\232\131\189\229\138\155 \194\183 \231\137\169\231\144\134\239\188\154\231\148\168\233\129\138\230\136\178\232\135\170\229\184\182\231\154\132\231\137\169\231\144\134\229\188\149\230\147\142\230\138\138\230\174\173\229\177\141\231\130\184\233\163\155\227\128\129\230\138\138\230\177\189\232\187\138\230\142\128\231\191\187\239\188\155\230\138\138\231\137\134\230\140\137\229\174\131\232\135\170\229\183\177\231\154\132\232\178\188\229\156\150\231\162\142\230\136\144\228\184\128\229\161\138\229\161\138\233\163\155\229\135\186\229\142\187
--  Project Zomboid B42 -- \229\150\174\230\169\159\227\128\129\232\129\175\230\169\159\233\131\189\232\131\189\231\148\168
-- =====================================================================
local ES = Esper
if not ES or not ES.z then return end
local FX, Z = ES.fx, ES.z
local T, S = FX.T, FX.S
local floor, sin, cos, sqrt, abs, max, min, atan2, pi = math.floor, math.sin, math.cos, math.sqrt, math.abs, math.max, math.min, math.atan2, math.pi
local TAU = pi * 2
local rnd, rint, at = FX.rnd, FX.rint, FX.at
local PH = {}
ES.phys = PH

-- =====================================================================
-- \230\174\173\229\177\141\239\188\154\228\186\164\231\181\166\233\129\138\230\136\178\231\154\132\229\184\131\229\168\131\229\168\131\231\137\169\231\144\134
-- =====================================================================
-- \229\129\154\230\179\149\239\188\154\230\139\191\228\184\128\233\161\134\227\128\140\233\129\160\231\168\139\231\136\134\231\130\184\231\137\169\227\128\141\232\188\149\232\188\149\229\145\189\228\184\173\229\174\131\239\188\140\233\129\138\230\136\178\229\176\177\230\156\131\230\140\137\231\136\134\231\130\184\228\184\173\229\191\131\231\154\132\230\150\185\229\144\145\231\181\166\229\174\131\228\184\128\229\128\139\232\161\157\233\135\143\239\188\140\232\186\171\233\171\148\229\190\158\230\173\164\231\148\177\231\137\169\231\144\134\229\188\149\230\147\142\230\142\165\231\174\161\227\128\130
-- \230\175\143\230\172\161\231\136\134\231\130\184\231\148\168\228\184\128\229\128\139\229\150\174\231\141\168\231\154\132\231\136\134\231\130\184\231\137\169\239\188\136\232\161\157\233\135\143\232\166\129\233\129\142\229\185\190\229\185\128\230\137\141\231\148\159\230\149\136\239\188\140\233\130\163\230\153\130\233\130\132\230\156\131\228\190\134\232\174\128\229\174\131\231\154\132\228\189\141\231\189\174\229\146\140\229\138\155\229\186\166\239\188\137\239\188\140\232\188\170\230\181\129\231\148\168 24 \229\128\139
local bombs, bombI = {}, 0
local function bomb(kind, x, y, z)
    bombI = bombI % 24 + 1
    local w = bombs[bombI]
    if not w then w = instanceItem("Base.PipeBomb"); w:setRanged(true); bombs[bombI] = w end
    w:setPhysicsObject("???." .. kind)              -- \232\133\179\230\156\172\232\163\161\231\153\187\232\168\152\231\154\132\229\144\141\229\173\151\230\178\146\230\156\137\229\176\141\230\135\137\231\137\169\229\147\129\239\188\140\233\129\138\230\136\178\230\156\131\232\168\152\230\136\144 ???.\229\144\141\229\173\151
    local sq = getCell():getGridSquare(floor(x), floor(y), floor(z))
    if not sq then return nil end
    w:setAttackTargetSquare(sq)
    return w
end
-- push\239\188\136\230\142\168\229\185\190\230\160\188\239\188\137-> \232\161\157\233\135\143\230\170\148\230\172\161
-- \230\175\143\228\184\128\230\170\148\229\134\141\229\136\134\228\186\148\231\168\174\229\143\151\229\138\155\239\188\154\230\149\180\229\128\139\230\142\168\232\181\176\227\128\129\228\184\138\232\186\171\229\133\136\233\163\155\239\188\136\229\190\140\231\169\186\231\191\187\239\188\137\227\128\129\232\133\191\232\162\171\230\142\131\230\142\137\239\188\136\229\190\128\229\137\141\230\160\189\239\188\137\227\128\129\229\183\166\229\143\179\229\133\169\233\130\138\229\143\151\229\138\155\228\184\141\229\144\140\239\188\136\230\137\147\232\145\151\232\189\137\233\163\155\239\188\137
local WAY = { "", "H", "F", "L", "R", "H" }
local function gradeOf(push, up)
    local k = up and (push >= 3 and "EsperUpX" or "EsperUp") or push < 1 and "EsperS" or push < 2 and "EsperM" or push < 4 and "EsperL" or push < 7 and "EsperX" or "EsperU"
    return k .. WAY[rint(#WAY)]
end
-- \229\144\140\230\153\130\230\156\128\229\164\154\229\185\190\229\128\139\239\188\136\233\129\138\230\136\178\232\168\173\231\189\174\232\163\161\231\154\132\228\184\138\233\153\144\228\187\165\229\133\167\239\188\137
local function room(z) return z:canRagdoll() and not z:isOnFloor() and not z:isKnockedDown() end
-- \229\190\158 (sx, sy) \230\138\138 z \231\130\184\233\163\155\239\188\155lethal = \233\128\153\228\184\128\228\184\139\229\176\177\230\137\147\230\173\187\229\174\131\227\128\130\232\191\148\229\155\158 false \232\161\168\231\164\186\233\128\153\230\172\161\231\148\168\228\184\141\228\186\134\231\137\169\231\144\134\239\188\140\232\181\176\230\153\174\233\128\154\231\154\132\230\147\138\229\128\146
function PH.fling(z, sx, sy, push, up, lethal)
    if ES.conf().noPhysics or z:isDead() or not room(z) then return false end
    local zx, zy = z:getX(), z:getY()
    local dx, dy = zx - sx, zy - sy
    local L = sqrt(dx * dx + dy * dy)
    if L < 0.05 then local a = rnd(0, TAU); dx, dy, L = cos(a), sin(a), 1 end
    -- \230\150\185\229\144\145\229\143\170\231\156\139\231\136\134\231\130\184\231\137\169\230\137\128\229\156\168\231\154\132\230\160\188\229\173\144\239\188\154\230\148\190\229\156\168\229\143\141\230\150\185\229\144\145 8 \230\160\188\229\164\150\239\188\140\230\150\185\229\144\145\230\137\141\230\186\150
    local w = bomb(gradeOf(push, up), zx - dx / L * 8 + 0.5, zy - dy / L * 8 + 0.5, z:getZ())
    if not w then return false end
    local p = ES.me()
    z:ensureExistsBallisticsTarget(z)
    PH.busy = true                                  -- \233\128\153\228\184\128\228\184\139\228\184\141\230\152\175\231\142\169\229\174\182\230\137\147\231\154\132\239\188\140\229\136\165\232\167\184\231\153\188\227\128\140\229\145\189\228\184\173\227\128\141\233\161\158\232\162\171\229\139\149
    if lethal then z:setHealth(0.001) end
    z:setHitDir(Vector2.new(dx / L, dy / L))
    z:Hit(w, p, 0.01, not lethal, 1)
    PH.busy = false
    if not z:isDead() then z:knockDown(false) end
    return true
end

-- =====================================================================
-- \230\177\189\232\187\138\239\188\154\231\156\159\231\154\132\230\142\168\229\139\149\229\174\131\231\154\132\229\137\155\233\171\148\227\128\130power \229\164\167\231\180\132 = \230\175\143\229\153\184\230\142\168\229\185\190\230\160\188
-- =====================================================================
function PH.cars(x, y, z, r, power, up, lv)
    local it, all = getCell():getVehicles():iterator(), {}
    local mine = ES.me():getVehicle()
    while it:hasNext() do local v = it:next(); if v and v:getSquare() then all[#all + 1] = v end end          -- \229\133\136\230\138\132\228\184\128\228\187\189\239\188\154\231\130\184\230\142\137\231\154\132\232\187\138\230\156\131\229\190\158\229\144\141\229\150\174\232\163\161\230\182\136\229\164\177
    for _, v in ipairs(all) do
        local vx, vy = v:getX(), v:getY()
        local dx, dy = vx - x, vy - y
        local d = sqrt(dx * dx + dy * dy)
        if v ~= mine and d < r + 2 and abs(v:getZ() - z) < 1 then
            if d < 0.3 then dx, dy, d = rnd(-1, 1), rnd(-1, 1), 1 end
            local k = abs(power) * (1 - min(1, d / (r + 2)) * 0.6)
            if power < 0 then dx, dy = -dx, -dy end                              -- \232\178\160\231\154\132\239\188\154\229\190\128\228\184\173\229\191\131\229\144\184
            -- \229\190\158\233\157\160\232\191\145\231\136\134\231\130\184\231\154\132\233\130\163\228\184\128\229\129\180\232\187\138\229\186\149\229\190\128\228\184\138\230\142\128\239\188\140\232\187\138\230\156\131\229\184\182\232\145\151\231\191\187\230\187\190\233\163\155\229\135\186\229\142\187\227\128\130\231\135\146\231\169\186\231\154\132\232\187\138\230\174\188\229\156\168\233\129\138\230\136\178\231\154\132\231\137\169\231\144\134\232\163\161\229\185\190\228\185\142\230\178\146\230\156\137\233\135\141\233\135\143\239\188\140\228\184\128\230\142\168\229\176\177\233\163\132\229\156\168\229\141\138\231\169\186\239\188\140\230\137\128\228\187\165\228\184\141\230\142\168\229\174\131
            if not v:isBurnt() and not ES.mp then                    -- \232\129\175\230\169\159\230\153\130\229\129\156\232\145\151\231\154\132\232\187\138\230\173\184\230\156\141\229\139\153\229\153\168\231\174\161\239\188\140\230\142\168\228\184\141\229\139\149\239\188\140\229\143\170\230\156\131\229\163\158
                v:applyImpulseGeneric(vx - dx / d * 1.0, vy - dy / d * 1.0, 0.1, dx / d, dy / d, up or 0.7, min(1500, 260 * k) * v:getMass())
                PH.track(v, k)
            end
            if lv and PH.carHurt then PH.carHurt(v, PH.force(lv) * (1 - 0.55 * min(1, d / (r + 2))), lv, x, y) end
        end
    end
end
-- \233\128\153\229\128\139\233\187\158\228\184\138\230\156\137\230\178\146\230\156\137\232\187\138\239\188\154\229\189\136\233\129\147\227\128\129\229\133\137\230\157\159\227\128\129\232\161\157\230\146\158\231\162\176\229\136\176\232\187\138\232\186\171\231\148\168\239\188\136\232\135\170\229\183\177\229\157\144\231\154\132\233\130\163\232\188\155\228\184\141\231\174\151\239\188\137
local cars, carsT = {}, -1
function PH.carAt(x, y, z)
    local t = ES.clock()
    if t - carsT > 0.3 or t < carsT then
        carsT, cars = t, {}
        local it = getCell():getVehicles():iterator()
        while it:hasNext() do local v = it:next(); if v then cars[#cars + 1] = v end end
    end
    local mine = ES.me():getVehicle()
    for _, v in ipairs(cars) do
        if v ~= mine and abs(v:getX() - x) < 4.5 and abs(v:getY() - y) < 4.5 and abs(v:getZ() - z) < 1 and v:getSquare() and v:isInBounds(x, y) then return v end
    end
end
-- \229\190\158 (x, y) \229\190\128 (dx, dy) \230\150\185\229\144\145\230\146\158\229\174\131\228\184\128\228\184\139\239\188\140k \229\164\167\231\180\132 = \230\175\143\229\153\184\230\142\168\229\185\190\230\160\188
function PH.hitCar(v, x, y, dx, dy, k, lv)
    if not v:isBurnt() and not ES.mp then
        v:applyImpulseGeneric(x, y, 0.35, dx, dy, 0.4, min(1500, 260 * k) * v:getMass())
        PH.track(v, k)
    end
    if lv and PH.carHurt then PH.carHurt(v, PH.force(lv) * 0.7, lv, x - dx, y - dy) end
end
-- \233\163\155\229\135\186\229\142\187\231\154\132\232\187\138\230\152\175\231\156\159\231\154\132\228\184\128\229\153\184\229\164\154\233\144\181\239\188\154\231\162\190\229\136\176\232\170\176\232\170\176\229\128\146\233\156\137\239\188\140\230\146\158\229\136\176\231\137\134\233\128\163\231\137\134\228\184\128\232\181\183\229\161\140\239\188\140\231\142\187\231\146\131\233\156\135\231\162\142
local rolling = {}
local function shake_windows(v, k)
    for i = 0, v:getPartCount() - 1 do
        local w = v:getPartByIndex(i):getWindow()
        if w and not w:isDestroyed() and ZombRandFloat(0, 1) < min(0.9, k * 0.16) then
            w:damage(w:getHealth() + 50)
            local x, y, z = v:getX(), v:getY(), v:getZ()
            FX.bits(x + rnd(-0.8, 0.8), y + rnd(-0.8, 0.8), z, S.ice, { n = 5, r = 0.4, sp = 3, vz = 130, up = 50, size = 11, life = 0.8 })
        end
    end
end
function PH.track(v, k)
    if rolling[v] then rolling[v].t = 0; return end
    rolling[v] = { t = 0 }
    if k > 1.5 then shake_windows(v, k); FX.sound("impact", v:getX(), v:getY(), v:getZ()) end
    local q, hit, lx, ly, nb = rolling[v], {}, v:getX(), v:getY(), 0
    ES.during(12, function(dt)
        q.t = q.t + dt
        if dt <= 0 or not v:getSquare() then return q.t > 1 end
        local x, y, z = v:getX(), v:getY(), floor(v:getZ())
        local dx, dy = x - lx, y - ly
        local sp = sqrt(dx * dx + dy * dy) / dt
        lx, ly = x, y
        if sp > 60 then return false end
        if sp > 2.2 then
            for _, o in ipairs(Z.near(x, y, z, 1.9, 8)) do
                if not hit[o.z] then
                    hit[o.z] = true
                    Z.hurt(o.z, sp * 0.42, { src = { x = o.x - dx * 20, y = o.y - dy * 20 }, push = min(6, sp * 0.5), down = true, env = true, c = { 0.9, 0.82, 0.7 } })
                    PH.blood(o.x, o.y, z, 6)
                    FX.sound("impact", o.x, o.y, z); FX.shake(2.5, 0.15)
                end
            end
            if sp > 4.5 and q.t > nb then
                nb = q.t + 0.22
                if PH.breakAt(x + dx / dt * 0.12, y + dy / dt * 0.12, z, 1.7, 5, 4) > 0 then shake_windows(v, 3) end
            end
        end
        if ZombRand(3) == 0 and sp > 3 then FX.mist(x, y, z, { 0.62, 0.56, 0.48 }, rnd(90, 170), 0.9, 0.35, 6) end
        return q.t > 2.5 and sp < 0.4
    end, function() rolling[v] = nil end)
end
-- \229\156\176\228\184\138\227\128\129\231\137\134\228\184\138\230\191\186\232\161\128\239\188\136\233\129\138\230\136\178\232\135\170\229\183\177\231\154\132\232\161\128\232\183\161\239\188\140\230\156\131\228\184\128\231\155\180\231\149\153\232\145\151\239\188\137
function PH.blood(x, y, z, n)
    if ES.conf().noBlood then return end
    local sq = getCell():getGridSquare(floor(x), floor(y), floor(z))
    if sq then addBloodSplat(sq, n or 4) end
end

-- =====================================================================
-- \231\162\142\229\161\138\239\188\154\230\140\137\231\156\159\229\175\166\231\154\132\233\135\141\229\138\155\232\144\189\228\184\139\227\128\129\229\189\136\232\183\179\227\128\129\230\137\147\230\187\190\227\128\129\230\146\158\231\137\134\227\128\129\228\184\128\229\177\164\229\177\164\230\142\137\228\184\139\229\142\187\227\128\129\229\160\134\230\136\144\228\184\128\229\160\134\239\188\140\233\163\155\229\190\151\229\191\171\231\154\132\227\128\129\229\190\158\233\171\152\232\153\149\231\160\184\228\184\139\228\190\134\231\154\132\233\131\189\230\156\131\229\130\183\229\136\176\230\174\173\229\177\141
-- =====================================================================
local G = 627                       -- \230\175\143\229\177\164\230\168\147 3 \231\177\179 = 192 \229\131\143\231\180\160\239\188\140\230\137\128\228\187\165 9.8 \231\177\179\230\175\143\231\167\146\230\150\185\229\164\167\231\180\132\230\152\175 627 \229\131\143\231\180\160\230\175\143\231\167\146\230\150\185
local STOREY = 192
PH.G, PH.STOREY = G, STOREY
local chunks = 0
PH.maxChunks = 600
local function blockedAt(cell, x, y, z, x2, y2)
    local a = cell:getGridSquare(floor(x), floor(y), z)
    local b = cell:getGridSquare(floor(x2), floor(y2), z)
    if not a or not b or a == b then return false end
    return a:isBlockedTo(b)
end
-- \232\133\179\228\184\139\230\156\128\233\171\152\231\154\132\230\168\147\230\157\191\233\155\162\229\186\149\229\177\164\229\156\176\233\157\162\229\164\154\229\176\145\229\131\143\231\180\160\227\128\130\230\168\147\230\157\191\229\161\140\230\142\137\231\154\132\229\156\176\230\150\185\230\156\131\228\184\128\231\155\180\230\142\137\229\136\176\229\186\149
local function groundUp(cell, x, y, z0, up)
    for k = floor((up + 12) / STOREY), 1, -1 do
        local sq = cell:getGridSquare(floor(x), floor(y), z0 + k)
        if sq and sq:hasFloor() then return k * STOREY end
    end
    return 0
end
PH.groundUp = groundUp
-- \230\157\144\232\179\170\239\188\154bounce \229\189\136\230\128\167  grip \230\145\169\230\147\166  heavy \229\164\154\233\135\141\239\188\136\233\135\141\231\154\132\233\163\155\228\184\141\233\129\160\227\128\129\232\144\189\229\156\176\230\130\182\233\159\191\239\188\137  spin \232\189\137\229\164\154\229\191\171  thick \229\164\154\229\142\154\239\188\136\230\160\188\239\188\137  drag \231\169\186\230\176\163\233\152\187\229\138\155  term \230\156\128\229\191\171\230\142\137\229\164\154\229\191\171\239\188\136\231\180\153\227\128\129\229\184\131\227\128\129\232\145\137\229\173\144\233\163\132\232\145\151\232\144\189\239\188\137  pile \229\160\134\232\181\183\228\190\134\229\164\154\233\171\152
local MAT = {
    wall = { bounce = 0.18, grip = 9, heavy = 1.4, spin = 5, thick = 0.10, dust = { 0.74, 0.70, 0.64 }, pile = 6, snd = "crumble" },
    stone = { bounce = 0.16, grip = 9, heavy = 1.7, spin = 5, thick = 0.13, dust = { 0.66, 0.64, 0.60 }, pile = 8, snd = "crumble" },
    plaster = { bounce = 0.14, grip = 9, heavy = 1.0, spin = 7, thick = 0.05, dust = { 0.90, 0.88, 0.84 }, pile = 4 },
    wood = { bounce = 0.36, grip = 6, heavy = 0.85, spin = 10, thick = 0.035, pile = 3 },
    metal = { bounce = 0.42, grip = 4, heavy = 1.2, spin = 8, thick = 0.025, spark = true, pile = 3 },
    glass = { bounce = 0.24, grip = 5, heavy = 0.7, spin = 15, thick = 0, shine = true, pile = 1 },
    ceramic = { bounce = 0.26, grip = 6, heavy = 0.8, spin = 12, thick = 0.02, shine = true, pile = 2 },
    plastic = { bounce = 0.48, grip = 4, heavy = 0.6, spin = 12, thick = 0.015, pile = 2 },
    cloth = { bounce = 0.05, grip = 9, heavy = 0.45, spin = 5, thick = 0, drag = 1.7, term = 150, pile = 1 },
    paper = { bounce = 0.05, grip = 8, heavy = 0.3, spin = 8, thick = 0, drag = 1.9, term = 90, pile = 0.5 },
    leaf = { bounce = 0.05, grip = 8, heavy = 0.35, spin = 9, thick = 0, drag = 1.8, term = 120, pile = 0.5 },
}
PH.MAT = MAT
local V1 = 78.4                      -- \232\177\142\231\155\180\230\150\185\229\144\145 1 \230\160\188\233\171\152 = \229\185\190\229\131\143\231\180\160\239\188\136\228\191\175\232\166\150\232\167\146\230\138\138\233\171\152\229\186\166\229\163\147\231\159\174\228\186\134\228\184\128\233\187\158\239\188\137
PH.V1 = V1
local LX, LY, LZ = -0.42, -0.50, 0.757         -- \229\133\137\229\190\158\229\183\166\228\184\138\230\150\185\231\133\167\228\184\139\228\190\134
-- \231\185\158\232\187\184 (kx, ky, kz) \232\189\137 a \229\188\167\229\186\166
local function turn(x, y, z, kx, ky, kz, a)
    local c, s = cos(a), sin(a)
    local d = (kx * x + ky * y + kz * z) * (1 - c)
    return x * c + (ky * z - kz * y) * s + kx * d, y * c + (kz * x - kx * z) * s + ky * d, z * c + (kx * y - ky * x) * s + kz * d
end
-- \229\138\155\229\160\180\239\188\154\233\187\145\230\180\158\230\138\138\231\162\142\229\161\138\229\144\184\233\128\178\229\142\187\227\128\129\233\190\141\229\141\183\233\162\168\230\138\138\231\162\142\229\161\138\230\141\178\232\181\183\228\190\134\227\128\130fn(\231\162\142\229\161\138, \233\155\162\228\184\173\229\191\131 dx dy, \232\183\157\233\155\162, dt)\239\188\140\232\191\148\229\155\158 true = \232\162\171\229\144\158\230\142\137
local fields = {}
function PH.field(x, y, z, r, sec, fn)
    local o = { x = x, y = y, z = z, r = r, r2 = r * r, fn = fn, till = ES.clock() + sec }
    fields[#fields + 1] = o
    return o
end
-- \229\144\184\239\188\154\232\182\138\233\157\160\232\191\145\228\184\173\229\191\131\232\182\138\229\191\171\239\188\140\230\142\137\233\128\178\229\142\187\229\176\177\230\178\146\228\186\134
function PH.pull(x, y, z, r, sec, k)
    return PH.field(x, y, z, r, sec, function(c, dx, dy, d, dt)
        if d < 0.45 then return true end
        local a = (k or 26) * (0.35 + 1.4 * (1 - d / r)) * dt
        c.vx, c.vy = c.vx * (1 - dt * 1.6) + dx / d * a - dy / d * a * 0.45, c.vy * (1 - dt * 1.6) + dy / d * a + dx / d * a * 0.45
        c.vz = c.vz + (G * 0.96 + (90 - c.up + c.gu) * 5) * dt
        c.w = max(c.w, 5)
    end)
end
-- \229\141\183\239\188\154\231\185\158\232\145\151\228\184\173\229\191\131\232\189\137\239\188\140\232\182\138\232\189\137\232\182\138\233\171\152\239\188\140\229\136\176\233\160\130\231\148\169\229\135\186\229\142\187
function PH.swirl(x, y, z, r, sec, k)
    return PH.field(x, y, z, r, sec, function(c, dx, dy, d, dt)
        d = max(0.2, d)
        local v = (k or 9) * (0.6 + 0.5 * (1 - d / r))
        local tx, ty = -dy / d * v + dx / d * 2.4, dx / d * v + dy / d * 2.4
        local q = min(1, dt * 4)
        c.vx, c.vy = c.vx + (tx - c.vx) * q, c.vy + (ty - c.vy) * q
        if c.up - c.gu < 330 then c.vz = min(260, c.vz + G * 1.7 * dt) end
        c.w = max(c.w, 6)
    end)
end
-- \230\175\143\229\185\128\230\138\138\233\153\132\232\191\145\231\154\132\230\174\173\229\177\141\230\140\137\230\160\188\229\173\144\230\148\190\229\165\189\239\188\140\229\185\190\231\153\190\231\137\135\231\162\142\229\161\138\230\159\165\232\181\183\228\190\134\230\137\141\228\184\141\230\133\162
local crowd, crowdAt = {}, -1
local function crowdOf(x, y, lv)
    local t = ES.clock()
    if t ~= crowdAt then
        crowdAt, crowd = t, {}
        for _, o in ipairs(Z.all()) do local k = floor(o.x) * 100000 + floor(o.y); local l = crowd[k]; if l then l[#l + 1] = o else crowd[k] = { o } end end
    end
    local l = crowd[floor(x) * 100000 + floor(y)]
    if l then for i = 1, #l do local o = l[i]; if abs(o.lv - lv) < 0.95 and not o.z:isDead() then return o end end end
end
local piles, floorsGone = {}, 0
function PH.floorGone() floorsGone = floorsGone + 1 end
local function pileKey(x, y, k) return k * 1e11 + floor(x * 3) * 1e6 + floor(y * 3) end
-- list \232\163\161\230\175\143\231\137\135\239\188\154{ x, y, up, vx, vy, vz, l, c = { \229\155\155\229\128\139\232\167\146 dx dy u v } }\227\128\130side \230\152\175\229\174\131\229\142\159\228\190\134\232\178\188\229\156\168\229\147\170\233\157\162\231\137\134\228\184\138\239\188\136"F" \230\168\147\230\157\191\239\188\137
-- z \230\152\175\229\174\131\229\142\159\228\190\134\229\156\168\231\172\172\229\185\190\229\177\164\239\188\155up \229\190\158\233\130\163\228\184\128\229\177\164\231\154\132\229\156\176\233\157\162\231\174\151\232\181\183
local function flyChunks(tex, list, z, col, life, side, mat)
    local n = #list
    if n == 0 then return end
    chunks = chunks + n
    local m = MAT[mat or "wood"] or MAT.wood
    local hits = {}
    local z0 = min(z, 0)                          -- \229\190\158\230\156\128\229\186\149\228\184\139\231\154\132\229\156\176\233\157\162\231\174\151\233\171\152\229\186\166\239\188\140\230\168\147\228\184\138\231\154\132\231\162\142\229\161\138\230\137\141\232\131\189\228\184\128\232\183\175\230\142\137\229\136\176\232\161\151\228\184\138
    local lift = (z - z0) * STOREY
    -- \232\178\188\229\156\150\229\185\179\233\157\162 -> \231\171\139\233\171\148\239\188\154u \230\178\191\232\145\151\231\137\134\239\188\140v \230\156\157\228\184\138
    local ux, uy, wx, wy, wz = 1, 0, 0, 0, 1
    if side == "W" then ux, uy = 0, 1 elseif side == "F" then wx, wy, wz = 0, 1, 0 elseif side ~= "N" then ux, uy = 0.7071, -0.7071 end
    for i = 1, n do
        local q = list[i]
        local c, p = q.c, {}
        local ha, hb = 0, 0
        for k = 0, 3 do
            local sx, sy = c[k * 4 + 1], c[k * 4 + 2]
            local a, b
            if side == "F" then a, b = sx, sy elseif side == "N" then a, b = sx / 64, (sx * 0.5 - sy) / V1 elseif side == "W" then a, b = -sx / 64, (-sx * 0.5 - sy) / V1 else a, b = sx / 90.5, -sy / V1 end
            p[k * 2 + 1], p[k * 2 + 2] = a, b
            ha, hb = max(ha, abs(a)), max(hb, abs(b))
        end
        q.p, q.ha, q.hb = p, ha, hb
        local o = q.o                               -- \232\135\170\229\183\177\229\184\182\228\186\134\230\156\157\229\144\145\239\188\136\229\128\146\228\184\139\228\190\134\228\187\165\229\190\140\230\137\141\231\162\142\231\154\132\239\188\137
        if o then q.ux, q.uy, q.uz, q.wx, q.wy, q.wz = o[1], o[2], o[3], o[4], o[5], o[6] else q.ux, q.uy, q.uz, q.wx, q.wy, q.wz = ux, uy, 0, wx, wy, wz end
        q.up, q.gu, q.ph = q.up + lift, lift, 0
        -- \231\191\187\230\187\190\231\154\132\232\187\184\239\188\154\229\164\167\233\171\148\230\169\171\229\156\168\233\163\155\232\161\140\230\150\185\229\144\145\228\184\138\239\188\140\229\131\143\231\156\159\231\154\132\232\162\171\230\142\128\231\191\187
        local L = max(0.1, sqrt(q.vx * q.vx + q.vy * q.vy))
        local kx, ky, kz = -q.vy / L + rnd(-0.5, 0.5), q.vx / L + rnd(-0.5, 0.5), rnd(-0.6, 0.6)
        local K = max(0.01, sqrt(kx * kx + ky * ky + kz * kz))
        q.kx, q.ky, q.kz = kx / K, ky / K, kz / K
        q.w = q.w or m.spin * rnd(0.5, 1.4) * min(1.6, 0.5 + L * 0.14)
    end
    -- \231\174\151\229\165\189\230\175\143\231\137\135\229\155\155\229\128\139\232\167\146\229\156\168\231\149\171\233\157\162\228\184\138\231\154\132\229\129\143\231\167\187\227\128\129\228\186\174\229\186\166
    local function shape(q)
        local ax, ay = (q.ux - q.uy) * 64, (q.ux + q.uy) * 32 - q.uz * V1
        local bx, by = (q.wx - q.wy) * 64, (q.wx + q.wy) * 32 - q.wz * V1
        local nx, ny, nz = q.uy * q.wz - q.uz * q.wy, q.uz * q.wx - q.ux * q.wz, q.ux * q.wy - q.uy * q.wx
        local front = nx * 0.61 + ny * 0.61 + nz * 0.5
        if front < 0 then nx, ny, nz = -nx, -ny, -nz end
        local lit = max(0, nx * LX + ny * LY + nz * LZ)
        q.b = 0.62 + 0.50 * lit
        q.shine = m.shine and max(0, lit - 0.82) * 5 or 0
        local t = q.thick or m.thick
        q.tx, q.ty = -(nx - ny) * 64 * t, -(nx + ny) * 32 * t + nz * V1 * t
        local p, e = q.p, q.e or {}
        for k = 0, 3 do local a, b = p[k * 2 + 1], p[k * 2 + 2]; e[k * 2 + 1], e[k * 2 + 2] = ax * a + bx * b, ay * a + by * b end
        q.e = e
    end
    local seen = floorsGone
    return FX.add({ life = life, step = function(s, dt)
        local cell = getCell()
        dt = min(dt, 0.034)
        -- \230\153\130\233\150\147\229\129\156\228\186\134\239\188\154\229\137\155\231\130\184\233\150\139\231\154\132\233\130\163\228\184\128\228\184\139\231\133\167\230\168\163\233\163\155\239\188\140\231\132\182\229\190\140\229\133\168\233\131\168\230\135\184\229\156\168\229\141\138\231\169\186\239\188\140\231\173\137\230\153\130\233\150\147\230\129\162\229\190\169\230\137\141\232\144\189\228\184\139\228\190\134
        if Z.worldStopped() then
            s.hang = s.hang or s.t + 0.24
            if s.t >= s.hang then s.t = s.t - dt * 0.97; dt = dt * 0.03 end
        else s.hang = nil end
        local nf, now = #fields, 0
        if nf > 0 then
            now = ES.clock()
            for j = nf, 1, -1 do if fields[j].till < now or now < fields[j].till - 60 then table.remove(fields, j) end end
            nf = #fields
        end
        s.fr = (s.fr or 0) + 1
        local woke = seen ~= floorsGone            -- \230\156\137\230\168\147\230\157\191\229\161\140\228\186\134\239\188\154\229\129\156\229\156\168\228\184\138\233\157\162\231\154\132\228\185\159\232\166\129\232\183\159\232\145\151\230\142\137
        seen = floorsGone
        local half = chunks > 220                  -- \231\162\142\229\161\138\229\164\154\231\154\132\230\153\130\229\128\153\239\188\140\230\175\143\231\137\135\233\154\148\228\184\128\229\185\128\230\137\141\232\189\137\228\184\128\230\172\161
        for i = 1, n do
            local c = list[i]
            local go = not half or (i + s.fr) % 2 == 0
            if nf > 0 and not c.gone then
                for j = 1, nf do
                    local f = fields[j]
                    local dx, dy = f.x - c.x, f.y - c.y
                    local d2 = dx * dx + dy * dy
                    if d2 < f.r2 and abs(z0 + c.up / STOREY - f.z) < 2.2 then
                        if c.rest then c.rest, c.flat, c.w = nil, nil, 4 end
                        c.flat = nil
                        if f.fn(c, dx, dy, sqrt(d2), dt) then c.gone = true; break end
                    end
                end
            end
            if woke and c.rest and c.gu > 0 then
                local g = groundUp(cell, c.x, c.y, z0, c.up)
                if g < c.gu then c.gu, c.ph, c.rest, c.flat, c.w, c.vz, c.dmg = g, 0, nil, nil, rnd(1, 4), 0, true end
            end
            if not c.rest and not c.gone then
                c.vz = c.vz - G * dt
                if m.drag then                                    -- \231\180\153\227\128\129\229\184\131\227\128\129\232\145\137\229\173\144\239\188\154\231\169\186\230\176\163\233\152\187\229\138\155\229\164\167\239\188\140\229\183\166\229\143\179\233\163\132\232\145\151\232\144\189
                    local f = max(0, 1 - m.drag * dt)
                    c.vx, c.vy = c.vx * f, c.vy * f
                    if c.vz < -m.term then c.vz = -m.term; c.x = c.x + sin(s.t * 5 + i) * 0.5 * dt end
                end
                local nx, ny = c.x + c.vx * dt, c.y + c.vy * dt
                local lv = z0 + floor(c.up / STOREY)
                if floor(nx) ~= floor(c.x) or floor(ny) ~= floor(c.y) then
                    if blockedAt(cell, c.x, c.y, lv, nx, ny) then
                        if floor(nx) ~= floor(c.x) then c.vx = -c.vx * 0.35 end
                        if floor(ny) ~= floor(c.y) then c.vy = -c.vy * 0.35 end
                        c.w = -c.w * 0.7
                    else c.x, c.y = nx, ny; c.gu = groundUp(cell, nx, ny, z0, c.up) end
                else c.x, c.y = nx, ny end
                c.up = c.up + c.vz * dt
                if c.flat then                                    -- \229\191\171\229\129\156\228\186\134\239\188\154\230\133\162\230\133\162\232\186\186\229\185\179
                    c.flat = c.flat + dt * 7
                    local k = min(1, c.flat)
                    local x, y, h = c.ux + (c.fx - c.ux) * k, c.uy + (c.fy - c.uy) * k, c.uz * (1 - k)
                    local L = max(0.01, sqrt(x * x + y * y + h * h))
                    c.ux, c.uy, c.uz = x / L, y / L, h / L
                    x, y, h = c.wx + (c.gx - c.wx) * k, c.wy + (c.gy - c.wy) * k, c.wz * (1 - k)
                    L = max(0.01, sqrt(x * x + y * y + h * h))
                    c.wx, c.wy, c.wz = x / L, y / L, h / L
                elseif go and c.w ~= 0 then
                    local a = c.w * dt * (half and 2 or 1)
                    c.ux, c.uy, c.uz = turn(c.ux, c.uy, c.uz, c.kx, c.ky, c.kz, a)
                    c.wx, c.wy, c.wz = turn(c.wx, c.wy, c.wz, c.kx, c.ky, c.kz, a)
                end
                if go or not c.e or c.flat then shape(c) end
                local low = (abs(c.uz) * c.ha + abs(c.wz) * c.hb) * V1 + c.gu            -- \230\156\128\228\189\142\231\154\132\232\167\146\233\155\162\228\184\173\229\191\131\229\164\154\233\129\160
                if c.up <= low + 50 then low = low + (piles[pileKey(c.x, c.y, z0 + floor(c.gu / STOREY) + 40)] or 0) end          -- \228\184\139\233\157\162\229\183\178\231\182\147\229\160\134\228\186\134\230\157\177\232\165\191
                -- \231\160\184\229\136\176\230\174\173\229\177\141\239\188\154\232\182\138\233\135\141\232\182\138\229\191\171\232\182\138\231\150\188\239\188\155\229\190\158\230\168\147\228\184\138\230\142\137\228\184\139\228\190\134\231\154\132\231\174\151\228\184\138\229\190\128\228\184\139\231\154\132\233\128\159\229\186\166
                local v2 = c.vx * c.vx + c.vy * c.vy + (c.vz < -230 and (c.vz / 78) ^ 2 or 0)
                if c.dmg and s.t < 4 and c.up - c.gu < 120 and v2 > 10 then
                    local o = crowdOf(c.x, c.y, z0 + floor(c.gu / STOREY))
                    if o and not hits[o.z] then
                        hits[o.z] = true
                        c.dmg = nil
                        Z.hurt(o.z, min(c.whole and 4 or 1.8, (0.10 + sqrt(v2) * 0.07 * m.heavy) * (c.whole and 3 or 1)), { src = { x = o.x - c.vx, y = o.y - c.vy }, down = v2 * m.heavy > 26, push = min(3, sqrt(v2) * 0.2), env = true, c = { 0.9, 0.82, 0.7 } })
                        c.vx, c.vy = c.vx * -0.25, c.vy * -0.25
                        if v2 > 20 then PH.blood(o.x, o.y, z0 + floor(c.gu / STOREY), 2) end
                    end
                end
                if c.up <= low then
                    c.up = low
                    if c.whole and c.vz < -190 then c.whole(c, z0); c.gone = true                          -- \230\149\180\228\187\182\233\163\155\229\135\186\229\142\187\231\154\132\229\174\182\229\133\183\239\188\154\232\144\189\229\156\176\230\137\141\230\145\148\231\162\142
                    elseif c.vz < -100 then
                        local gz = z0 + floor(c.gu / STOREY)
                        if c.vz < -240 and ZombRand(5) == 0 and s.t < 3 then FX.sound(m.spark and "swords" or m.shine and "icebreak" or "impact", c.x, c.y, gz) end
                        if m.dust and c.vz < -200 and ZombRand(3) == 0 then FX.mist(c.x, c.y, gz, m.dust, rnd(50, 100), 0.7, 0.35, 4) end
                        if m.spark and c.vz < -200 then FX.bits(c.x, c.y, gz, S.fire, { n = 2, sp = 2, vz = 90, g = 300, up = 3, size = 7, life = 0.3 }) end
                        c.vz = -c.vz * m.bounce; c.vx, c.vy = c.vx * 0.66, c.vy * 0.66
                        c.w = c.w * rnd(0.4, 0.9)
                        c.kx, c.ky, c.kz = c.kx * 0.6 - c.vy * 0.1, c.ky * 0.6 + c.vx * 0.1, c.kz * 0.6 + rnd(-0.4, 0.4)
                        local K = max(0.01, sqrt(c.kx * c.kx + c.ky * c.ky + c.kz * c.kz))
                        c.kx, c.ky, c.kz = c.kx / K, c.ky / K, c.kz / K
                    else
                        c.vz = 0
                        if not c.flat then
                            c.flat, c.w = 0, 0
                            local L = sqrt(c.ux * c.ux + c.uy * c.uy)
                            if L < 0.05 then c.fx, c.fy = 1, 0 else c.fx, c.fy = c.ux / L, c.uy / L end
                            local sg = (c.wx * -c.fy + c.wy * c.fx) >= 0 and 1 or -1
                            c.gx, c.gy = -c.fy * sg, c.fx * sg
                        end
                        local f = max(0, 1 - m.grip * dt)
                        c.vx, c.vy = c.vx * f, c.vy * f
                        if c.flat >= 1 and abs(c.vx) + abs(c.vy) < 0.25 then
                            c.rest, c.whole = true, nil
                            if abs(c.tx) + abs(c.ty) < 6 then c.tx, c.ty = 0, 0 end
                            local k = pileKey(c.x, c.y, z0 + floor(c.gu / STOREY) + 40)
                            local h = piles[k] or 0
                            c.up = c.gu + h + 1
                            piles[k] = min(44, h + (m.pile or 3) * (c.ha + c.hb) * 1.6)
                        end
                    end
                end
            end
        end
    end, g0 = function(s)                -- \229\189\177\229\173\144\239\188\154\233\155\162\229\156\176\232\182\138\233\171\152\232\182\138\230\183\161\232\182\138\229\164\167
        local left = s.life - s.t
        local a = (left < 1.5 and left / 1.5 or 1) * 0.15
        for i = 1, n, 2 do
            local c = list[i]
            local h = c.up - c.gu
            if not c.rest and not c.gone and h < 260 then FX.flat(T.dark, c.x, c.y, z0 + c.gu / STOREY, (c.ha + c.hb) * (0.55 + h * 0.003), 0, 0, 0, 0, a * (1 - h / 260), 0) end
        end
    end, w0 = function(s)
        local left = s.life - s.t
        local a = left < 1.5 and left / 1.5 or 1
        local R = getRenderer()
        local W, H = FX.size()
        local r, g, b = col[1], col[2], col[3]
        local bx, by = at(0, 0, z0, 0)
        local plain = chunks > 380                       -- \229\164\170\229\164\154\231\154\132\230\153\130\229\128\153\229\176\143\231\162\142\231\137\135\228\184\141\229\162\138\229\142\154\229\186\166
        for i = 1, n do
            local c = list[i]
            local e = c.e
            if e and not c.gone then
                local x0, y0 = c.x, c.y
                local sx, sy = bx + (x0 - y0) * 64, by + (x0 + y0) * 32 - c.up
                if sx > -120 and sy > -160 and sx < W + 120 and sy < H + 160 then
                    local q, k = c.c, c.l * c.b
                    if (c.tx ~= 0 or c.ty ~= 0) and (not plain or c.whole or i % 2 == 0) then                    -- \232\131\140\233\157\162\233\130\163\228\184\128\229\177\164\229\163\147\230\154\151\239\188\140\231\156\139\232\145\151\230\156\137\229\142\154\229\186\166\239\188\155\230\149\180\228\187\182\231\154\132\229\174\182\229\133\183\229\164\154\229\162\138\229\185\190\229\177\164
                        for j = c.whole and 3 or 1, 1, -1 do
                            local d = k * (c.whole and 0.40 + 0.08 * (3 - j) or 0.45)
                            local x, y = sx + c.tx * (c.whole and j / 3 or 1), sy + c.ty * (c.whole and j / 3 or 1)
                            R:renderPoly(tex, x + e[1], y + e[2], x + e[3], y + e[4], x + e[5], y + e[6], x + e[7], y + e[8], r * d, g * d, b * d, a, q[3], q[4], q[7], q[8], q[11], q[12], q[15], q[16])
                        end
                    end
                    k = k + c.shine
                    R:renderPoly(tex, sx + e[1], sy + e[2], sx + e[3], sy + e[4], sx + e[5], sy + e[6], sx + e[7], sy + e[8], min(1, r * k), min(1, g * k), min(1, b * k), a, q[3], q[4], q[7], q[8], q[11], q[12], q[15], q[16])
                end
            end
        end
    end, done = function() chunks = chunks - n; if chunks <= 0 then chunks, piles = 0, {} end end })
end
PH.flyChunks = flyChunks
-- \230\138\138\228\184\128\229\128\139\231\137\169\233\171\148\231\154\132\232\178\188\229\156\150\229\136\135\230\136\144\228\184\141\232\166\143\229\137\135\231\154\132\231\162\142\231\137\135\239\188\140\230\175\143\231\137\135\232\168\152\232\145\151\232\135\170\229\183\177\229\142\159\228\190\134\231\154\132\228\189\141\231\189\174\227\128\130side\239\188\154"N" \229\140\151\231\137\134 "W" \232\165\191\231\137\134 "F" \230\168\147\230\157\191\239\188\140\229\133\182\233\164\152\230\140\137\231\171\139\229\156\168\230\160\188\229\173\144\228\184\173\233\150\147\231\174\151\239\188\155size \230\175\143\231\137\135\229\164\167\231\180\132\229\164\154\229\164\167
local function cut(o, side, sq, size, other)
    local sp = o:getSprite()
    if not sq or not sp or not sp:getName() then return end
    local tx = other or getTexture(sp:getName())
    if not tx then return end
    local W, H, ox, oy = tx:getWidth(), tx:getHeight(), tx:getOffsetX(), tx:getOffsetY()
    if W < 5 or H < 5 then return end
    local x0, y0 = tx:getWidthOrig() / 2, tx:getHeightOrig() - 64                 -- \232\178\188\229\156\150\228\184\138\229\147\170\228\184\128\233\187\158\229\176\141\232\145\151\230\160\188\229\173\144\231\154\132\233\160\130\233\187\158\239\188\136\229\164\167\230\168\185\231\154\132\232\178\188\229\156\150\230\155\180\229\164\167\239\188\137
    local u0, v0, du, dv = tx:getXStart(), tx:getYStart(), tx:getXEnd() - tx:getXStart(), tx:getYEnd() - tx:getYStart()
    local x, y = sq:getX(), sq:getY()
    local busy = chunks > PH.maxChunks * 0.5
    local li = max(0.35, min(1, sq:getLightLevel(0)))
    local list = {}
    if side == "F" then                              -- \230\168\147\230\157\191\230\152\175\229\185\179\231\154\132\232\143\177\229\189\162\239\188\140\230\178\191\232\145\151\230\160\188\229\173\144\229\136\135
        local n = (busy or size == 0) and 1 or 2
        if chunks + n * n > PH.maxChunks then return end
        for i = 0, n - 1 do for j = 0, n - 1 do
            local am, bm = (i + 0.5) / n, (j + 0.5) / n
            local c = {}
            for k = 0, 3 do
                local a, b = (i + ((k == 1 or k == 2) and 1 or 0)) / n, (j + (k >= 2 and 1 or 0)) / n
                c[k * 4 + 1], c[k * 4 + 2] = a - am, b - bm
                c[k * 4 + 3], c[k * 4 + 4] = u0 + du * ((a - b) * 64 + x0 - ox) / W, v0 + dv * ((a + b) * 32 + y0 - oy) / H
            end
            list[#list + 1] = { x = x + am, y = y + bm, up = 0, l = rnd(0.9, 1), c = c }
        end end
        return tx, list, li
    end
    local half = size == "half"
    local cell = half and 9999 or size == 0 and 9999 or size or (busy and 40 or W * H > 14000 and 30 or 24)
    local nx, ny = max(1, floor(W / cell + 0.5)), max(1, floor(H / cell + 0.5))
    if half then ny = H > 150 and 3 or 2 end
    local slope = half and H * rnd(0.06, 0.12) * (rint(2) == 1 and 1 or -1) or 0
    if chunks + nx * ny > PH.maxChunks then return end
    -- \230\138\150\229\139\149\233\129\142\231\154\132\231\182\178\230\160\188\239\188\154\231\155\184\233\132\176\231\162\142\231\137\135\231\154\132\233\130\138\229\176\141\229\190\151\228\184\138\239\188\140\229\131\143\231\156\159\231\154\132\232\163\130\233\150\139
    local gx, gy = {}, {}
    for j = 0, ny do for i = 0, nx do
        local k = j * (nx + 1) + i
        gx[k] = i * W / nx + ((i > 0 and i < nx) and rnd(-0.36, 0.36) * W / nx or 0)
        gy[k] = j * H / ny + ((j > 0 and j < ny) and (half and (i == 0 and slope or -slope) or rnd(-0.36, 0.36) * H / ny) or 0)
    end end
    for j = 0, ny - 1 do for i = 0, nx - 1 do
        local a, b, c, d = j * (nx + 1) + i, j * (nx + 1) + i + 1, (j + 1) * (nx + 1) + i + 1, (j + 1) * (nx + 1) + i
        local mx, my = (gx[a] + gx[b] + gx[c] + gx[d]) / 4, (gy[a] + gy[b] + gy[c] + gy[d]) / 4
        -- \233\128\153\228\184\128\229\161\138\229\156\168\228\184\150\231\149\140\232\163\161\231\154\132\228\189\141\231\189\174
        local px, py = ox + mx - x0, oy + my - y0
        local wx, wy, base
        if side == "N" then local k = max(0, min(1, px / 64)); wx, wy, base = x + k, y + 0.06, k * 32
        elseif side == "W" then local k = max(0, min(1, -px / 64)); wx, wy, base = x + 0.06, y + k, k * 32
        else wx, wy, base = x + 0.5 + px / 128, y + 0.5 - px / 128, 32 end
        list[#list + 1] = { x = wx, y = wy, up = max(0, base - py), px = px, py = py, l = rnd(0.86, 1),
            c = { gx[a] - mx, gy[a] - my, u0 + du * gx[a] / W, v0 + dv * gy[a] / H, gx[b] - mx, gy[b] - my, u0 + du * gx[b] / W, v0 + dv * gy[b] / H,
                gx[c] - mx, gy[c] - my, u0 + du * gx[c] / W, v0 + dv * gy[c] / H, gx[d] - mx, gy[d] - my, u0 + du * gx[d] / W, v0 + dv * gy[d] / H } }
    end end
    return tx, list, li
end
PH.cut = cut
-- \231\130\184\233\150\139\239\188\154\231\162\142\231\137\135\229\190\158 (sx, sy) \229\190\128\229\164\150\233\163\155\227\128\130q\239\188\154fall \228\184\141\230\152\175\231\130\184\231\154\132\227\128\129\230\152\175\232\135\170\229\183\177\229\161\140\228\184\139\228\190\134\231\154\132\239\188\155size \230\175\143\231\137\135\229\164\154\229\164\167\239\188\155sq \231\137\169\233\171\148\229\183\178\231\182\147\228\184\141\229\156\168\229\156\176\229\156\150\228\184\138\230\153\130\229\142\159\228\190\134\231\154\132\230\160\188\229\173\144\239\188\155kg \229\164\154\233\135\141
local function shatter(o, side, sx, sy, power, mat, q)
    q = q or {}
    local sq = q.sq or o:getSquare()
    local tx, list, li = cut(o, side, sq, q.size)
    if not tx then return 0 end
    local m = MAT[mat] or MAT.wood
    local hv = m.heavy
    for i, c in ipairs(list) do
        local ddx, ddy = c.x - sx, c.y - sy
        local dd = max(0.4, sqrt(ddx * ddx + ddy * ddy))
        if q.fall then
            c.vx, c.vy, c.vz = rnd(-0.5, 0.5), rnd(-0.5, 0.5), rnd(-60, 0)
            c.w = rnd(0.3, 2.2)
        else
            local f = power * rnd(0.45, 1.25) / (0.7 + dd * 0.28) / hv
            -- \233\155\162\231\136\134\231\130\184\228\184\173\229\191\131\232\182\138\232\191\145\227\128\129\232\182\138\233\157\160\228\184\139\231\154\132\231\162\142\229\161\138\232\162\171\230\142\128\229\190\151\232\182\138\233\171\152
            c.vx, c.vy, c.vz = ddx / dd * f + rnd(-0.8, 0.8), ddy / dd * f + rnd(-0.8, 0.8), (rnd(40, 200) + f * 17) / hv ^ 0.5
        end
        c.dmg = (i % 3 == 0 or q.fall and i % 2 == 0) and hv > 0.5
    end
    local k = q.tint                                  -- \231\135\146\231\132\166\231\154\132\231\153\188\233\187\145\239\188\140\229\135\141\228\189\143\231\154\132\231\153\188\232\151\141
    flyChunks(tx, list, sq:getZ(), k and { li * k[1], li * k[2], min(1, li * k[3]) } or { li, li, li }, rnd(17, 26), side, mat)
    return #list
end
PH.shatter = shatter
-- \228\184\128\229\136\128\229\133\169\230\150\183\239\188\154\230\150\183\229\143\163\230\150\156\232\145\151\239\188\140\228\184\138\229\141\138\230\136\170\233\160\134\232\145\151\229\136\128\231\154\132\230\150\185\229\144\145\230\187\145\228\184\139\229\142\187\239\188\140\228\184\139\229\141\138\230\136\170\230\153\154\228\184\128\233\187\158\230\137\141\229\128\146
function PH.slice(o, side, sq, dx, dy, mat)
    local tx, list, li = cut(o, side, sq, "half")
    if not tx then return 0 end
    local L = max(0.1, sqrt(dx * dx + dy * dy))
    dx, dy = dx / L, dy / L
    local n = #list
    for i, c in ipairs(list) do                       -- 1 \230\152\175\230\156\128\228\184\138\233\157\162\228\184\128\230\136\170
        local k = n > 1 and (n - i) / (n - 1) or 1
        c.vx, c.vy, c.vz = dx * (0.3 + 1.7 * k) + rnd(-0.15, 0.15), dy * (0.3 + 1.7 * k) + rnd(-0.15, 0.15), 10 + 60 * k
        c.w, c.dmg, c.thick = 0.4 + 1.6 * k * rnd(0.6, 1.2), k > 0.4, (MAT[mat] or MAT.wood).thick * 1.7
    end
    local x, y, z = sq:getX() + 0.5, sq:getY() + 0.5, sq:getZ()
    FX.add({ life = 0.12, w1 = function(s, k) local sx, sy = at(x, y, z, 70); FX.band(T.glow, sx - 60, sy + 20, sx + 60, sy - 20, 4 * (1 - k), 1, 1, 1, 1 - k) end })
    flyChunks(tx, list, z, { li, li, li }, rnd(17, 26), side, mat)
    return n
end
-- \230\149\180\228\187\182\230\142\128\233\163\155\239\188\154\229\174\182\229\133\183\227\128\129\230\169\159\229\153\168\229\156\168\231\169\186\228\184\173\231\191\187\230\187\190\239\188\140\232\144\189\229\156\176\233\130\163\228\184\128\228\184\139\230\137\141\230\145\148\231\162\142\227\128\130kg \232\182\138\233\135\141\233\163\155\229\190\151\232\182\138\232\191\145
function PH.hurl(o, sq, sx, sy, power, mat, kg)
    local tx, list, li = cut(o, nil, sq, 0)
    if not tx then return 0 end
    local c = list[1]
    local dx, dy = c.x - sx, c.y - sy
    local d = max(0.4, sqrt(dx * dx + dy * dy))
    local v = power * rnd(0.75, 1.15) / (0.7 + d * 0.22) / (0.75 + min(2.2, (kg or 20) / 45))
    c.vx, c.vy, c.vz = dx / d * v + rnd(-0.6, 0.6), dy / d * v + rnd(-0.6, 0.6), 130 + v * 24
    c.dmg, c.thick, c.w = true, 0.30, rnd(2.5, 5)
    local zz = sq:getZ()
    c.whole = function(q, z0)
        local _, l2 = cut(o, nil, sq)
        local gz = z0 + floor(q.gu / STOREY)
        FX.sound("impact", q.x, q.y, gz); FX.shake(2.5, 0.15)
        if not l2 then return end
        for i, e in ipairs(l2) do
            local a = rnd(0, TAU)
            local f = rnd(0.6, 3)
            e.x, e.y, e.up = q.x + rnd(-0.35, 0.35), q.y + rnd(-0.35, 0.35), rnd(4, 40)
            e.vx, e.vy, e.vz = q.vx * 0.55 + cos(a) * f, q.vy * 0.55 + sin(a) * f, rnd(60, 240)
            e.dmg = i % 3 == 0
        end
        ES.after(0, function() flyChunks(tx, l2, gz, { li, li, li }, rnd(15, 22), nil, mat) end)
    end
    flyChunks(tx, list, zz, { li, li, li }, 24, nil, mat)
    return 1
end
-- \232\174\147\228\184\128\228\187\182\230\157\177\232\165\191\232\135\170\229\183\177\230\181\174\232\181\183\228\190\134\239\188\136\229\164\177\233\135\141\227\128\129\229\191\181\229\138\155\239\188\137\239\188\154vz \229\190\128\228\184\138\229\164\154\229\191\171\239\188\140\230\142\165\228\184\139\228\190\134\231\148\177\229\138\155\229\160\180\231\174\161\232\145\151
function PH.raise(o, sq, mat, vz, vx, vy)
    local tx, list, li = cut(o, nil, sq, 0)
    if not tx then return nil end
    local c = list[1]
    c.vx, c.vy, c.vz, c.w, c.dmg, c.thick = vx or rnd(-0.3, 0.3), vy or rnd(-0.3, 0.3), vz or 90, rnd(0.4, 1.4), true, 0.30
    c.whole = function(q, z0)
        local _, l2 = cut(o, nil, sq)
        local gz = z0 + floor(q.gu / STOREY)
        FX.sound("impact", q.x, q.y, gz); FX.shake(2.5, 0.15)
        if not l2 then return end
        for i, e in ipairs(l2) do
            local a, f = rnd(0, TAU), rnd(0.6, 3)
            e.x, e.y, e.up, e.vx, e.vy, e.vz, e.dmg = q.x + rnd(-0.35, 0.35), q.y + rnd(-0.35, 0.35), rnd(4, 40), q.vx * 0.55 + cos(a) * f, q.vy * 0.55 + sin(a) * f, rnd(60, 240), i % 3 == 0
        end
        ES.after(0, function() flyChunks(tx, l2, gz, { li, li, li }, rnd(15, 22), nil, mat) end)
    end
    flyChunks(tx, list, sq:getZ(), { li, li, li }, 24, nil, mat)
    return c
end
-- \229\164\177\233\135\141\239\188\154\229\190\128\228\184\138\233\163\132\239\188\140\230\133\162\230\133\162\230\137\147\232\189\137
function PH.float(x, y, z, r, sec, high)
    return PH.field(x, y, z, r, sec, function(c, dx, dy, d, dt)
        local h = c.up - c.gu
        c.vz = c.vz + (G + ((high or 120) - h) * 2.2 - c.vz * 1.8) * dt
        local f = max(0, 1 - dt * 0.8)
        c.vx, c.vy = c.vx * f, c.vy * f
        if c.w < 0.5 then c.w = 0.8 end
    end)
end
-- \233\135\141\229\138\155\231\140\155\229\162\158\239\188\154\229\133\168\233\131\168\231\139\160\231\139\160\231\160\184\228\184\139\228\190\134
function PH.slam(x, y, z, r, sec, k) return PH.field(x, y, z, r, sec, function(c, dx, dy, d, dt) if c.up > c.gu + 6 then c.vz = c.vz - G * (k or 8) * dt end end) end
-- \230\149\180\229\128\139\229\128\146\228\184\139\228\190\134\239\188\154\231\137\134\230\178\191\232\145\151\231\137\134\232\133\179\227\128\129\233\155\187\231\183\154\230\161\191\229\146\140\230\168\185\230\178\191\232\145\151\230\160\185\233\131\168\232\189\137\228\184\139\228\190\134\239\188\140\232\182\138\229\128\146\232\182\138\229\191\171\239\188\140\230\139\141\229\156\168\229\156\176\228\184\138\230\137\141\231\162\142\227\128\130(dx, dy) \229\190\128\229\147\170\233\130\138\229\128\146
function PH.topple(o, side, sq, dx, dy, mat, q)
    q = q or {}
    local sp = o:getSprite()
    local tx = sp and sp:getName() and getTexture(sp:getName())
    if not tx then return false end
    local X, Y, zz = sq:getX(), sq:getY(), sq:getZ()
    if side == "N" then dx, dy = 0, dy >= 0 and 1 or -1 elseif side == "W" then dx, dy = dx >= 0 and 1 or -1, 0
    else local L = max(0.01, sqrt(dx * dx + dy * dy)); dx, dy = dx / L, dy / L end
    -- \229\155\155\229\128\139\232\167\146\229\156\168\227\128\140\230\178\191\232\145\151\229\186\149\233\130\138 a\227\128\129\233\155\162\229\186\149\233\130\138 h \230\160\188\233\171\152\227\128\141\232\163\161\231\154\132\229\157\144\230\168\153\227\128\130\230\168\185\232\145\137\227\128\129\232\151\164\232\148\147\230\152\175\232\178\188\229\156\168\228\184\138\233\157\162\231\154\132\229\143\166\229\164\150\229\185\190\229\188\181\239\188\140\228\184\128\232\181\183\231\174\151
    local lay, top = {}, 0.3
    local function layer(t)
        local w, h, a, b = t:getWidth(), t:getHeight(), t:getOffsetX(), t:getOffsetY()
        local cx, cy = t:getWidthOrig() / 2, t:getHeightOrig() - 64
        local e = { t = t, a = {}, h = {}, u1 = t:getXStart(), v1 = t:getYStart(), u2 = t:getXEnd(), v2 = t:getYEnd() }
        for k = 0, 3 do
            local px, py = a + ((k == 1 or k == 2) and w or 0) - cx, b + (k >= 2 and h or 0) - cy
            if side == "N" then e.a[k], e.h[k] = px / 64, (px * 0.5 - py) / V1 elseif side == "W" then e.a[k], e.h[k] = -px / 64, (-px * 0.5 - py) / V1 else e.a[k], e.h[k] = px, (32 - py) / V1 end
            top = max(top, e.h[k])
        end
        lay[#lay + 1] = e
    end
    layer(tx)
    local more = q.leaves and o:getAttachedAnimSprite()
    if more then for i = 0, more:size() - 1 do local s2 = more:get(i):getParentSprite(); local t2 = s2 and s2:getName() and getTexture(s2:getName()); if t2 and #lay < 4 then layer(t2) end end end
    local li = max(0.35, min(1, sq:getLightLevel(0)))
    local th, w = q.lean or 0.05, q.push or 0.35                -- \229\128\146\228\186\134\229\164\154\229\176\145\229\188\167\229\186\166\227\128\129\230\175\143\231\167\146\232\189\137\229\164\154\229\176\145\229\188\167\229\186\166
    local g = 1.5 * G / V1 / top * (q.slow or 1)               -- \230\161\191\229\173\144\229\128\146\228\184\139\231\154\132\232\167\146\229\138\160\233\128\159\229\186\166\239\188\1543g / 2L
    local m = MAT[mat] or MAT.wood
    local bx, by = side and X or X + 0.5, side and Y or Y + 0.5
    local function corner(e, k)
        local s, c = sin(th), cos(th)
        local h, a = e.h[k], e.a[k]
        if side == "N" then return at(X + a, Y + dy * s * h, zz, h * c * V1) end
        if side == "W" then return at(X + dx * s * h, Y + a, zz, h * c * V1) end
        local ax, ay = (dx - dy) * 64 * s, (dx + dy) * 32 * s - V1 * c              -- \230\161\191\229\173\144\230\175\143\230\160\188\229\156\168\231\149\171\233\157\162\228\184\138\231\154\132\230\150\185\229\144\145
        local L = max(1, sqrt(ax * ax + ay * ay))
        local ex, ey = at(bx, by, zz, 0)
        return ex + ax * h - ay / L * a, ey + ay * h + ax / L * a
    end
    if q.snd ~= false then FX.sound(q.snd or (m.spark and "swords" or "crumble"), bx, by, zz) end
    FX.add({ life = 9, step = function(s, dt)
        if Z.worldStopped() then dt = dt * 0.03; s.t = min(s.t, 6) end
        w = w + g * sin(th) * dt
        th = th + w * dt
        if th < 1.5 then return end
        th = 1.5708
        s.dead = true
        -- \230\139\141\229\156\168\229\156\176\228\184\138\239\188\154\229\163\147\229\136\176\232\170\176\232\170\176\229\128\146\233\156\137
        local n = max(2, floor(top / 0.7))
        local once = {}
        for i = 1, n do
            local h = top * i / n
            local px, py = bx + dx * h + (side == "N" and 0.5 or 0), by + dy * h + (side == "W" and 0.5 or 0)
            for _, e in ipairs(Z.near(px, py, zz, side and 0.75 or 0.6, 4)) do
                if not once[e.z] then once[e.z] = true; Z.hurt(e.z, (1.2 + top * 0.35) * m.heavy, { src = { x = bx, y = by }, down = true, env = true, c = { 0.9, 0.82, 0.7 } }); PH.blood(e.x, e.y, zz, 4) end
            end
            local v = PH.carAt(px, py, zz)
            if v and not once[v] then once[v] = true; if PH.carHurt then PH.carHurt(v, 8 * m.heavy, 4, px, py) end end
            if m.dust or i % 2 == 0 then FX.mist(px + rnd(-0.3, 0.3), py + rnd(-0.3, 0.3), zz, m.dust or { 0.62, 0.56, 0.46 }, rnd(110, 190), rnd(0.8, 1.4), 0.4, 8) end
        end
        FX.sound(m.spark and "swords" or "crumble", bx, by, zz); FX.sound("impact", bx + dx * top * 0.6, by + dy * top * 0.6, zz)
        FX.shake(2 + min(5, top), 0.25)
        -- \232\186\186\229\156\168\229\156\176\228\184\138\231\162\142\233\150\139
        for li2 = 1, #lay do
        local t2 = lay[li2].t
        local _, l = cut(o, side, sq, li2 > 1 and 60 or q.size, li2 > 1 and t2 or nil)
        if l then
            local ux, uy = 1, 0
            if side == "W" then ux, uy = 0, 1 elseif side ~= "N" then ux, uy = -dy, dx end
            for i, e in ipairs(l) do
                local h
                if side == "N" then h = max(0, (e.px * 0.5 - e.py) / V1); e.x, e.y = X + max(0, min(1, e.px / 64)), Y + dy * h
                elseif side == "W" then h = max(0, (-e.px * 0.5 - e.py) / V1); e.x, e.y = X + dx * h, Y + max(0, min(1, -e.px / 64))
                else h = max(0, (32 - e.py) / V1); e.x, e.y = bx + dx * h + ux * e.px / 90, by + dy * h + uy * e.px / 90 end
                e.o = { ux, uy, 0, dx, dy, 0 }
                e.up = rnd(3, 9)
                local v = 0.4 + h * 0.5
                e.vx, e.vy, e.vz, e.w = dx * rnd(0.2, 1) * v + rnd(-0.8, 0.8), dy * rnd(0.2, 1) * v + rnd(-0.8, 0.8), rnd(20, 70 + h * 45), rnd(1, 5)
                e.dmg = i % 4 == 0
            end
            flyChunks(t2, l, zz, { li, li, li }, rnd(17, 26), side, li2 > 1 and "leaf" or mat)
        end
        end
        if q.done then q.done(bx + dx * top * 0.5, by + dy * top * 0.5) end
    end, g0 = function()
        for i = 1, 3 do local h = top * i / 3 * sin(th); FX.flat(T.dark, bx + dx * h + (side == "N" and 0.5 or 0), by + dy * h + (side == "W" and 0.5 or 0), zz, 0.9, 0, 0, 0, 0, 0.26, 0) end
    end, w0 = function()
        local k = li * (0.80 + 0.20 * sin(th))
        for i = 1, #lay do
            local e = lay[i]
            local x1, y1 = corner(e, 0)
            local x2, y2 = corner(e, 1)
            local x3, y3 = corner(e, 2)
            local x4, y4 = corner(e, 3)
            if i == 1 and m.thick > 0.03 then                         -- \232\131\140\233\157\162\229\162\138\228\184\128\229\177\164\230\154\151\231\154\132\239\188\140\231\156\139\232\145\151\230\156\137\229\142\154\229\186\166
                local d, tk = k * 0.42, (side and 14 or 5) * sin(th)
                getRenderer():renderPoly(e.t, x1, y1 + tk, x2, y2 + tk, x3, y3 + tk, x4, y4 + tk, d, d, d, 1, e.u1, e.v1, e.u2, e.v1, e.u2, e.v2, e.u1, e.v2)
            end
            getRenderer():renderPoly(e.t, x1, y1, x2, y2, x3, y3, x4, y4, k, k, k, 1, e.u1, e.v1, e.u2, e.v1, e.u2, e.v2, e.u1, e.v2)
        end
    end })
    return true
end
-- \229\128\146\230\148\190\239\188\154\231\162\142\231\137\135\229\190\158\229\156\176\228\184\138\233\163\155\229\155\158\228\190\134\230\139\188\230\136\144\229\142\159\230\168\163\239\188\140sec \231\167\146\229\190\140\230\143\155\228\184\138\231\156\159\231\154\132
local function assemble(o, side, sq, wait, sec)
    local tx, list, li = cut(o, side, sq, chunks > 300 and 48 or nil)
    if not tx then return end
    local n, z = #list, sq:getZ()
    chunks = chunks + n
    if side == "F" then for _, q in ipairs(list) do for k = 0, 3 do local a, b = q.c[k * 4 + 1], q.c[k * 4 + 2]; q.c[k * 4 + 1], q.c[k * 4 + 2] = (a - b) * 64, (a + b) * 32 end end end
    for _, q in ipairs(list) do
        local a, r = rnd(0, 6.283), rnd(0.7, 2.6)
        q.sx, q.sy, q.r0, q.k0 = q.x + cos(a) * r, q.y + sin(a) * r, rnd(-5, 5), rnd(0, 0.4)
    end
    FX.add({ life = wait + sec, w0 = function(s)
        local t = s.t - wait
        if t < -0.25 then return end
        local R, al = getRenderer(), min(1, (t + 0.25) / 0.25)
        for i = 1, n do
            local q = list[i]
            local k = max(0, min(1, (t / sec - q.k0) / (0.98 - q.k0)))
            k = k * k * (3 - 2 * k)
            local sx, sy = at(q.sx + (q.x - q.sx) * k, q.sy + (q.y - q.sy) * k, z, q.up * k + sin(k * 3.1416) * 46)
            local co, si, e = cos(q.r0 * (1 - k)), sin(q.r0 * (1 - k)), 0.62 + 0.38 * k
            local c, b = q.c, li * q.l * (1 + 0.5 * sin(k * 3.1416))
            R:renderPoly(tx, sx + c[1] * co - c[2] * si, sy + (c[1] * si + c[2] * co) * e, sx + c[5] * co - c[6] * si, sy + (c[5] * si + c[6] * co) * e,
                sx + c[9] * co - c[10] * si, sy + (c[9] * si + c[10] * co) * e, sx + c[13] * co - c[14] * si, sy + (c[13] * si + c[14] * co) * e,
                min(1, b), min(1, b), min(1, b), al, c[3], c[4], c[7], c[8], c[11], c[12], c[15], c[16])
        end
    end, done = function() chunks = chunks - n end })
end
PH.assemble = assemble

-- \231\156\159\231\154\132\231\137\169\229\147\129\233\163\155\229\135\186\229\142\187\239\188\154\231\191\187\230\187\190\227\128\129\229\189\136\232\183\179\227\128\129\229\190\158\230\168\147\228\184\138\228\184\128\231\155\180\230\142\137\229\136\176\229\156\176\233\157\162\239\188\140\230\156\128\229\190\140\232\144\189\229\156\168\233\130\163\228\184\128\230\160\188\231\154\132\229\156\176\228\184\138\239\188\140\230\157\177\232\165\191\228\184\128\228\187\182\228\184\141\230\156\131\229\176\145
local flying = 0
local function lay(it, sq, fx, fy)
    sq = sq or ES.me():getCurrentSquare()
    if not sq then ES.me():getInventory():AddItem(it); return end
    sq:AddWorldInventoryItem(it, fx or rnd(0.2, 0.8), fy or rnd(0.2, 0.8), 0)
end
-- \233\128\153\228\184\128\229\177\164\230\178\146\230\156\137\230\168\147\230\157\191\229\176\177\229\190\128\228\184\139\230\137\190
local function landing(x, y, z)
    local cell = getCell()
    for k = floor(z), min(0, floor(z)), -1 do local q = cell:getGridSquare(floor(x), floor(y), k); if q and q:hasFloor() then return q end end
end
PH.landing = landing
function PH.toss(it, x, y, z, up, vx, vy, vz)
    if ES.mp then return end
    local tx = it:getTex()
    if not tx or flying > 40 or ES.conf().noPhysics then lay(it, landing(x, y, z)); return end
    local z0 = min(z, 0)
    local c = { x = x, y = y, up = up + (z - z0) * STOREY, vx = vx, vy = vy, vz = vz, rot = 0, vr = rnd(-9, 9), sq = landing(x, y, z) }
    c.gu = c.sq and (c.sq:getZ() - z0) * STOREY or 0
    flying = flying + 1
    local w, h = min(44, tx:getWidthOrig()), min(44, tx:getHeightOrig())
    FX.add({ life = 8, step = function(s, dt)
        dt = min(dt, 0.034)
        if Z.worldStopped() then s.hang = s.hang or s.t + 0.2; if s.t > s.hang then s.t = s.t - dt * 0.97; dt = dt * 0.03 end end
        c.vz = c.vz - G * dt
        local cell = getCell()
        local nx, ny = c.x + c.vx * dt, c.y + c.vy * dt
        if (floor(nx) ~= floor(c.x) or floor(ny) ~= floor(c.y)) and blockedAt(cell, c.x, c.y, z0 + floor(c.up / STOREY), nx, ny) then c.vx, c.vy = -c.vx * 0.3, -c.vy * 0.3
        else
            if floor(nx) ~= floor(c.x) or floor(ny) ~= floor(c.y) then
                c.gu = groundUp(cell, nx, ny, z0, c.up)
                local q = cell:getGridSquare(floor(nx), floor(ny), z0 + floor(c.gu / STOREY))
                if q and q:hasFloor() and q:isFree(false) then c.sq = q end
            end
            c.x, c.y = nx, ny
        end
        c.up, c.rot = c.up + c.vz * dt, c.rot + c.vr * dt
        if c.up <= c.gu then
            c.up = c.gu
            if c.vz < -110 then c.vz, c.vx, c.vy, c.vr = -c.vz * 0.35, c.vx * 0.6, c.vy * 0.6, c.vr * 0.5; if c.vz > 70 then FX.sound("impact", c.x, c.y, z0 + floor(c.gu / STOREY)) end else s.dead = true end
        end
    end, w0 = function()
        local sx, sy = at(c.x, c.y, z0, c.up + 6)
        local co, si, hw, hh = cos(c.rot), sin(c.rot), w / 2, h / 2
        getRenderer():renderPoly(tx, sx - hw * co + hh * si, sy - hw * si - hh * co, sx + hw * co + hh * si, sy + hw * si - hh * co, sx + hw * co - hh * si, sy + hw * si + hh * co, sx - hw * co - hh * si, sy - hw * si + hh * co,
            1, 1, 1, 1, tx:getXStart(), tx:getYStart(), tx:getXEnd(), tx:getYStart(), tx:getXEnd(), tx:getYEnd(), tx:getXStart(), tx:getYEnd())
    end, done = function()
        flying = flying - 1
        local q = c.sq
        if not q then lay(it); return end
        local fx, fy = c.x - q:getX(), c.y - q:getY()
        if fx < 0 or fx > 1 or fy < 0 or fy > 1 then fx, fy = 0.5, 0.5 end
        lay(it, q, fx, fy)
    end })
end
-- \229\190\158\229\156\176\229\156\150\228\184\138\230\146\191\232\181\183\228\190\134\239\188\136\230\142\165\232\145\151\232\174\147\229\174\131\233\163\155\239\188\137
local function lift(o)
    local it, sq = o:getItem(), o:getSquare()
    sq:transmitRemoveItemFromSquare(o)
    o:removeFromWorld(); o:removeFromSquare()
    it:setWorldItem(nil)
    return it, sq
end
PH.lift = lift
-- \229\156\176\228\184\138\231\154\132\230\157\177\232\165\191\228\185\159\232\162\171\230\142\128\233\163\155
function PH.items(x, y, z, r, power)
    if ES.conf().noPhysics or flying > 24 or ES.mp then return end
    z = floor(z)
    local list = {}
    for ix = floor(x - r), floor(x + r) do for iy = floor(y - r), floor(y + r) do
        local sq = getCell():getGridSquare(ix, iy, z)
        if sq and (ix + 0.5 - x) ^ 2 + (iy + 0.5 - y) ^ 2 <= r * r then
            local l = sq:getWorldObjects()
            for i = l:size() - 1, 0, -1 do local o = l:get(i); if #list < 14 and o:getItem() and o:getItem():getTex() then list[#list + 1] = o end end
        end
    end end
    for _, o in ipairs(list) do
        local it, sq = lift(o)
        local ox, oy = sq:getX() + 0.5, sq:getY() + 0.5
        local dx, dy = ox - x + rnd(-0.3, 0.3), oy - y + rnd(-0.3, 0.3)
        local d = max(0.4, sqrt(dx * dx + dy * dy))
        local v = power * rnd(0.7, 1.4) / (0.8 + d * 0.3)
        PH.toss(it, ox, oy, z, 4, dx / d * v, dy / d * v, rnd(170, 330))
    end
end
-- \228\184\128\230\172\161\231\136\134\231\130\184\229\176\141\229\145\168\229\156\141\231\154\132\229\133\168\233\131\168\231\137\169\231\144\134\230\149\136\230\158\156\239\188\154\231\137\134\227\128\129\232\187\138\227\128\129\229\156\176\228\184\138\231\154\132\230\157\177\232\165\191\227\128\130\230\174\173\229\177\141\231\148\177\229\130\183\229\174\179\233\130\163\233\130\138\232\153\149\231\144\134
function PH.blast(x, y, z, r, lv, power)
    PH.items(x, y, z, r, 2 + (power or 3) * 0.9)
    local n = PH.breakAt(x, y, z, r, lv, 5 + (power or 3) * 1.4)
    PH.cars(x, y, z, r, power or 3, nil, lv)
    return n
end
function PH.count() return chunks end
