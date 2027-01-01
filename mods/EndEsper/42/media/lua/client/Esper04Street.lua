-- =====================================================================
--  \232\182\133\232\131\189\229\138\155 \194\183 \229\135\161\228\186\186\231\154\132\230\139\155\229\188\143\239\188\136D\227\128\129C\227\128\129B \231\180\154\231\148\168\239\188\137\239\188\154\230\178\146\230\156\137\230\179\149\233\153\163\227\128\129\230\178\146\230\156\137\229\133\137\230\159\177\239\188\140\233\157\160\229\138\155\230\176\163\227\128\129\230\137\139\232\151\157\229\146\140\231\156\159\231\154\132\230\157\177\232\165\191
--  \230\139\179\232\133\179\230\138\138\230\174\173\229\177\141\230\137\147\230\136\144\231\130\174\229\189\136\227\128\129\230\146\158\233\150\128\227\128\129\232\183\186\229\156\176\227\128\129\230\142\132\229\164\167\233\140\152\227\128\129\230\137\148\231\156\159\231\154\132\229\136\128\229\146\140\230\150\167\233\160\173\227\128\129\230\138\138\232\186\171\233\130\138\231\154\132\229\174\182\229\133\183\230\139\142\232\181\183\228\190\134\231\160\184\233\129\142\229\142\187\227\128\129\228\185\190\230\183\168\229\136\169\232\144\189\229\156\176\229\136\135\233\150\139\230\157\177\232\165\191
--  \233\171\152\231\180\154\231\154\132\232\131\189\229\138\155\230\137\141\230\156\137\229\164\169\229\156\176\232\174\138\232\137\178\231\154\132\229\160\180\233\157\162\239\188\140\228\184\128\231\156\188\229\176\177\229\136\134\229\190\151\229\135\186\228\190\134
--  Project Zomboid B42
-- =====================================================================
local ES = Esper
if not ES or not ES.kinds then return end
local FX, Z, K = ES.fx, ES.z, ES.kinds
local T, S = FX.T, FX.S
local floor, sin, cos, sqrt, abs, max, min, atan2, pi = math.floor, math.sin, math.cos, math.sqrt, math.abs, math.max, math.min, math.atan2, math.pi
local TAU = pi * 2
local rnd, rint = FX.rnd, FX.rint
local at, spr, flat, col = FX.at, FX.spr, FX.flat, FX.col
local N, D = ES.txtN, ES.txtD
local area = ES.area
local MOVE = ES.MOVE
local DUST, WHITE, HIT = { 0.72, 0.66, 0.56 }, { 1, 0.98, 0.94 }, { 1, 0.90, 0.60 }
local function stText(s) return s.st and _L("\239\188\140\233\153\132\229\184\182", 2791) .. (Z.StName[s.st] or s.st) .. (s.stSec and " " .. s.stSec .. _L(" \231\167\146", 2757) or "") or "" end
local function sang(dx, dy) return atan2((dx + dy) * 32, (dx - dy) * 64) end
local function sqAt(x, y, z) return getCell():getGridSquare(floor(x), floor(y), floor(z)) end
local function shut(x0, y0, x1, y1, z)                 -- \233\128\153\228\184\128\230\173\165\232\181\176\228\184\141\232\181\176\229\190\151\233\129\142\229\142\187
    local a, b = sqAt(x0, y0, z), sqAt(x1, y1, z)
    if not b then return true end
    if a == b then return false end
    return a and a:isBlockedTo(b) or not b:isFree(false)
end
local function smash(c, x, y, r, k, p) return ES.phys and ES.phys.breakAt(x, y, c.z, r, max(4, min(6, (c.s.t or c.lv or 4) + 1)), p or 7, k or 1) or 0 end
-- \228\184\128\229\156\136\229\161\181\229\156\159\232\178\188\232\145\151\229\156\176\233\157\162\230\149\163\233\150\139
local function dustRing(x, y, z, r, n, size)
    for i = 1, n do
        local a = i * TAU / n + rnd(-0.2, 0.2)
        FX.p(col({ tex = T.mist, f = rint(4) - 1, x = x + cos(a) * r * 0.25, y = y + sin(a) * r * 0.25, z = z, up = 8, vx = cos(a) * r * 1.6, vy = sin(a) * r * 1.6, drag = 2.6, vz = 14, life = rnd(0.7, 1.1), s0 = (size or 110) * 0.6, s1 = (size or 110) * 1.5, h = 0.6, rot = rnd(-0.3, 0.3), a = 0.5, fin = 0.2, add = false }, DUST))
    end
end
-- \230\137\147\228\184\173\231\154\132\233\130\163\228\184\128\228\184\139\239\188\154\231\159\173\228\191\131\231\154\132\231\153\189\230\152\159\229\138\160\229\185\190\230\162\157\230\148\190\229\176\132\231\183\154\239\188\140\228\184\141\231\153\188\229\133\137
local function pow(x, y, z, up, size)
    local rot = rnd(0, TAU)
    FX.add({ life = 0.13, w1 = function(o, k) local sx, sy = at(x, y, z, up); spr(T.burst, sx, sy, size * (0.6 + k * 0.6), size * (0.6 + k * 0.6), rot, 1, 0.97, 0.9, 1 - k, 0) end })
end
-- \233\128\159\229\186\166\231\183\154\239\188\154\228\186\186\229\190\128\229\137\141\232\161\157\227\128\129\230\139\179\233\160\173\230\137\147\229\135\186\229\142\187\230\153\130\229\190\140\233\157\162\230\139\150\231\154\132\229\185\190\230\162\157\231\180\176\231\183\154
local function speed(x, y, z, dir, len, n, up)
    for _ = 1, n or 5 do
        local o, u, L = rnd(-0.35, 0.35), (up or 66) + rnd(-40, 40), len * rnd(0.5, 1)
        local x0, y0 = x - sin(dir) * o, y + cos(dir) * o
        FX.add({ life = 0.16, w1 = function(q, k) local ax, ay = at(x0, y0, z, u); local bx, by = at(x0 - cos(dir) * L * (1 - k * 0.5), y0 - sin(dir) * L * (1 - k * 0.5), z, u); FX.band(T.glow, ax, ay, bx, by, 3, 1, 0.98, 0.94, (1 - k) * 0.45) end })
    end
end

-- \230\137\147\233\163\155\228\187\165\229\190\140\229\134\141\230\154\136\239\188\154\229\133\136\232\174\147\232\186\171\233\171\148\230\140\137\231\137\169\231\144\134\233\163\155\229\135\186\229\142\187\227\128\129\230\145\148\228\184\139\228\190\134\239\188\140\232\186\186\229\156\168\229\156\176\228\184\138\230\137\141\232\181\183\228\184\141\228\190\134\239\188\136\228\184\128\230\137\147\229\176\177\229\174\154\228\189\143\231\154\132\232\169\177\230\156\131\229\131\181\229\156\168\229\142\159\229\156\176\239\188\137
local function daze(c, z)
    local s = c.s
    if s.st then ES.after(0.85, function() if not z:isDead() then Z.give(z, s.st, s.stSec or 3, c.w) end end) end
end
-- =====================================================================
-- \228\186\186\232\130\137\231\130\174\229\189\136\239\188\154\233\128\153\229\143\170\230\174\173\229\177\141\231\173\134\231\155\180\233\163\155\229\135\186\229\142\187\239\188\140\230\146\158\229\136\176\229\144\140\228\188\180\228\184\128\232\181\183\229\128\146\239\188\140\230\146\158\229\136\176\233\150\128\231\170\151\229\174\182\229\133\183\233\128\163\230\157\177\232\165\191\228\184\128\232\181\183\231\162\142
-- =====================================================================
local function bodyShot(c, z, dir, dist, spd, dmg)
    local dx, dy, lv = cos(dir), sin(dir), c.z
    if z.man or Z.isHeld(z) then Z.hurt(z, dmg * c.w, { src = { x = z:getX() - dx, y = z:getY() - dy }, push = dist * 0.7, down = true, c = HIT }); return end
    local x, y, hit, np = z:getX(), z:getY(), { [z] = true }, 0
    Z.hold(z, dist / spd + 0.4, 0)
    z:setDirectionAngle((atan2(-dy, -dx) * 57.3) % 360)
    ES.during(dist / spd * 1.25, function(dt, t, k)
        if z:isDead() then return true end
        local st = spd * dt * (1.25 - 0.75 * k)
        local nx, ny = x + dx * st, y + dy * st
        if shut(x, y, nx + dx * 0.25, ny + dy * 0.25, lv) then
            smash(c, nx + dx * 0.4, ny + dy * 0.4, 1.0, 1.3, 9)
            FX.shake(3, 0.15); FX.sound("impact", x, y, lv)
            if shut(x, y, nx + dx * 0.25, ny + dy * 0.25, lv) then                  -- \231\160\184\228\184\141\231\169\191\239\188\154\231\179\138\229\156\168\231\137\134\228\184\138
                pow(x, y, lv, 70, 150); if ES.phys then ES.phys.blood(x, y, lv, 8) end
                Z.setAlt(z, lv); Z.free(z); Z.hurt(z, dmg * 0.8 * c.w, { src = { x = x - dx, y = y - dy }, down = true, env = true, c = HIT })
                return true
            end
        end
        x, y = nx, ny
        Z.put(z, x, y, lv + 0.22 * sin(min(1, k) * pi))
        for _, o in ipairs(Z.near(x, y, lv, 0.95, 4)) do if not hit[o.z] then hit[o.z] = true; Z.hurt(o.z, dmg * 0.65 * c.w, { src = { x = x - dx, y = y - dy }, push = 2.4, down = true, c = HIT }); FX.sound("impact", o.x, o.y, lv); FX.shake(1.8, 0.1) end end
        if t >= np then np = t + 0.05; FX.mist(x - dx * 0.4, y - dy * 0.4, lv, DUST, rnd(60, 100), 0.5, 0.35, 6) end
    end, function()
        if Z.isHeld(z) then Z.setAlt(z, lv); Z.free(z) end
        if not z:isDead() then Z.hurt(z, dmg * c.w, { src = { x = x - dx * 2, y = y - dy * 2 }, push = 1.6, down = true, env = true, c = HIT }) end
    end)
end
function Z.setAlt(z, lv) if not z.man then z:setZ(floor(lv)) end end
ES.bodyShot = bodyShot

-- =====================================================================
-- \233\135\141\230\139\179
-- =====================================================================
K.punch = {
    cast = function(c)
        local s, dx, dy = c.s, cos(c.dir), sin(c.dir)
        local hx, hy = c.x + dx * 0.75, c.y + dy * 0.75
        FX.sound("hammerhit"); FX.kick(dx, dy, 0.7); FX.shake(2.5, 0.14); pow(hx, hy, c.z, 78, s.big and 210 or 150); speed(c.x, c.y, c.z, c.dir, 1.6, 6, 78)
        dustRing(c.x, c.y, c.z, 0.8, 6, 70)
        local l = Z.cone(c.x, c.y, c.z, c.dir, 0.75, s.range or 2.2)
        table.sort(l, function(a, b) return a.d < b.d end)
        for i = 1, min(s.n or 1, #l) do bodyShot(c, l[i].z, c.dir + (i - 1) * (i % 2 == 0 and 0.28 or -0.28), (s.push or 5) * c.rg, 15, s.dmg) end
        if s.boom then ES.after(0.05, function() FX.boom(hx + dx * 0.8, hy + dy * 0.8, c.z, 1.1, S.fire, { decal = false }); area(c, hx + dx, hy + dy, 1.6, s.dmg * 0.6, { push = 2.5, down = true }) end) end
        local v = ES.phys and ES.phys.carAt(c.x + dx * 1.6, c.y + dy * 1.6, c.z)
        if v then ES.phys.hitCar(v, c.x + dx * 1.4, c.y + dy * 1.4, dx, dy, 0.9 + (s.t or 3) * 0.25, (s.t or 3) + 1) end
        if #l == 0 then smash(c, hx + dx * 0.4, hy + dy * 0.4, 1.15, 1.5, 9) end
    end,
    txt = function(s, w) return _L("\228\184\128\230\139\179\230\138\138\233\157\162\229\137\141", 3013) .. ((s.n or 1) > 1 and _L("\230\156\128\229\164\154 ", 3014) .. s.n .. _L(" \233\154\187", 515) or _L("\231\154\132", 3015)) .. _L("\230\174\173\229\177\141\230\137\147\230\136\144\231\130\174\229\189\136\239\188\140\233\163\155\229\135\186\229\142\187 ", 3016) .. N(s.push or 5) .. _L(" \230\160\188\239\188\140\229\130\183\229\174\179 ", 2895) .. D(s, w) .. _L("\239\188\140\230\146\158\229\136\176\231\154\132\229\144\140\228\188\180\228\184\128\232\181\183\229\128\146\239\188\140\230\146\158\229\136\176\233\150\128\231\170\151\227\128\129\229\174\182\229\133\183\227\128\129\230\156\168\231\137\134\233\128\163\230\157\177\232\165\191\228\184\128\232\181\183\231\162\142", 3017) .. (s.boom and _L("\239\188\155\230\139\179\233\160\173\233\130\132\230\156\131\229\184\182\232\181\183\228\184\128\230\172\161\229\176\143\231\136\134\231\130\184", 3018) or "") end,
}
MOVE.punch = "punch"

-- =====================================================================
-- \232\160\187\231\137\155\232\161\157\230\146\158\239\188\154\232\130\169\232\134\128\233\160\130\232\145\151\229\190\128\229\137\141\232\183\145\239\188\140\233\150\128\227\128\129\230\159\181\230\172\132\227\128\129\229\174\182\229\133\183\227\128\129\230\174\173\229\177\141\229\133\168\230\146\158\233\150\139
-- =====================================================================
K.charge = {
    cast = function(c)
        local s, p = c.s, c.p
        if p:getVehicle() then ES.say(p, _L("\229\156\168\232\187\138\232\163\161\231\148\168\228\184\141\228\186\134", 2863), false); return false end
        local dx, dy = cos(c.dir), sin(c.dir)
        local x, y, left, hit, np, stuck = c.x, c.y, min(s.range * c.rg, max(2, c.dist)), {}, 0, 0
        FX.sound("whoosh"); FX.sound("roar"); ES.safeFor(1)
        ES.during(1.4, function(dt, t)
            if p:isDead() then return true end
            local st = min(left, (s.spd or 11) * dt)
            local nx, ny = x + dx * st, y + dy * st
            if shut(x, y, nx + dx * 0.35, ny + dy * 0.35, c.z) then
                stuck = stuck + 1
                smash(c, nx + dx * 0.5, ny + dy * 0.5, 1.05, stuck == 1 and 1.6 or 0.8, 9)
                FX.shake(4, 0.2); FX.sound("impact", x, y, c.z); pow(nx, ny, c.z, 70, 130)
                if shut(x, y, nx + dx * 0.35, ny + dy * 0.35, c.z) and stuck > 2 then left = 0 end
            else x, y, left = nx, ny, left - st; ES.movePlayer(p, x, y) end
            for _, o in ipairs(Z.near(x + dx * 0.4, y + dy * 0.4, c.z, 1.0, 5)) do if not hit[o.z] then
                hit[o.z] = true
                local side = (o.x - x) * -dy + (o.y - y) * dx > 0 and 1 or -1
                Z.hurt(o.z, s.dmg * c.w, { src = { x = o.x - dx + dy * side * 0.8, y = o.y - dy - dx * side * 0.8 }, push = s.push or 2.6, down = true, c = HIT })
                FX.sound("impact", o.x, o.y, c.z); FX.shake(2, 0.1); pow(o.x, o.y, c.z, 66, 90)
            end end
            local v = ES.phys and ES.phys.carAt(x + dx, y + dy, c.z)
            if v then ES.phys.hitCar(v, x + dx, y + dy, dx, dy, 1.1, (s.t or 3) + 1); FX.sound("impact", x, y, c.z); FX.shake(5, 0.25); return true end
            if t >= np then np = t + 0.05; FX.mist(x - dx * 0.4, y - dy * 0.4, c.z, DUST, rnd(80, 130), 0.7, 0.45, 6); speed(x, y, c.z, c.dir, 1.4, 2) end
            return left <= 0.02
        end, function() dustRing(x, y, c.z, 1, 8, 90) end)
    end,
    txt = function(s, w) return _L("\230\178\137\228\184\139\232\130\169\232\134\128\229\190\128\229\137\141\231\140\155\232\161\157 ", 3019) .. N(s.range) .. _L(" \230\160\188\239\188\140\230\146\158\231\191\187\232\183\175\228\184\138\230\137\128\230\156\137\230\174\173\229\177\141\239\188\140\229\130\183\229\174\179 ", 3020) .. D(s, w) .. _L("\239\188\155\233\150\128\227\128\129\230\159\181\230\172\132\227\128\129\229\174\182\229\133\183\227\128\129\232\150\132\231\137\134\231\155\180\230\142\165\230\146\158\231\169\191\239\188\140\230\146\158\229\136\176\230\177\189\232\187\138\232\131\189\230\138\138\232\187\138\233\160\130\233\150\139", 3021) end,
}
MOVE.charge = "dash"
if ES.NOW then ES.NOW.charge, ES.NOW.leap = true, true end

-- =====================================================================
-- \232\183\186\229\156\176\239\188\154\229\156\176\233\157\162\232\163\130\233\150\139\239\188\140\229\156\176\228\184\138\231\154\132\230\157\177\232\165\191\229\146\140\229\176\143\229\174\182\229\133\183\228\184\128\232\181\183\232\185\166\232\181\183\228\190\134
-- =====================================================================
K.stomp = {
    cast = function(c)
        local s = c.s
        local x, y, z, r = c.x, c.y, c.z, s.r * c.rg
        if s.front then x, y = x + cos(c.dir) * r * 0.55, y + sin(c.dir) * r * 0.55 end
        FX.sound("slam"); FX.sound("rock", x, y, z); FX.shake(5 + r * 0.6, 0.35); FX.decal("crack", x, y, z, r * 0.62, 9, { 0.06, 0.05, 0.04, 0.85 }, rint(4) - 1)
        dustRing(x, y, z, r, 16, 130)
        FX.bits(x, y, z, S.earth, { n = 14, r = r * 0.5, sp = 1.4, vz = 230, g = 627, up = 4, size = 11, life = 0.8 })
        if ES.phys then ES.phys.items(x, y, z, r, 0.35); ES.phys.loosen(x, y, z, r, (s.t or 3) + 1, 5 + (s.t or 3) * 2, 190); ES.dent(c, x, y, r * 0.8, 0.45) end
        for _, o in ipairs(Z.near(x, y, z, r)) do ES.after(sqrt(o.d) / r * 0.15, function() Z.hurt(o.z, s.dmg * c.w, { src = { x = x, y = y }, push = 0.8, down = true, up = true, c = HIT }); daze(c, o.z) end) end
    end,
    txt = function(s, w) return _L("\228\184\128\232\133\179\232\183\186\232\163\130\229\156\176\233\157\162\239\188\140", 3022) .. N(s.r) .. _L(" \230\160\188\229\133\167\231\154\132\230\174\173\229\177\141\229\133\168\233\131\168\232\185\166\232\181\183\228\190\134\230\145\148\229\128\146\239\188\140\229\130\183\229\174\179 ", 3023) .. D(s, w) .. stText(s) .. _L("\239\188\155\230\161\140\230\164\133\233\155\156\231\137\169\228\185\159\230\156\131\232\162\171\233\156\135\229\190\151\232\183\179\232\181\183\228\190\134\230\145\148\231\162\142", 3024) end,
}
MOVE.stomp = "slam"

-- =====================================================================
-- \229\180\169\230\142\140\239\188\154\230\142\140\233\162\168\232\178\188\232\145\151\229\156\176\229\190\128\229\137\141\230\142\168\239\188\140\229\131\143\228\184\128\233\153\163\231\170\129\231\132\182\231\154\132\231\139\130\233\162\168
-- =====================================================================
K.blow = {
    cast = function(c)
        local s, dx, dy = c.s, cos(c.dir), sin(c.dir)
        local r, half = s.r * c.rg, (s.deg or 70) * pi / 360
        FX.sound("wind"); FX.sound("punches"); FX.kick(dx, dy, 0.8); FX.shake(3, 0.2); pow(c.x + dx * 0.7, c.y + dy * 0.7, c.z, 78, 130)
        for i = 1, 5 do ES.after(i * 0.035, function()
            local q = r * i / 5
            for k = -2, 2 do local a = c.dir + k * half * 0.45; FX.mist(c.x + cos(a) * q, c.y + sin(a) * q, c.z, DUST, 90 + i * 22, 0.7, 0.42, 10) end
            FX.wave(c.x + dx * q, c.y + dy * q, c.z, 0.7 + i * 0.22, 0.25, 0.45, false, 50)
            ES.dent(c, c.x + dx * q, c.y + dy * q, 0.6 + q * half, 0.75)
        end) end
        if ES.phys then ES.phys.items(c.x + dx * r * 0.5, c.y + dy * r * 0.5, c.z, r * 0.6, 2.2) end
        for _, o in ipairs(Z.cone(c.x, c.y, c.z, c.dir, half, r)) do ES.after(sqrt(o.d) / r * 0.16, function() Z.hurt(o.z, s.dmg * c.w, { src = { x = c.x, y = c.y }, push = s.push or 4, down = true, c = HIT }); daze(c, o.z) end) end
    end,
    txt = function(s, w) return _L("\230\142\140\233\162\168\229\190\128\229\137\141\230\142\168\229\135\186 ", 3025) .. N(s.r) .. _L(" \230\160\188\239\188\140\230\137\135\229\189\162\232\163\161\231\154\132\230\174\173\229\177\141\229\133\168\233\131\168\230\142\128\231\191\187\230\142\168\233\163\155\239\188\140\229\130\183\229\174\179 ", 3026) .. D(s, w) .. stText(s) .. _L("\239\188\155\232\188\149\228\184\128\233\187\158\231\154\132\229\174\182\229\133\183\227\128\129\229\158\131\229\156\190\227\128\129\231\142\187\231\146\131\228\185\159\230\156\131\228\184\128\232\181\183\229\136\174\232\181\176", 3027) end,
}
MOVE.blow = "push2"

-- =====================================================================
-- \229\191\181\229\138\155\230\144\172\233\129\139\239\188\154\230\138\138\232\186\171\233\130\138\231\156\159\231\154\132\229\174\182\229\133\183\227\128\129\233\155\156\231\137\169\230\139\142\229\136\176\229\141\138\231\169\186\239\188\140\228\184\128\228\187\182\228\187\182\231\160\184\233\129\142\229\142\187
-- =====================================================================
K.hurl = {
    cast = function(c)
        local s, p, PH = c.s, c.p, ES.phys
        local x, y, z = c.x, c.y, c.z
        local l = PH and PH.loosen(x, y, z, s.grab or 6, min(6, (s.t or 4) + 1), s.n, 170) or {}
        FX.sound("mind"); FX.wave(x, y, z, 2.2, 0.4, 0.35, true)
        local rocks = max(0, (s.least or 3) - #l)                                 -- \232\186\171\233\130\138\230\178\146\230\157\177\232\165\191\239\188\154\229\190\158\229\156\176\232\163\161\230\145\179\231\159\179\233\160\173
        if PH then PH.float(x, y, z, (s.grab or 6) + 2, 0.55 + #l * 0.02, 165) end
        local st = {}
        for i = 1, rocks do local a = rnd(0, TAU); st[i] = { x = x + cos(a) * rnd(1, 2.4), y = y + sin(a) * rnd(1, 2.4), up = 0, f = rint(4) - 1, s = rnd(34, 58), r = rnd(0, TAU) }; FX.bits(st[i].x, st[i].y, z, S.earth, { n = 5, sp = 1, vz = 120, size = 10, life = 0.6 }) end
        -- \230\157\177\232\165\191\229\146\140\230\137\139\228\185\139\233\150\147\229\185\190\230\162\157\230\183\161\230\183\161\231\154\132\231\183\154\239\188\154\231\156\139\229\190\151\229\135\186\230\152\175\228\189\160\230\139\142\232\145\151\231\154\132
        FX.add({ life = 0.6, w1 = function(o, k, t)
            local hx, hy = at(p:getX(), p:getY(), z, 120)
            for i = 1, #l do local q = l[i]; if not q.gone then local ax, ay = at(q.x, q.y, 0, q.up); FX.band(T.glow, hx, hy, ax, ay, 2.5, 0.80, 0.62, 1, 0.22 * sin(k * pi)) end end
        end, w0 = function(o, k, t) for i = 1, #st do local q = st[i]; q.up = 165 * min(1, t / 0.45) ^ 0.6; local sx, sy = at(q.x, q.y, z, q.up); spr(T.boulder, sx, sy, q.s, q.s, q.r + t * 3, 0.62, 0.57, 0.50, 1, q.f) end end })
        local function land(tx, ty, big) area(c, tx, ty, big and 1.5 or 1.2, s.dmg, { push = 2.2, down = true }); FX.mist(tx, ty, z, DUST, 150, 0.9, 0.5, 6); FX.shake(3, 0.15); FX.sound("impact", tx, ty, z); ES.dent(c, tx, ty, 1.2, 0.7) end
        ES.after(0.5, function()
            local tx0, ty0 = c.tx, c.ty
            if ES.aimNow then local ax, ay = ES.aimNow(c); tx0, ty0 = ax, ay end
            FX.kick(cos(c.dir), sin(c.dir), 0.7)
            local tg = Z.near(tx0, ty0, z, s.r or 3, 12)
            local function goal(i) local o = tg[(i - 1) % max(1, #tg) + 1]; if o then return o.x, o.y end local a, d = rnd(0, TAU), rnd(0, 0.8) * (s.r or 3) * 0.6; return tx0 + cos(a) * d, ty0 + sin(a) * d end
            for i = 1, #l do ES.after(i * 0.06, function()
                local q = l[i]
                if q.gone or q.rest then return end
                local gx, gy = goal(i)
                local d = sqrt((gx - q.x) ^ 2 + (gy - q.y) ^ 2)
                local tm = max(0.28, d / 17)
                q.vx, q.vy, q.vz, q.w = (gx - q.x) / tm, (gy - q.y) / tm, PH.G * tm / 2 - (q.up - q.gu) / tm, rnd(6, 11)
                local old = q.whole
                q.whole = function(a, z0) land(a.x, a.y, true); if old then old(a, z0) end end
                FX.sound("whoosh")
            end) end
            for i = 1, #st do ES.after(#l * 0.06 + i * 0.06, function()
                local q = st[i]
                local gx, gy = goal(#l + i)
                local x0, y0 = q.x, q.y
                local tm = max(0.25, sqrt((gx - x0) ^ 2 + (gy - y0) ^ 2) / 17)
                FX.sound("whoosh")
                FX.add({ life = tm, w0 = function(o, k, t) local sx, sy = at(x0 + (gx - x0) * k, y0 + (gy - y0) * k, z, 165 * (1 - k) + sin(k * pi) * 70); spr(T.boulder, sx, sy, q.s, q.s, q.r + t * 9, 0.62, 0.57, 0.50, 1, q.f) end,
                    done = function() land(gx, gy); FX.bits(gx, gy, z, S.earth, { n = 10, sp = 3, vz = 190, g = 627, size = 13, life = 0.8 }) end })
            end) end
        end)
    end,
    txt = function(s, w) return _L("\230\138\138\232\186\171\233\130\138 ", 3028) .. N(s.grab or 6) .. _L(" \230\160\188\229\133\167\230\178\146\229\155\186\229\174\154\231\154\132\230\157\177\232\165\191\239\188\136\230\161\140\230\164\133\227\128\129\230\171\131\229\173\144\227\128\129\229\158\131\229\156\190\230\161\182\227\128\129\233\155\187\229\153\168\239\188\140\230\156\128\229\164\154 ", 3029) .. s.n .. _L(" \228\187\182\239\188\137\230\139\142\229\136\176\229\141\138\231\169\186\239\188\140\228\184\128\228\187\182\228\187\182\230\156\157\233\188\160\230\168\153\231\160\184\233\129\142\229\142\187\239\188\140\230\175\143\228\187\182\229\130\183\229\174\179 ", 3030) .. D(s, w) .. _L("\239\188\155\232\186\171\233\130\138\230\178\146\230\157\177\232\165\191\229\176\177\229\190\158\229\156\176\232\163\161\230\145\179\231\159\179\233\160\173", 3031) end,
}
MOVE.hurl = "lift"

-- =====================================================================
-- \229\191\181\229\138\155\230\142\168\239\188\154\231\156\139\228\184\141\232\166\139\231\154\132\228\184\128\233\154\187\229\164\167\230\137\139\230\138\138\233\157\162\229\137\141\231\154\132\228\184\128\229\136\135\229\190\128\229\137\141\230\142\168
-- =====================================================================
K.shove = {
    cast = function(c)
        local s, dx, dy, PH = c.s, cos(c.dir), sin(c.dir), ES.phys
        local r, wide = s.range * c.rg, s.width * 0.5
        FX.sound("mind"); FX.kick(dx, dy, 0.6)
        local got, pos, np = {}, 0.4, 0
        ES.during(r / (s.spd or 10), function(dt, t, k)
            pos = pos + (s.spd or 10) * dt
            local px, py = c.x + dx * pos, c.y + dy * pos
            for _, o in ipairs(Z.line(px - dy * wide, py + dx * wide, px + dy * wide, py - dx * wide, c.z, 0.8)) do if not got[o.z] then got[o.z] = true; Z.hurt(o.z, s.dmg * c.w, { src = { x = o.x - dx, y = o.y - dy }, push = s.push or 4, down = true, c = { 0.86, 0.76, 1 } }) end end
            if t >= np then
                np = t + 0.09
                FX.wave(px, py, c.z, wide * 1.1, 0.3, 0.5, false, 56)
                for i = -1, 1 do local a, b = px - dy * wide * i * 0.8, py + dx * wide * i * 0.8; FX.mist(a, b, c.z, DUST, 100, 0.6, 0.35, 8) end
                if PH then
                    PH.items(px, py, c.z, wide, 2)
                    for _, q in ipairs(PH.loosen(px, py, c.z, wide, (s.t or 3) + 1, 3, 60)) do q.vx, q.vy, q.vz = dx * rnd(5, 8), dy * rnd(5, 8), rnd(70, 130) end
                    ES.dent(c, px, py, wide * 0.8, 0.5)
                    local v = PH.carAt(px, py, c.z); if v and not got[v] then got[v] = true; PH.hitCar(v, px, py, dx, dy, 1.0 + (s.t or 3) * 0.2, s.t or 3) end
                end
            end
        end)
    end,
    txt = function(s, w) return _L("\231\156\139\228\184\141\232\166\139\231\154\132\229\164\167\230\137\139\229\190\128\229\137\141\230\142\168 ", 3032) .. N(s.range) .. _L(" \230\160\188\227\128\129\229\175\172 ", 3033) .. N(s.width) .. _L(" \230\160\188\239\188\154\230\174\173\229\177\141\227\128\129\229\174\182\229\133\183\227\128\129\229\156\176\228\184\138\231\154\132\230\157\177\232\165\191\227\128\129\230\177\189\232\187\138\229\133\168\233\131\168\230\142\168\232\181\176\239\188\140\229\130\183\229\174\179 ", 3034) .. D(s, w) end,
}
MOVE.shove = "push2"

-- =====================================================================
-- \230\137\148\231\156\159\231\154\132\230\157\177\232\165\191\239\188\154\229\136\128\227\128\129\230\150\167\233\160\173\227\128\129\233\149\183\231\159\155\227\128\130\230\137\142\228\184\173\230\156\131\231\149\153\229\156\168\232\186\171\228\184\138\239\188\140\230\137\142\229\156\168\231\137\134\228\184\138\228\185\159\230\156\131\231\149\153\232\145\151\239\188\140\228\184\141\231\153\188\229\133\137
-- =====================================================================
local TEX = {}
local function itemTex(n) local t = TEX[n]; if t == nil then local it = instanceItem(n); t = it and it:getTex() or false; TEX[n] = t end return t or nil end
-- \231\149\171\228\184\128\229\188\181\231\137\169\229\147\129\229\156\150\239\188\154\229\176\150\233\160\173\230\156\157\229\183\166\228\184\138\239\188\136\229\136\128\227\128\129\231\159\155\233\131\189\230\152\175\233\128\153\230\168\163\231\149\171\231\154\132\239\188\137\239\188\140rot = \230\131\179\232\174\147\229\174\131\230\140\135\229\144\145\231\154\132\231\149\171\233\157\162\232\167\146\229\186\166
local function drawItem(t, sx, sy, size, rot, b, a)
    local R = getRenderer()
    local W, H = t:getWidthOrig(), t:getHeightOrig()
    local k = size / 32
    local x1, y1 = (t:getOffsetX() - W / 2) * k, (t:getOffsetY() - H / 2) * k
    local x2, y2 = x1 + t:getWidth() * k, y1 + t:getHeight() * k
    local c, s = cos(rot), sin(rot)
    R:renderPoly(t, sx + x1 * c - y1 * s, sy + x1 * s + y1 * c, sx + x2 * c - y1 * s, sy + x2 * s + y1 * c, sx + x2 * c - y2 * s, sy + x2 * s + y2 * c, sx + x1 * c - y2 * s, sy + x1 * s + y2 * c,
        b, b, b, a, t:getXStart(), t:getYStart(), t:getXEnd(), t:getYStart(), t:getXEnd(), t:getYEnd(), t:getXStart(), t:getYEnd())
end
ES.drawItem, ES.itemTex = drawItem, itemTex
local function throwOne(c, tx, dir, s)
    local dx, dy, z = cos(dir), sin(dir), c.z
    local x, y, up, gone, once, home = c.hx or c.x + dx * 0.4, c.hy or c.y + dy * 0.4, 78, 0, {}, false
    local size, range, spd = s.size or 44, (s.range or 14) * c.rg, s.spd or 20
    local rot0 = sang(dx, dy) + pi * 0.75
    local li = 1
    local spin = 0
    local function stickTo(who, wx, wy)
        local r, u, life = rot0 + rnd(-0.3, 0.3), rnd(50, 96), who and 3 or 5
        FX.add({ life = life, w0 = function(o, k)
            local px, py, pz = wx, wy, z
            if who then if not who:getCurrentSquare() then o.dead = true; return end px, py, pz = who:getX(), who:getY(), who:getZ(); if who:isDead() or who:isOnFloor() then u = min(u, 16) end end
            local sx, sy = at(px, py, pz, u)
            drawItem(tx, sx, sy, size * 0.86, r, li, k > 0.8 and (1 - k) * 5 or 1)
        end })
    end
    FX.add({ life = 4, step = function(o, dt)
        local st = spd * dt
        if home then                                         -- \233\163\155\229\155\158\230\137\139\232\163\161
            local px, py = c.p:getX(), c.p:getY()
            local ax, ay = px - x, py - y
            local d = sqrt(ax * ax + ay * ay)
            if d < 0.5 then o.dead = true; FX.sound("catch"); return end
            dx, dy = ax / d, ay / d
        end
        local nx, ny = x + dx * st, y + dy * st
        local sq = sqAt(x, y, z)
        if sq then li = max(0.4, min(1, sq:getLightLevel(0) + 0.15)) end
        spin = spin + (s.spin or 0) * dt
        for _, e in ipairs(Z.line(x, y, nx, ny, z, s.wide or 0.55)) do if not once[e.z] or home and once[e.z] == 1 then
            once[e.z] = home and 2 or 1
            Z.hurt(e.z, s.dmg * c.w, { src = { x = x - dx, y = y - dy }, push = s.push or 0.6, down = s.down, st = s.st, sec = s.stSec, pow = c.w, c = WHITE })
            FX.bits(e.x, e.y, z, S.blood, { n = 5, sp = 2.4, vz = 80, up = 72, size = 11, life = 0.5 }); FX.sound("slash", e.x, e.y, z)
            if not s.pierce then stickTo(e.z.man and e.z.n or e.z); o.dead = true; return end
        end end
        if not home and Z.wall(x, y, nx, ny, z) then
            if smash(c, nx, ny, 0.8, s.pierce and 0.9 or 0.5, 5) == 0 or Z.wall(x, y, nx, ny, z) then
                FX.bits(x, y, z, S.fire, { n = 4, sp = 1.6, vz = 80, up = up, size = 7, life = 0.3 }); FX.sound("swords", x, y, z)
                if s.back then home = true else stickTo(nil, x, y); o.dead = true end
                return
            end
        end
        x, y, gone = nx, ny, gone + st
        if not s.back then up = max(14, 78 - 60 * max(0, gone / range - 0.6) / 0.4) end
        if gone >= range then if s.back then home = true elseif not o.dead then stickTo(nil, x, y); o.dead = true end end
    end, g0 = function() flat(T.dark, x, y, z, 0.22, 0, 0, 0, 0, 0.35, 0) end, w0 = function()
        local sx, sy = at(x, y, z, up)
        if not s.spin then local q = rot0 - pi * 0.75; FX.band(T.glow, sx, sy, sx - cos(q) * 46, sy - sin(q) * 46, 2, 1, 1, 1, 0.16) end
        drawItem(tx, sx, sy, size, s.spin and spin or home and sang(dx, dy) + pi * 0.75 or rot0, li, 1)
    end })
end
K.throw = {
    cast = function(c)
        local s = c.s
        local tx = itemTex(s.item or "Base.HuntingKnife")
        if not tx then return false end
        local n, sp = s.n or 1, (s.spread or 0) * pi / 180
        FX.sound(s.snd or "whoosh"); if s.size and s.size > 80 then FX.kick(cos(c.dir), sin(c.dir), 0.6) end
        local function go(i)
            local d = c.dir
            if s.gap and ES.aimNow then local _, _, q = ES.aimNow(c); d = q or d end
            throwOne(c, tx, d + (n > 1 and sp > 0 and (s.gap and rnd(-0.5, 0.5) * sp or (i - (n + 1) / 2) * sp / max(1, n - 1)) or 0), s)
            if i > 1 and i % 2 == 1 then FX.sound("whoosh") end
        end
        if s.gap then ES.every(s.gap, n, go) else for i = 1, n do go(i) end end
    end,
    txt = function(s, w)
        local n = s.n or 1
        return (n > 1 and (s.gap and _L("\233\128\163\231\186\140\231\148\169\229\135\186 ", 3035) .. n .. _L(" \230\138\138", 3036) or _L("\228\184\128\230\172\161\231\148\169\229\135\186 ", 3037) .. n .. _L(" \230\138\138", 3036)) or _L("\231\148\169\229\135\186\228\184\128\230\138\138", 3038)) .. (s.itemName or _L("\233\163\155\229\136\128", 2797)) .. _L("\239\188\140\230\175\143\230\138\138\229\130\183\229\174\179 ", 3039) .. D(s, w) .. (s.pierce and _L("\239\188\140\232\131\189\231\169\191\233\129\142\228\184\128\230\149\180\230\142\146", 3040) or _L("\239\188\140\230\137\142\228\184\173\229\176\177\231\149\153\229\156\168\232\186\171\228\184\138", 3041)) .. (s.back and _L("\239\188\140\233\163\155\229\136\176\233\160\173\232\135\170\229\183\177\232\189\137\229\155\158\228\190\134\239\188\140\229\155\158\228\190\134\231\154\132\232\183\175\228\184\138\229\134\141\231\160\141\228\184\128\230\172\161", 3042) or "") .. stText(s) .. _L("\227\128\130\230\137\142\229\190\151\231\162\142\231\142\187\231\146\131\229\146\140\232\150\132\230\156\168\230\157\191", 3043)
    end,
}
MOVE.throw = "throw"

-- =====================================================================
-- \232\186\141\230\147\138\239\188\154\231\156\159\231\154\132\232\183\179\232\181\183\228\190\134\239\188\136\228\186\186\229\156\168\231\169\186\228\184\173\239\188\137\239\188\140\232\144\189\229\156\176\231\160\184\229\135\186\228\184\128\229\156\136
-- =====================================================================
K.leap = {
    cast = function(c)
        local s, p = c.s, c.p
        if p:getVehicle() then ES.say(p, _L("\229\156\168\232\187\138\232\163\161\231\148\168\228\184\141\228\186\134", 2863), false); return false end
        local d = min(s.range * c.rg, c.dist)
        local tx, ty = c.x, c.y
        for i = 1, 24 do                                       -- \230\156\128\233\129\160\232\131\189\232\144\189\232\133\179\231\154\132\229\156\176\230\150\185\239\188\154\231\191\187\229\190\151\233\129\142\230\159\181\230\172\132\229\146\140\230\161\140\229\173\144\239\188\140\231\191\187\228\184\141\233\129\142\230\149\180\233\157\162\231\137\134
            local qx, qy = c.x + cos(c.dir) * d * i / 24, c.y + sin(c.dir) * d * i / 24
            local sq = sqAt(qx, qy, c.z)
            if Z.wall(c.x, c.y, qx, qy, c.z) then break end
            if sq and sq:isFree(false) and sq:hasFloor() then tx, ty = qx, qy end
        end
        local sec, high = 0.34 + d * 0.045, 0.45 + d * 0.05
        FX.sound("whoosh"); dustRing(c.x, c.y, c.z, 0.9, 8, 80); ES.safeFor(sec + 0.4)
        FX.add({ life = sec, g0 = function(o, k) flat(T.dark, p:getX(), p:getY(), c.z, 0.55 * (1 - 0.4 * sin(k * pi)), 0, 0, 0, 0, 0.42, 0) end })
        ES.during(sec, function(dt, t, k)
            ES.movePlayer(p, c.x + (tx - c.x) * k, c.y + (ty - c.y) * k)
            FX.lift = high * 4 * k * (1 - k)
        end, function()
            FX.lift = 0
            local r = s.r * c.rg
            FX.sound("slam"); FX.shake(5, 0.28); FX.decal("crack", tx, ty, c.z, r * 0.6, 7, { 0.06, 0.05, 0.04, 0.8 }, rint(4) - 1); dustRing(tx, ty, c.z, r, 14, 120)
            FX.bits(tx, ty, c.z, S.earth, { n = 10, r = 0.5, sp = 2, vz = 180, g = 627, size = 11, life = 0.7 })
            if ES.phys then ES.phys.items(tx, ty, c.z, r, 0.8) end
            ES.dent(c, tx, ty, r * 0.8, 0.9)
            for _, o in ipairs(Z.near(tx, ty, c.z, r)) do Z.hurt(o.z, s.dmg * c.w, { src = { x = tx, y = ty }, push = 2, down = true, st = s.st, sec = s.stSec, pow = c.w, c = HIT }) end
        end)
    end,
    txt = function(s, w) return _L("\232\183\179\232\181\183\228\190\134\230\146\178\233\129\142\229\142\187\239\188\140\230\156\128\233\129\160 ", 3044) .. N(s.range) .. _L(" \230\160\188\239\188\140\231\191\187\229\190\151\233\129\142\230\159\181\230\172\132\229\146\140\230\161\140\229\173\144\239\188\155\232\144\189\229\156\176\231\160\184\229\128\146 ", 3045) .. N(s.r) .. _L(" \230\160\188\229\133\167\231\154\132\230\174\173\229\177\141\239\188\140\229\130\183\229\174\179 ", 3046) .. D(s, w) .. stText(s) end,
}
MOVE.leap = "slam"

-- =====================================================================
-- \231\139\153\230\147\138\239\188\154\228\184\128\230\162\157\231\180\176\231\180\176\231\154\132\229\189\136\233\129\147\239\188\140\231\158\172\233\150\147\229\136\176\229\186\149
-- =====================================================================
K.snipe = {
    cast = function(c)
        local s, dx, dy, z = c.s, cos(c.dir), sin(c.dir), c.z
        local x0, y0 = c.hx or c.x + dx * 0.6, c.hy or c.y + dy * 0.6
        local range, d, cars = s.range * c.rg, 0.6, {}
        local lv = s.t or 4
        while d < range do                                     -- \232\181\176\229\136\176\230\137\147\228\184\141\231\169\191\231\154\132\231\137\134\231\130\186\230\173\162
            local qx, qy = c.x + dx * d, c.y + dy * d
            if Z.wall(c.x + dx * (d - 0.5), c.y + dy * (d - 0.5), qx, qy, z) then
                if ES.phys then ES.phys.breakAt(qx, qy, z, 0.8, lv + 1, 6, 0.8) end
                FX.mist(qx, qy, z, DUST, 90, 0.6, 0.5, 60); FX.bits(qx, qy, z, S.earth, { n = 6, sp = 2.5, vz = 90, up = 70, size = 9, life = 0.5 })
                if Z.wall(c.x + dx * (d - 0.5), c.y + dy * (d - 0.5), qx, qy, z) then break end
            end
            local v = ES.phys and ES.phys.carAt(qx, qy, z); if v and not cars[v] then cars[v] = true; ES.phys.hitCar(v, qx, qy, dx, dy, 0.35, lv + 1); FX.bits(qx, qy, z, S.fire, { n = 6, sp = 2.5, vz = 100, up = 55, size = 8, life = 0.35 }) end
            d = d + 0.5
        end
        d = min(d, range)
        local x1, y1 = c.x + dx * d, c.y + dy * d
        FX.sound("railgun"); FX.sound("impact"); FX.kick(-dx, -dy, 0.9); FX.shake(4, 0.18); FX.light(x0, y0, z, { 1, 0.85, 0.5 }, 5, 0.06)
        pow(x0 + dx * 0.4, y0 + dy * 0.4, z, 80, 120)
        FX.add({ life = 0.30, w1 = function(o, k)
            local ax, ay = at(x0, y0, z, 80)
            local bx, by = at(x1, y1, z, 66)
            FX.band(T.glow, ax, ay, bx, by, 5 * (1 - k), 1, 0.86, 0.55, (1 - k) * 0.9); FX.band(T.glow, ax, ay, bx, by, 1.6, 1, 1, 1, 1 - k)
        end })
        for i = 1, 7 do FX.mist(x0 + dx * i * 0.5, y0 + dy * i * 0.5, z, { 0.8, 0.8, 0.8 }, 40 + i * 5, 0.8, 0.22, 74) end
        for _, o in ipairs(Z.line(c.x, c.y, x1, y1, z, 0.6)) do
            Z.hurt(o.z, s.dmg * c.w, { src = { x = o.x - dx, y = o.y - dy }, push = 1.6, down = true, st = s.st, sec = s.stSec, pow = c.w, c = WHITE })
            FX.bits(o.x + dx * 0.3, o.y + dy * 0.3, z, S.blood, { n = 9, sp = 3.6, vz = 70, up = 80, size = 12, life = 0.6 }); if ES.phys then ES.phys.blood(o.x + dx, o.y + dy, z, 4) end
        end
    end,
    txt = function(s, w) return _L("\228\184\128\231\153\188\231\169\191\231\148\178\229\189\136\231\158\172\233\150\147\230\137\147\229\136\176 ", 3047) .. N(s.range) .. _L(" \230\160\188\229\164\150\239\188\140\228\184\128\230\162\157\231\183\154\228\184\138\231\154\132\230\174\173\229\177\141\229\133\168\233\131\168\230\137\147\231\169\191\239\188\140\229\130\183\229\174\179 ", 3048) .. D(s, w) .. _L("\239\188\155\232\131\189\230\137\147\231\169\191\231\142\187\231\146\131\227\128\129\230\156\168\233\150\128\227\128\129\232\150\132\231\137\134\229\146\140\232\187\138\233\150\128", 3049) end,
}
MOVE.snipe = "gun"

-- =====================================================================
-- \231\174\173\233\155\168\239\188\154\229\190\158\228\189\160\230\137\139\232\163\161\229\176\132\228\184\138\229\164\169\239\188\140\229\138\131\232\145\151\229\188\167\231\183\154\232\144\189\228\184\139\228\190\134\239\188\140\230\143\146\229\156\168\229\156\176\228\184\138
-- =====================================================================
K.volley = {
    cast = function(c)
        local s, z = c.s, c.z
        local r = s.r * c.rg
        FX.sound("arrow"); FX.kick(cos(c.dir), sin(c.dir), 0.4)
        local function arrow(sx, sy, ang, a, b) local dx, dy = cos(ang), sin(ang); FX.band(T.glow, sx, sy, sx - dx * 40, sy - dy * 40, 2.2, b * 0.62, b * 0.46, b * 0.30, a); FX.band(T.glow, sx + dx * 7, sy + dy * 7, sx - dx * 2, sy - dy * 2, 3.4, b * 0.8, b * 0.82, b * 0.86, a); FX.band(T.glow, sx - dx * 34, sy - dy * 34, sx - dx * 42, sy - dy * 42, 5, b * 0.86, b * 0.84, b * 0.8, a) end
        ES.every(s.gap or 0.05, s.n, function(i)
            local tg = Z.near(c.tx, c.ty, z, r, 20)
            local o = tg[rint(max(1, #tg))]
            local a, d = rnd(0, TAU), r * sqrt(rnd(0, 1))
            local gx, gy = c.tx + cos(a) * d, c.ty + sin(a) * d
            if o and ZombRand(3) > 0 then gx, gy = o.x + rnd(-0.25, 0.25), o.y + rnd(-0.25, 0.25) end
            local x0, y0, L = c.p:getX(), c.p:getY(), nil
            local dist = sqrt((gx - x0) ^ 2 + (gy - y0) ^ 2)
            local tm, high = 0.55 + dist * 0.022, 190 + dist * 16
            if i % 3 == 1 then FX.sound("arrow") end
            local function pos(k) local q = 1 - k; return at(x0 + (gx - x0) * k, y0 + (gy - y0) * k, z, 90 * q + high * 4 * k * q) end
            FX.add({ life = tm, step = function() end, w0 = nil, w1 = function(q, k) local sx, sy = pos(k); local px, py = pos(max(0, k - 0.02)); arrow(sx, sy, atan2(sy - py, sx - px), 1, 1); L = atan2(sy - py, sx - px) end, done = function()
                local sx0 = L or pi / 2
                FX.add({ life = 5, w1 = function(q, k) local sx, sy = at(gx, gy, z, 6); arrow(sx, sy, sx0, k > 0.8 and (1 - k) * 5 or 0.9, 0.8) end })
                FX.mist(gx, gy, z, DUST, 40, 0.4, 0.4, 4)
                area(c, gx, gy, s.area or 0.8, s.dmg, { push = 0.5, soft = true })
                if i % 4 == 0 then ES.dent(c, gx, gy, 0.8, 0.35) end
            end })
        end)
    end,
    txt = function(s, w) return _L("\230\156\157\229\164\169\228\184\138\233\128\163\229\176\132 ", 3050) .. s.n .. _L(" \231\174\173\239\188\140\229\138\131\232\145\151\229\188\167\231\183\154\232\144\189\229\156\168\233\188\160\230\168\153\232\153\149 ", 3051) .. N(s.r) .. _L(" \230\160\188\229\133\167\239\188\140\230\175\143\231\174\173\229\130\183\229\174\179 ", 3052) .. D(s, w) .. stText(s) end,
}
MOVE.volley = "bow"

-- =====================================================================
-- \231\163\129\231\136\134\239\188\154\230\137\128\230\156\137\233\144\181\229\129\154\231\154\132\230\157\177\232\165\191\232\162\171\229\189\136\229\135\186\229\142\187\239\188\155pull = \229\133\136\229\144\184\230\136\144\228\184\128\229\156\152\229\134\141\231\130\184\233\150\139
-- =====================================================================
K.magnet = {
    cast = function(c)
        local s, PH, z = c.s, ES.phys, c.z
        local x, y, r = c.x, c.y, s.r * c.rg
        if s.pull then x, y = c.tx, c.ty end
        FX.sound("magnetcast"); FX.wave(x, y, z, r, 0.45, 0.5, true)
        -- \231\163\129\229\138\155\231\183\154\239\188\154\228\184\128\229\156\136\229\156\136\231\180\176\231\154\132\230\154\151\232\151\141\232\137\178\229\188\167\231\183\154\239\188\140\228\184\141\230\152\175\230\179\149\233\153\163
        FX.add({ life = s.pull and (s.sec or 1.4) or 0.5, w1 = function(o, k, t)
            local v = FX.fade(o, 0.08, 0.25)
            for i = 1, 7 do
                local a, q = i * TAU / 7 + t * (s.pull and -1.4 or 0.6), s.pull and 1 - (t * 1.4 + i * 0.13) % 1 or k
                local ax, ay = at(x + cos(a) * r * q, y + sin(a) * r * q, z, 40)
                local bx, by = at(x + cos(a + 0.8) * r * q, y + sin(a + 0.8) * r * q, z, 40)
                FX.band(T.glow, ax, ay, bx, by, 2.5, 0.45, 0.55, 0.85, v * 0.5)
            end
        end })
        local function out()
            FX.sound("swords", x, y, z); FX.shake(5, 0.3); FX.bits(x, y, z, S.thunder, { n = 10, r = r * 0.4, sp = 3, vz = 150, up = 50, size = 8, life = 0.4 })
            if PH then
                PH.items(x, y, z, r, 3); PH.cars(x, y, z, r, 2.4 + (s.t or 4) * 0.3, 0.6, s.t or 4)
                for _, q in ipairs(PH.loosen(x, y, z, r, (s.t or 4) + 1, 12, 90, "metal")) do local dx, dy = q.x - x, q.y - y; local L = max(0.4, sqrt(dx * dx + dy * dy)); q.vx, q.vy, q.vz = dx / L * rnd(6, 11), dy / L * rnd(6, 11), rnd(120, 220) end
            end
            for _, o in ipairs(Z.near(x, y, z, r)) do Z.hurt(o.z, s.dmg * c.w, { src = { x = x, y = y }, push = s.push or 4.5, down = true, st = s.st, sec = s.stSec, pow = c.w, c = { 0.75, 0.82, 1 } }) end
            ES.dent(c, x, y, r * 0.8, 0.5)
        end
        if s.pull then
            local sec, nh = (s.sec or 1.4) * c.tm, 0
            if PH then PH.pull(x, y, z, r * 1.2, sec, 20) end
            ES.during(sec, function(dt, t)
                if t >= nh then
                    nh = t + 0.25
                    if PH then PH.cars(x, y, z, r, -0.8, 0.1); PH.items(x, y, z, r, -1.4); for _, q in ipairs(PH.loosen(x, y, z, r, (s.t or 5) + 1, 4, 110, "metal")) do q.w = 6 end end
                    for _, o in ipairs(Z.near(x, y, z, r)) do if o.d > 1.4 and not o.z.man then Z.push(o.z, x - o.x, y - o.y, 0.9, 0.25) end; Z.hurt(o.z, s.dmg * 0.12 * c.w, { dot = true, quiet = true }) end
                end
            end, out)
        else out() end
    end,
    txt = function(s, w) return (s.pull and _L("\233\188\160\230\168\153\232\153\149 ", 2910) .. N(s.r) .. _L(" \230\160\188\229\133\167\230\137\128\230\156\137\233\144\181\229\129\154\231\154\132\230\157\177\232\165\191\233\128\163\229\144\140\230\174\173\229\177\141\228\184\128\232\181\183\229\144\184\230\136\144\228\184\128\229\156\152\239\188\140", 3053) .. N(s.sec or 1.4) .. _L(" \231\167\146\229\190\140", 3054) or _L("\232\186\171\233\130\138 ", 2761) .. N(s.r) .. _L(" \230\160\188\229\133\167", 3055)) .. _L("\231\163\129\229\160\180\231\130\184\233\150\139\239\188\154\230\174\173\229\177\141\227\128\129\230\177\189\232\187\138\227\128\129\233\144\181\231\154\174\230\171\131\227\128\129\229\134\176\231\174\177\227\128\129\229\156\176\228\184\138\231\154\132\230\157\177\232\165\191\229\133\168\233\131\168\229\189\136\233\163\155\239\188\140\229\130\183\229\174\179 ", 3056) .. D(s, w) .. stText(s) end,
}
MOVE.magnet = "burst"

-- =====================================================================
-- \229\144\137\228\187\150\239\188\154\230\142\131\229\188\166\239\188\140\228\184\128\233\129\147\233\129\147\232\129\178\230\181\170\229\190\128\229\137\141\232\181\176
-- =====================================================================
K.riff = {
    cast = function(c)
        local s, z = c.s, c.z
        local r, half = s.r * c.rg, (s.deg or 80) * pi / 360
        local tx = itemTex("Base.GuitarAcoustic")
        FX.sound("koto")
        if tx then FX.add({ life = (s.n or 3) * 0.32 + 0.3, w0 = function(o, k, t) local sx, sy = at(c.p:getX() + cos(c.dir) * 0.25, c.p:getY() + sin(c.dir) * 0.25, z, 74); drawItem(tx, sx, sy + sin(t * 20) * 1.5, 58, 0.5 + sin(t * 20) * 0.05, 1, FX.fade(o, 0.08, 0.15)) end }) end
        ES.every(0.32, s.n or 3, function(i)
            if i > 1 then FX.sound("koto") end
            FX.shake(1.5, 0.1); FX.wave(c.x + cos(c.dir) * r * 0.5, c.y + sin(c.dir) * r * 0.5, z, r * 0.6, 0.35, 0.35, false, 60)
            FX.add({ life = 0.45, w1 = function(o, k)
                local q = 0.5 + (r - 0.5) * k
                local px, py
                for j = -6, 6 do local a = c.dir + half * j / 6; local sx, sy = at(c.x + cos(a) * q, c.y + sin(a) * q, z, 62); if px then FX.band(T.glow, px, py, sx, sy, 9 * (1 - k) + 2, 0.92, 0.86, 0.72, (1 - k) * 0.8) end px, py = sx, sy end
            end })
            for _ = 1, 2 do local a = c.dir + rnd(-half, half); FX.p(col({ tex = T.glyph, f = FX.Glyph.note, x = c.x + cos(a) * 0.8, y = c.y + sin(a) * 0.8, z = z, up = 80, vx = cos(a) * 3, vy = sin(a) * 3, vz = 26, life = 0.9, s0 = 26, s1 = 34, a = 0.9, add = false }, { 0.95, 0.92, 0.85 })) end
            for _, o in ipairs(Z.cone(c.x, c.y, z, c.dir, half, r)) do Z.hurt(o.z, s.dmg * c.w, { src = { x = c.x, y = c.y }, push = i == (s.n or 3) and 2.4 or 0.5, down = i == (s.n or 3), st = s.st, sec = s.stSec, pow = c.w, c = WHITE }) end
            ES.dent(c, c.x + cos(c.dir) * r * 0.55, c.y + sin(c.dir) * r * 0.55, r * 0.45, 0.25)
        end)
    end,
    txt = function(s, w) return _L("\230\138\177\232\181\183\229\144\137\228\187\150\230\142\131 ", 3057) .. (s.n or 3) .. _L(" \228\184\139\229\188\166\239\188\140\232\129\178\230\181\170\229\190\128\229\137\141\230\142\168 ", 3058) .. N(s.r) .. _L(" \230\160\188\239\188\140\230\175\143\228\184\139\229\130\183\229\174\179 ", 3059) .. D(s, w) .. _L("\239\188\140\230\156\128\229\190\140\228\184\128\228\184\139\230\138\138\229\174\131\229\128\145\229\133\168\233\131\168\233\156\135\229\128\146\239\188\140\231\142\187\231\146\131\228\185\159\230\156\131\233\156\135\231\162\142", 3060) .. stText(s) end,
}
MOVE.riff = "clap"

-- =====================================================================
-- \229\164\167\233\140\152\239\188\154\232\183\179\232\181\183\228\190\134\230\142\132\228\184\128\233\140\152\239\188\140\229\156\176\233\157\162\229\190\128\229\137\141\232\163\130\233\150\139\228\184\128\230\162\157\231\184\171\239\188\140\231\159\179\233\160\173\228\184\128\232\183\175\233\160\130\229\135\186\228\190\134
-- =====================================================================
K.hammer = {
    cast = function(c)
        local s, dx, dy, z = c.s, cos(c.dir), sin(c.dir), c.z
        local x0, y0 = c.x + dx * 1.1, c.y + dy * 1.1
        local r, len = s.r * c.rg, (s.range or 6) * c.rg
        FX.sound("slam"); FX.sound("hammerhit"); FX.shake(8, 0.4); FX.kick(dx, dy, 0.8); FX.decal("crack", x0, y0, z, r * 0.8, 10, { 0.06, 0.05, 0.04, 0.9 }, rint(4) - 1); dustRing(x0, y0, z, r, 12, 140); pow(x0, y0, z, 14, 190)
        area(c, x0, y0, r * 0.7, s.dmg, { push = 2.4, down = true, up = true, soft = true }); ES.crash(c, x0, y0, r * 0.7)
        local once, n = {}, floor(len / 0.7)
        for i = 1, n do ES.after(i * 0.028, function()
            local q = 1.1 + i * 0.7
            local x, y = c.x + dx * q - dy * rnd(-0.18, 0.18) * i ^ 0.4, c.y + dy * q + dx * rnd(-0.18, 0.18) * i ^ 0.4
            if i % 2 == 0 then FX.decal("crack", x, y, z, 0.8, 8, { 0.06, 0.05, 0.04, 0.8 }, rint(4) - 1) end
            for _ = 1, 2 do local a = rnd(0, TAU); FX.p({ tex = T.boulder, f = rint(4) - 1, x = x + cos(a) * 0.3, y = y + sin(a) * 0.3, z = z, up = 0, vx = cos(a) * 0.9, vy = sin(a) * 0.9, vz = rnd(170, 300) * (1 - i / n * 0.4), g = 627, bounce = true, life = rnd(0.9, 1.5), s0 = rnd(16, 34), s1 = 14, rot = rnd(0, TAU), vr = rnd(-7, 7), r = 0.60, gg = 0.55, b = 0.48, add = false }) end
            FX.mist(x, y, z, DUST, 110, 0.8, 0.45, 8)
            for _, o in ipairs(Z.near(x, y, z, 1.1)) do if not once[o.z] then once[o.z] = true; Z.hurt(o.z, s.dmg * 0.7 * c.w, { src = { x = x - dx, y = y - dy }, push = 1.6, down = true, up = true, c = HIT }); daze(c, o.z) end end
            if i % 2 == 0 then ES.dent(c, x, y, 1, 0.8) end
        end) end
    end,
    txt = function(s, w) return _L("\230\142\132\232\181\183\229\164\167\233\140\152\231\160\184\229\156\168\233\157\162\229\137\141\239\188\140\229\130\183\229\174\179 ", 3061) .. D(s, w) .. _L("\239\188\140\229\156\176\233\157\162\229\190\128\229\137\141\232\163\130\233\150\139 ", 3062) .. N(s.range or 6) .. _L(" \230\160\188\239\188\140\232\163\130\231\184\171\228\184\138\231\154\132\230\174\173\229\177\141\229\133\168\232\162\171\233\160\130\228\184\138\229\164\169", 3063) .. stText(s) .. _L("\239\188\155\230\178\191\232\183\175\231\154\132\229\174\182\229\133\183\227\128\129\230\159\181\230\172\132\227\128\129\232\150\132\231\137\134\228\184\128\232\181\183\233\156\135\231\162\142", 3064) end,
}
MOVE.hammer = "slam"

-- =====================================================================
-- \230\176\163\229\136\131\239\188\154\232\150\132\232\150\132\228\184\128\233\129\147\231\153\189\231\151\149\239\188\140\231\162\176\229\136\176\231\154\132\230\157\177\232\165\191\228\184\128\229\136\128\229\133\169\230\150\183\239\188\140\228\184\138\229\141\138\230\136\170\230\187\145\228\184\139\228\190\134
-- =====================================================================
K.slice = {
    cast = function(c)
        local s, dx, dy, z = c.s, cos(c.dir), sin(c.dir), c.z
        local range, wide, spd = s.range * c.rg, s.wide or 1.2, s.spd or 24
        local tilt = rnd(-0.35, 0.35)
        FX.sound("sever"); FX.sound("slash"); FX.kick(dx, dy, 0.5)
        FX.slash(c.x + dx * 0.4, c.y + dy * 0.4, z, c.dir, 170, { c = WHITE, k = WHITE }, { life = 0.16 })
        local x, y, gone, once, nb = c.x + dx * 0.5, c.y + dy * 0.5, 0, {}, 0
        FX.add({ life = 3, step = function(o, dt)
            local st = spd * dt
            local nx, ny = x + dx * st, y + dy * st
            for _, e in ipairs(Z.line(x, y, nx, ny, z, wide * 0.75)) do if not once[e.z] then once[e.z] = true; Z.hurt(e.z, s.dmg * c.w, { src = { x = x - dx, y = y - dy }, push = 0.8, down = true, st = s.st, sec = s.stSec, pow = c.w, c = WHITE }); FX.bits(e.x, e.y, z, S.blood, { n = 7, sp = 3, vz = 100, up = 72, size = 12, life = 0.6 }) end end
            gone = gone + st
            if gone >= nb then nb = gone + 0.7; if ES.phys then ES.phys.mode = "cut"; ES.dent(c, nx, ny, wide * 0.8, 1.0); ES.phys.mode = nil end end
            if Z.wall(x, y, nx, ny, z) then o.dead = true; FX.bits(x, y, z, S.earth, { n = 6, sp = 2, vz = 90, up = 70, size = 9, life = 0.4 }); return end
            x, y = nx, ny
            if gone >= range then o.dead = true end
        end, w1 = function(o)
            local a = min(1, (range - gone) / 1.5)
            local px, py
            for i = -5, 5 do                                       -- \228\184\128\233\129\147\229\189\142\229\189\142\231\154\132\231\180\176\231\183\154\239\188\140\228\184\173\233\150\147\229\156\168\229\137\141\229\133\169\233\160\173\229\156\168\229\190\140
                local q = i / 5
                local ax, ay = x - dy * q * wide - dx * q * q * 0.55, y + dx * q * wide - dy * q * q * 0.55
                local sx, sy = at(ax, ay, z, 70 + q * tilt * 90)
                if px then FX.band(T.glow, px, py, sx, sy, 13 * (1 - abs(q) * 0.75), 0.80, 0.86, 0.95, 0.55 * a); FX.band(T.glow, px, py, sx, sy, 5 * (1 - abs(q) * 0.7), 1, 1, 1, a) end
                px, py = sx, sy
            end
        end })
    end,
    txt = function(s, w) return _L("\233\154\148\231\169\186\228\184\128\229\138\141\239\188\140\232\150\132\232\150\132\231\154\132\230\176\163\229\136\131\233\163\155\229\135\186 ", 3065) .. N(s.range) .. _L(" \230\160\188\239\188\140\229\175\172 ", 3066) .. N((s.wide or 1.2) * 2) .. _L(" \230\160\188\239\188\140\232\183\175\228\184\138\231\154\132\230\174\173\229\177\141\229\133\168\233\131\168\230\150\172\229\130\183\239\188\140\229\130\183\229\174\179 ", 3067) .. D(s, w) .. stText(s) .. _L("\239\188\155\229\174\182\229\133\183\227\128\129\230\159\181\230\172\132\227\128\129\230\156\168\231\137\134\232\162\171\230\149\180\230\149\180\233\189\138\233\189\138\229\136\135\230\136\144\229\133\169\230\136\170", 3068) end,
}
MOVE.slice = "slash"

-- =====================================================================
-- \229\176\143\231\132\161\228\186\186\230\169\159\239\188\154\229\155\155\229\128\139\232\158\186\230\151\139\230\167\179\227\128\129\228\184\128\230\140\186\229\176\143\230\169\159\230\167\141\239\188\140\231\185\158\232\145\151\228\189\160\233\163\155
-- =====================================================================
K.drone = {
    cast = function(c)
        local s, p = c.s, c.p
        local n, sec, r = s.n or 1, s.sec * c.tm, s.r * c.rg
        FX.sound("machine")
        for i = 1, n do
            local seed, x, y, up, nt, face, fire = rnd(0, 9), c.x, c.y, 40, 0.4 + i * 0.3, 0, 0
            FX.add({ life = sec, step = function(o, dt)
                local a = o.t * 0.9 + i * TAU / n + seed
                local gx, gy = p:getX() + cos(a) * 1.5, p:getY() + sin(a) * 1.5
                x, y, up = x + (gx - x) * min(1, dt * 2.6), y + (gy - y) * min(1, dt * 2.6), up + (172 + sin(o.t * 2.3 + seed) * 9 - up) * min(1, dt * 3)
                fire = max(0, fire - dt * 9)
                if o.t < nt then return end
                nt = o.t + (s.gap or 0.7)
                local l = Z.near(x, y, p:getZ(), r, 6, true)
                for _, e in ipairs(l) do if not Z.wall(x, y, e.x, e.y, p:getZ()) then
                    face, fire = sang(e.x - x, e.y - y), 1
                    FX.sound("impact", x, y, p:getZ())
                    for b = 0, 2 do ES.after(b * 0.07, function()
                        if e.z:isDead() then return end
                        local ex, ey, x0, y0, u0 = e.z:getX() + rnd(-0.1, 0.1), e.z:getY() + rnd(-0.1, 0.1), x, y, up
                        FX.add({ life = 0.07, w1 = function(q, k) local ax, ay = at(x0, y0, p:getZ(), u0 - 8); local bx, by = at(ex, ey, p:getZ(), 66); FX.band(T.glow, ax + (bx - ax) * k * 0.6, ay + (by - ay) * k * 0.6, bx, by, 2.2, 1, 0.9, 0.6, 0.9) end })
                        Z.hurt(e.z, s.dmg / 3 * c.w, { src = { x = x0, y = y0 }, push = 0.15, st = s.st, sec = s.stSec, pow = c.w, c = WHITE, quiet = b > 0 }); FX.bits(ex, ey, p:getZ(), S.blood, { n = 2, sp = 1.5, vz = 60, up = 66, size = 9, life = 0.4 })
                    end) end
                    break
                end end
            end, g0 = function() flat(T.dark, x, y, p:getZ(), 0.30, 0, 0, 0, 0, 0.30, 0) end, w0 = function(o, k, t)
                local a = FX.fade(o, 0.3, 0.4)
                local sx, sy = at(x, y, p:getZ(), up)
                local co, si = cos(face), sin(face)
                for q = 0, 3 do                                    -- \229\155\155\230\162\157\232\135\130\227\128\129\229\155\155\229\128\139\230\167\179
                    local w = q * pi / 2 + pi / 4 + face * 0.3
                    local bx, by = sx + cos(w) * 19, sy + sin(w) * 10
                    FX.band(T.px, sx, sy, bx, by, 2.4, 0.12, 0.12, 0.13, a); spr(T.dark, bx, by - 2, 20, 9, 0, 0.55, 0.57, 0.60, a * (0.35 + 0.25 * sin(t * 70 + q)), 0)
                end
                FX.rect(sx - 8, sy - 5, 16, 9, { 0.17, 0.18, 0.20 }, a); FX.rect(sx - 6, sy - 6, 12, 3, { 0.36, 0.38, 0.42 }, a); FX.band(T.px, sx, sy + 3, sx + co * 14, sy + 3 + si * 9, 2.6, 0.08, 0.08, 0.09, a)
                FX.rect(sx - 9, sy - 1, 3, 3, floor(t * 3) % 2 == 0 and { 1, 0.15, 0.1 } or { 0.1, 0.9, 0.2 }, a)
            end, w1 = function(o) if fire > 0 then local sx, sy = at(x, y, p:getZ(), up); spr(T.burst, sx + cos(face) * 16, sy + 3 + sin(face) * 10, 34 * fire, 34 * fire, 0, 1, 0.85, 0.5, fire, 0) end end })
        end
    end,
    txt = function(s, w) return (s.n > 1 and s.n .. _L(" \230\158\182", 3069) or _L("\228\184\128\230\158\182", 3070)) .. _L("\229\176\143\231\132\161\228\186\186\230\169\159\231\185\158\232\145\151\228\189\160\233\163\155 ", 3071) .. N(s.sec) .. _L(" \231\167\146\239\188\140\232\135\170\229\183\177\230\156\157 ", 3072) .. N(s.r) .. _L(" \230\160\188\229\133\167\231\154\132\230\174\173\229\177\141\233\187\158\229\176\132\239\188\140\230\175\143\230\172\161\229\130\183\229\174\179 ", 3073) .. D(s, w) .. stText(s) end,
}
MOVE.drone = "raise1"
