-- =====================================================================
--  \232\182\133\232\131\189\229\138\155 \194\183 \231\172\172\228\184\137\230\137\185\229\139\149\228\189\156\239\188\136\228\184\138\239\188\137\239\188\154\229\146\140\232\186\171\233\171\148\233\128\163\229\156\168\228\184\128\232\181\183\231\154\132\230\139\155\229\188\143 -- \229\177\133\229\144\136\227\128\129\230\172\161\229\133\131\230\150\172\227\128\129\231\153\190\232\163\130\230\139\179\227\128\129\233\187\145\233\150\131\227\128\129\231\158\172\229\189\177\233\128\163\230\150\172\227\128\129\229\141\135\233\190\141\227\128\129\231\162\142\231\169\186\230\139\179\227\128\129\231\190\189\231\191\188\227\128\129\230\179\149\231\155\184\227\128\129\229\133\131\231\180\160\230\136\176\231\148\178
--  Project Zomboid B42 -- \229\150\174\230\169\159\227\128\129\232\129\175\230\169\159\233\131\189\232\131\189\231\148\168
-- =====================================================================
local ES = Esper
if not ES or not ES.wonder then return end
local FX, Z, K, W = ES.fx, ES.z, ES.kinds, ES.wonder
local T, S = FX.T, FX.S
local floor, sin, cos, sqrt, abs, max, min, atan2, pi = math.floor, math.sin, math.cos, math.sqrt, math.abs, math.max, math.min, math.atan2, math.pi
local TAU = pi * 2
local rnd, rint = FX.rnd, FX.rint
local at, spr, flat, band, col, fade, cycle, film, flow, quad = FX.at, FX.spr, FX.flat, FX.band, FX.col, FX.fade, FX.cycle, FX.film, FX.flow, FX.quad
local N, D = ES.txtN, ES.txtD
local area, crash, impact, sang = ES.area, ES.crash, ES.impact, ES.sang
local function src(c) return { x = c.p:getX(), y = c.p:getY() } end
local function stText(s) return s.st and _L("\239\188\140\233\153\132\229\184\182", 2791) .. (Z.StName[s.st] or s.st) .. (s.stSec and " " .. s.stSec .. _L(" \231\167\146", 2757) or "") or "" end
local function ease(k) return k * k * (3 - 2 * k) end
local function out(k) k = 1 - k; return 1 - k * k * k end
local MOVE = ES.MOVE
-- \229\190\158 (x, y) \230\156\157 dir \230\156\128\233\129\160\232\131\189\232\181\176\229\136\176\229\147\170\239\188\136ghost = \232\131\189\231\169\191\231\137\134\239\188\137
local function reach(x0, y0, z, dir, d, ghost)
    local bx, by = x0, y0
    for i = 1, max(1, floor(d * 2)) do
        local q = min(d, i * 0.5)
        local qx, qy = x0 + cos(dir) * q, y0 + sin(dir) * q
        local sq = getCell():getGridSquare(floor(qx), floor(qy), floor(z))
        if not ghost and Z.wall(bx, by, qx, qy, z) then break end
        if sq and sq:isFree(false) and sq:hasFloor() then bx, by = qx, qy elseif not ghost then break end
    end
    return bx, by
end
-- \228\184\128\233\129\147\230\169\171\232\178\171\231\154\132\229\136\128\229\133\137\239\188\154\231\180\176\231\153\189\231\183\154\239\188\140\229\133\136\228\186\174\229\190\140\230\149\163
local function cutLine(x1, y1, x2, y2, z, up1, up2, sty, life, w)
    return FX.add({ life = life or 0.4, w1 = function(o, k, t)
        local ax, ay = at(x1, y1, z, up1)
        local bx, by = at(x2, y2, z, up2)
        local e = (1 - k) * min(1, t / 0.03)
        local g = min(1, t / 0.05)
        bx, by = ax + (bx - ax) * g, ay + (by - ay) * g
        band(T.glow, ax, ay, bx, by, (w or 26) * 2.4 * (0.5 + e), sty.c[1], sty.c[2], sty.c[3], 0.55 * e)
        band(T.beamcore, ax, ay, bx, by, (w or 26) * 0.55 * e + 2, sty.k[1], sty.k[2], sty.k[3], e, 0)
        band(T.beamcore, ax, ay, bx, by, (w or 26) * 0.22 * e + 2, 1, 1, 1, e, 0)
    end })
end
W.cutLine, W.reach = cutLine, reach
-- \231\156\159\228\186\186\230\174\152\229\189\177\239\188\140\233\128\163\232\145\151\231\149\153\229\185\190\229\128\139
local function trail(p, x0, y0, x1, y1, z, sty, n)
    for i = 0, n - 1 do local k = i / n; ES.after(k * 0.05, function() FX.ghost(x0 + (x1 - x0) * k, y0 + (y1 - y0) * k, z, 0.35 + k * 0.3, sty.c, 1, x1 - x0 - y1 + y0 < 0, sty.c[1] + sty.c[2] + sty.c[3] > 1.9 and 0.42 or 0.75, i % 2 == 0) end) end
end

-- =====================================================================
-- \229\177\133\229\144\136\239\188\154\228\184\128\230\173\165\232\183\168\229\135\186\229\142\187\239\188\140\230\148\182\229\136\128\231\154\132\233\130\163\228\184\128\232\129\178\233\159\191\232\181\183\239\188\140\232\183\175\228\184\138\231\154\132\230\137\141\229\128\146\228\184\139
-- =====================================================================
K.iaido = {
    cast = function(c)
        local s, sty, p = c.s, c.S, c.p
        if p:getVehicle() then ES.say(p, _L("\229\156\168\232\187\138\232\163\161\231\148\168\228\184\141\228\186\134", 2863), false); return false end
        local x0, y0, z = c.x, c.y, c.z
        local d = min(s.range * c.rg, max(3.5, c.dist))
        local x1, y1 = reach(x0, y0, z, c.dir, d, s.ghost)
        ES.safeFor(1.4)
        local l = Z.line(x0, y0, x1, y1, z, s.width or 1.6)
        for _, o in ipairs(l) do Z.hold(o.z, 0.95, 0) end
        FX.sound("iai")
        trail(p, x0, y0, x1, y1, z, sty, 5)
        ES.during(0.055, function(_, _, k) ES.movePlayer(p, x0 + (x1 - x0) * k, y0 + (y1 - y0) * k) end, function()
            ES.movePlayer(p, x1, y1)
            ES.playMove(p, "sheath", c.dir, sty, c.lv, nil, 1.75)
        end)
        cutLine(x0, y0, x1, y1, z, 62, 62, sty, 0.75, 30)
        FX.kick(cos(c.dir), sin(c.dir), 1.2); FX.smear(cos(c.dir), sin(c.dir), 0.18, 0.9)
        -- \229\136\128\229\183\178\231\182\147\233\129\142\229\142\187\228\186\134\239\188\140\228\184\150\231\149\140\233\130\132\230\178\146\229\143\141\230\135\137\233\129\142\228\190\134\239\188\154\232\164\170\232\137\178\227\128\129\229\163\147\230\154\151\227\128\129\230\178\146\230\156\137\232\129\178\233\159\179
        FX.screen(0.72, function(P, k) local e = min(1, k * 8) * min(1, (1 - k) * 14); P.gray, P.gr, P.soft, P.vig = 0.85 * e, 3, 0.1, 0.45 * e end)
        FX.dim(0.70, 0.10, 0.05, 0.04)
        ES.after(0.62, function()
            FX.sound("sheath"); FX.streak(0.4, 0.8, 0.02, 0.3); FX.expose(0.25, 0.14); FX.shake(5, 0.3)
            if c.lv >= 8 then FX.slow(0.30, 0.10, 0.25) end
            for i, o in ipairs(l) do
                local a = c.dir + rnd(-0.5, 0.5)
                local r = 1.5
                cutLine(o.x - cos(a) * r, o.y - sin(a) * r, o.x + cos(a) * r, o.y + sin(a) * r, z, rnd(40, 90), rnd(40, 90), sty, 0.32, 18)
                FX.slash(o.x, o.y, z, a, 210, sty, { life = 0.24, flip = i % 2 == 0 })
                FX.bits(o.x, o.y, z, S.blood, { n = 6, sp = 3, vz = 120, up = 66, size = 13, life = 0.55 })
                Z.free(o.z)
                Z.hurt(o.z, s.dmg * c.w, { src = { x = x0, y = y0 }, push = 1.2, down = true, st = s.st, sec = s.stSec, pow = c.w, c = sty.k })
            end
            if #l > 0 then FX.sound("sever") end
            if c.lv >= 6 then for i = 1, floor(sqrt((x1 - x0) ^ 2 + (y1 - y0) ^ 2) / 1.6) do crash(c, x0 + cos(c.dir) * i * 1.6, y0 + sin(c.dir) * i * 1.6, 1.2, 4) end end
        end)
    end,
    txt = function(s, w) return _L("\228\184\128\229\136\128\232\183\168\229\135\186\229\142\187\230\156\128\233\129\160 ", 3264) .. N(s.range) .. _L(" \230\160\188\239\188\140\228\186\186\229\183\178\231\182\147\231\171\153\229\156\168\229\176\141\233\157\162\239\188\140\230\148\182\229\136\128\231\154\132\233\130\163\228\184\128\232\129\178\233\159\191\232\181\183\239\188\140\232\183\175\228\184\138\231\154\132\230\174\173\229\177\141\230\137\141\228\184\128\232\181\183\229\128\146\228\184\139\239\188\140\229\130\183\229\174\179 ", 3265) .. D(s, w) .. (s.ghost and _L("\239\188\140\232\131\189\231\169\191\231\137\134", 2869) or "") .. stText(s) end,
}
MOVE.iaido = "iai"

-- =====================================================================
-- \230\172\161\229\133\131\230\150\172\239\188\154\231\175\132\229\156\141\232\163\161\229\136\176\232\153\149\230\152\175\229\136\128\229\133\137\239\188\140\230\156\128\229\190\140\228\184\128\232\129\178\230\148\182\229\136\128\239\188\140\231\169\186\233\150\147\229\131\143\231\142\187\231\146\131\228\184\128\230\168\163\231\162\142\230\142\137
-- =====================================================================
K.judgecut = {
    cast = function(c)
        local s, sty, p = c.s, c.S, c.p
        local x, y, z, r = c.tx, c.ty, c.z, s.r * c.rg
        local n, gap = s.n or 26, 0.032
        local sec = n * gap + 0.30
        ES.safeFor(sec + 0.6)
        local l = Z.near(x, y, z, r)
        for _, o in ipairs(l) do Z.hold(o.z, sec + 0.2, 0) end
        FX.sound("judgecut")
        FX.skin(p, sty, sec + 0.5, 1, { inn = 0.05 })
        FX.screen(sec + 0.1, function(P, k, t) local e = min(1, t / 0.12) * min(1, (1 - k) * 10); P.gray, P.gr, P.soft = 0.9 * e, 3, 0.1; P.vig = 0.6 * e; P.split = 0.25 * e; P.ts, P.tr, P.tg, P.tb = 0.35 * e, 0.62 + sty.c[1] * 0.3, 0.62 + sty.c[2] * 0.3, 0.72 + sty.c[3] * 0.28 end)
        FX.dim(sec, 0.16, 0.10, 0.04); FX.push({ x = x, y = y, z = z }, 1.12, sec + 0.2, sec, 0.16)
        FX.add({ life = sec, g1 = function(o, k, t) flat(T.rings, x, y, z, r * 1.02, 0, sty.c[1], sty.c[2], sty.c[3], 0.55 * fade(o, 0.1, 0.1), 0) end })
        ES.every(gap, n, function(i)
            local a, b = rnd(0, TAU), rnd(-0.55, 0.55)
            local x1, y1 = x + cos(a) * r, y + sin(a) * r
            local x2, y2 = x + cos(a + pi + b) * r, y + sin(a + pi + b) * r
            local u1, u2 = rnd(8, 130), rnd(8, 130)
            cutLine(x1, y1, x2, y2, z, u1, u2, sty, 0.34, 22)
            if i % 3 == 0 then FX.sound("slash", x, y, z); FX.shake(2, 0.1); FX.ghost(x1 + (x2 - x1) * 0.5, y1 + (y2 - y1) * 0.5, z, 0.22, sty.c, 1, x2 < x1, 0.6, true) end
            if i % 2 == 0 and #l > 0 then local o = l[rint(#l)]; FX.slash(o.x, o.y, z, rnd(0, TAU), rnd(130, 200), sty, { life = 0.16, flip = i % 4 == 0 }) end
        end)
        ES.after(sec - 0.42, function() ES.playMove(p, "sheath", c.dir, sty, c.lv, nil, 2.4) end)
        ES.after(sec, function()
            FX.sound("sheath"); FX.sound("shatter"); FX.shake(12, 0.5); FX.slow(0.25, 0.16, 0.35); FX.impactFrame(0.08, sty.k, 0.6)
            FX.streak(0.6, 0.9, 0.02, 0.5); FX.rays({ x = x, y = y, z = z, up = 60 }, 0.7, 0.8, 0.03, 0.6)
            FX.screen(0.55, function(P, k) FX.bend(6, x, y, z, 50, r * 1.25, 0.9 * (1 - k), 1) end)
            for i = 0, 2 do ES.after(i * 0.05, function() FX.ring(x, y, z, 0.3, r * (1.2 + i * 0.25), 0.45, i == 1 and sty.k or sty.c, i, 0.9) end) end
            FX.bits(x, y, z, S.crystal, { n = 26, r = r * 0.7, sp = 4, vz = 220, g = 520, up = 40, size = 20, life = 0.9 })
            for _, o in ipairs(l) do Z.free(o.z) end
            area(c, x, y, r, s.dmg, { push = 2.6, down = true }); crash(c, x, y, r * 0.9, 7)
        end)
    end,
    txt = function(s, w) return _L("\233\188\160\230\168\153\229\145\168\229\156\141 ", 3266) .. N(s.r) .. _L(" \230\160\188\231\154\132\230\153\130\233\150\147\229\129\156\228\189\143\239\188\140\231\132\161\230\149\184\233\129\147\229\136\128\229\133\137\229\190\158\229\155\155\233\157\162\229\133\171\230\150\185\231\169\191\233\129\142\229\142\187\239\188\140\230\148\182\229\136\128\231\154\132\228\184\128\231\158\172\233\150\147\231\169\186\233\150\147\231\162\142\232\163\130\239\188\140\229\130\183\229\174\179 ", 3267) .. D(s, w) .. stText(s) end,
}
MOVE.judgecut = "iai"

-- =====================================================================
-- \231\153\190\232\163\130\230\139\179\239\188\154\231\171\153\228\189\143\228\184\141\229\139\149\239\188\140\228\184\128\229\143\163\230\176\163\230\137\147\229\135\186\229\185\190\229\141\129\230\139\179\239\188\140\230\156\128\229\190\140\228\184\128\230\139\179\230\137\147\233\163\155
-- =====================================================================
-- \228\184\128\233\154\187\233\163\155\229\135\186\229\142\187\231\154\132\230\139\179\233\160\173\239\188\154dir \228\184\150\231\149\140\230\150\185\229\144\145\239\188\140size \229\131\143\231\180\160
local function fist(x, y, z, up, dir, dist, size, sty, life, big)
    local dx, dy = cos(dir), sin(dir)
    local ro = sang(dx, dy)
    local flip = cos(ro) < 0
    FX.add({ life = life, w0 = function(o, k)
        local e = out(k)
        local sx, sy = at(x + dx * dist * e, y + dy * dist * e, z, up)
        local a = min(1, k * 9) * (1 - k * k)
        spr(T.fist, sx, sy, size, (flip and -1 or 1) * size * 0.636, ro, 0.40 + sty.c[1] * 0.58, 0.40 + sty.c[2] * 0.58, 0.40 + sty.c[3] * 0.58, a * (big and 0.97 or 0.78))
    end, w1 = function(o, k)
        local e = out(k)
        local sx, sy = at(x + dx * dist * e, y + dy * dist * e, z, up)
        local ax, ay = at(x + dx * dist * e * 0.2, y + dy * dist * e * 0.2, z, up)
        local a = min(1, k * 9) * (1 - k)
        band(T.glow, ax, ay, sx, sy, size * 0.62, sty.c[1], sty.c[2], sty.c[3], 0.50 * a)
        spr(T.fist, sx, sy, size, (flip and -1 or 1) * size * 0.636, ro, sty.c[1], sty.c[2], sty.c[3], 0.26 * a)
        spr(T.glow, sx + cos(ro) * size * 0.3, sy + sin(ro) * size * 0.3, size * 0.8, size * 0.8, 0, sty.c[1], sty.c[2], sty.c[3], 0.24 * a)
    end })
end
W.fist = fist
K.flurry = {
    cast = function(c)
        local s, sty, p = c.s, c.S, c.p
        local r, sec = s.r * c.rg, s.sec * c.tm
        local nx, nd, dir = 0, 0, c.dir
        FX.sound("punches")
        FX.skin(p, sty, sec + 0.4, 0.95, { inn = 0.1 })
        ES.during(sec, function(dt, t)
            local tx, ty, d = ES.aimNow(c)
            dir = d
            p:faceLocationF(tx, ty)
            local x, y, z = p:getX(), p:getY(), p:getZ()
            while nx <= t do
                nx = nx + 0.036
                local a = dir + rnd(-0.42, 0.42)
                local q = rnd(-0.32, 0.32)
                fist(x + cos(dir) * 0.35 - sin(dir) * q, y + sin(dir) * 0.35 + cos(dir) * q, z, rnd(48, 104), a, r * rnd(0.6, 0.95), rnd(74, 118), sty, rnd(0.12, 0.17))
            end
            if t >= nd then
                nd = t + 0.1
                for _, o in ipairs(Z.cone(x, y, z, dir, 0.75, r)) do
                    if ZombRand(2) == 0 then FX.burst(o.x + rnd(-0.2, 0.2), o.y + rnd(-0.2, 0.2), z, rnd(50, 95), rnd(70, 120), sty.k, 0.12) end
                    Z.hold(o.z, 0.25, 0); Z.hurt(o.z, s.dps * 0.1 * c.w, { src = src(c), dot = true, c = sty.k })
                end
                FX.kick(cos(dir) * rnd(0.6, 1), sin(dir) * rnd(0.6, 1), 0.22)
            end
            return p:isDead()
        end, function()
            if p:isDead() then return end
            ES.playMove(p, "punch", dir, sty, c.lv)
            ES.after(0.24, function()
                local x, y, z = p:getX(), p:getY(), p:getZ()
                fist(x + cos(dir) * 0.4, y + sin(dir) * 0.4, z, 74, dir, r * 1.35, 330, sty, 0.34, true)
                FX.sound("impact"); FX.sound("bigboom"); FX.wave(x + cos(dir) * r * 0.7, y + sin(dir) * r * 0.7, z, r * 1.5, 0.5, 0.95, false, 70); FX.shake(10, 0.4); FX.slow(0.3, 0.09, 0.25)
                FX.ring(x + cos(dir) * r * 0.6, y + sin(dir) * r * 0.6, z, 0.2, r * 1.3, 0.45, sty.c, 2, 0.9); FX.bits(x + cos(dir) * r * 0.6, y + sin(dir) * r * 0.6, z, sty, { n = 16, sp = 5, vz = 170, g = 420, up = 50, size = 18, life = 0.7 })
                for _, o in ipairs(Z.cone(x, y, z, dir, 0.85, r * 1.4)) do Z.free(o.z); Z.hurt(o.z, s.dmg * c.w, { src = { x = x, y = y }, push = 6, down = true, up = ZombRand(2) == 0, st = s.st, sec = s.stSec, pow = c.w, c = sty.k }) end
                crash(c, x + cos(dir) * r * 0.9, y + sin(dir) * r * 0.9, r * 0.8, 6)
                if ES.phys then local v = ES.phys.carAt(x + cos(dir) * r * 0.8, y + sin(dir) * r * 0.8, z); if v then ES.phys.hitCar(v, x, y, cos(dir), sin(dir), 3.5, s.t or c.lv) end end
            end)
        end)
    end,
    txt = function(s, w) return _L("\230\156\157\233\188\160\230\168\153\230\150\185\229\144\145\233\128\163\230\137\147 ", 3268) .. N(s.sec) .. _L(" \231\167\146\239\188\140", 2952) .. N(s.r) .. _L(" \230\160\188\229\133\167\230\175\143\231\167\146\229\130\183\229\174\179 ", 2949) .. D(s, w, "dps") .. _L("\239\188\140\230\156\128\229\190\140\228\184\128\230\139\179\229\130\183\229\174\179 ", 3269) .. D(s, w) .. _L("\239\188\140\230\138\138\230\147\139\232\183\175\231\154\132\229\133\168\233\131\168\230\137\147\233\163\155", 3270) .. stText(s) end,
}
MOVE.flurry = "flurry"
ES.KEEP.flurry = true

-- =====================================================================
-- \233\187\145\233\150\131\239\188\154\230\139\179\233\160\173\229\146\140\232\131\189\233\135\143\229\156\168\229\144\140\228\184\128\231\158\172\233\150\147\229\136\176\239\188\140\231\169\186\233\150\147\231\153\188\233\187\145\227\128\130\233\128\163\232\145\151\230\137\147\228\184\173\239\188\140\228\184\128\228\184\139\230\175\148\228\184\128\228\184\139\231\139\160
-- =====================================================================
local DARKK = { c = { 0.95, 0.04, 0.10 }, k = { 1, 0.35, 0.35 }, circle = 6, bits = { 57, 63 }, elec = true, s = { "zap", "bigboom" } }
local chainT, chainN = -99, 0
K.blackflash = {
    cast = function(c)
        local s, sty, p = c.s, c.S, c.p
        if p:getVehicle() then ES.say(p, _L("\229\156\168\232\187\138\232\163\161\231\148\168\228\184\141\228\186\134", 2863), false); return false end
        local x0, y0, z = c.x, c.y, c.z
        -- \230\137\190\233\188\160\230\168\153\230\150\185\229\144\145\230\156\128\232\191\145\231\154\132\228\184\128\229\128\139\239\188\140\232\161\157\229\136\176\229\174\131\233\157\162\229\137\141
        local best, bd = nil, 99
        for _, o in ipairs(Z.cone(x0, y0, z, c.dir, 0.7, s.range * c.rg)) do if o.d < bd and not Z.wall(x0, y0, o.x, o.y, z) then best, bd = o, o.d end end
        local hx, hy = x0 + cos(c.dir) * 1.2, y0 + sin(c.dir) * 1.2
        if best then
            hx, hy = best.x, best.y
            local d = sqrt(bd)
            if d > 1.1 then local x1, y1 = reach(x0, y0, z, atan2(hy - y0, hx - x0), d - 0.8); trail(p, x0, y0, x1, y1, z, sty, 3); ES.during(0.05, function(_, _, k) ES.movePlayer(p, x0 + (x1 - x0) * k, y0 + (y1 - y0) * k) end) end
        end
        ES.safeFor(0.7)
        local now = ES.clock()
        chainN = now - chainT < 7 and min(5, chainN + 1) or 1
        if best then chainT = now else chainN = 0 end
        local mul = 1 + max(0, chainN - 1) * 0.5
        ES.after(0.05, function()
            FX.sound("blackflash"); FX.sound("impact")
            FX.impactFrame(0.10 + (c.lv >= 8 and 0.03 or 0), { 1, 0.12, 0.14 }, 1); FX.slow(0.12, 0.10, 0.28)
            if chainN > 1 then FX.text(hx, hy, z, _L("\233\187\145\233\150\131 \195\151", 3271) .. chainN, { 1, 0.2, 0.25 }, true) end
            local R = 1.4 + chainN * 0.25
            -- \233\187\145\232\137\178\231\154\132\233\155\183\239\188\140\231\180\133\232\137\178\231\154\132\233\130\138
            FX.add({ life = 0.55, w0 = function(o, k, t)
                local sx, sy = at(hx, hy, z, 70)
                local e = (1 - k) ^ 0.7
                spr(T.dark, sx, sy, 260 * R * (0.5 + 0.5 * out(k)), 260 * R * (0.5 + 0.5 * out(k)), 0, 0, 0, 0, 0.85 * e, 1)
                for i = 0, 5 do spr(T.arccore, sx, sy, 330 * R * 0.7, 120, i * 1.05 + floor(t * 26) * 0.7, 0, 0, 0, e, (floor(t * 30) + i * 3) % 8) end
            end, w1 = function(o, k, t)
                local sx, sy = at(hx, hy, z, 70)
                local e = (1 - k)
                for i = 0, 6 do spr(T.arc, sx, sy, 380 * R * 0.7, 150, i * 0.9 + floor(t * 24) * 0.9, 1, 0.05, 0.10, e, (floor(t * 28) + i * 2) % 8) end
                spr(T.flare, sx, sy, 420 * e, 420 * e, 0.4, 1, 0.45, 0.45, e)
            end })
            for i = 1, 5 + chainN do local a = rnd(0, TAU); FX.arc({ x = hx, y = hy, z = z }, { x = hx + cos(a) * R * 1.5, y = hy + sin(a) * R * 1.5, z = z }, DARKK, 34, rnd(0.2, 0.4), 60, rnd(5, 90)) end
            FX.wave(hx, hy, z, 3.5, 0.45, 1, false, 70); FX.kick(cos(c.dir), sin(c.dir), 1.6); FX.shake(9 + chainN * 2, 0.35)
            area(c, hx, hy, R, s.dmg * mul, { src = { x = p:getX(), y = p:getY() }, push = 5, down = true })
            crash(c, hx, hy, R * 0.9, 5)
        end)
    end,
    txt = function(s, w) return _L("\232\161\157\229\136\176\230\156\128\232\191\145\231\154\132\230\174\173\229\177\141\233\157\162\229\137\141\230\137\147\229\135\186\228\184\128\230\139\179\239\188\140\230\139\179\233\160\173\229\146\140\232\131\189\233\135\143\229\144\140\230\153\130\229\145\189\228\184\173\239\188\140\233\187\145\232\137\178\231\154\132\233\150\131\233\155\187\231\130\184\233\150\139\239\188\140\229\130\183\229\174\179 ", 3272) .. D(s, w) .. _L("\227\128\1307 \231\167\146\229\133\167\230\142\165\232\145\151\230\137\147\228\184\173\239\188\140\230\175\143\230\172\161\229\134\141\229\164\154 50%\239\188\140\230\156\128\229\164\154 +200%", 3273) .. stText(s) end,
}
MOVE.blackflash = "punch"

-- =====================================================================
-- \231\158\172\229\189\177\233\128\163\230\150\172\239\188\154\229\156\168\230\174\173\229\177\141\228\185\139\233\150\147\233\150\131\228\190\134\233\150\131\229\142\187\239\188\140\228\184\128\228\186\186\228\184\128\229\136\128\239\188\140\230\156\128\229\190\140\229\155\158\229\136\176\229\142\159\229\156\176
-- =====================================================================
K.flashstep = {
    cast = function(c)
        local s, sty, p = c.s, c.S, c.p
        if p:getVehicle() then ES.say(p, _L("\229\156\168\232\187\138\232\163\161\231\148\168\228\184\141\228\186\134", 2863), false); return false end
        local z = c.z
        local left = Z.near(c.tx, c.ty, z, s.r * c.rg, s.n)
        if #left == 0 then left = Z.near(c.x, c.y, z, s.r * c.rg, s.n, true) end
        if #left == 0 then ES.say(p, _L("\233\153\132\232\191\145\230\178\146\230\156\137\230\174\173\229\177\141", 3274), false); return false end
        -- \230\175\143\230\172\161\233\131\189\229\142\187\233\155\162\232\135\170\229\183\177\230\156\128\232\191\145\231\154\132\228\184\139\228\184\128\229\128\139
        local path, px, py = {}, c.x, c.y
        while #left > 0 do
            local b, bd = 1, 1e9
            for i, o in ipairs(left) do local d = (o.x - px) ^ 2 + (o.y - py) ^ 2; if d < bd then b, bd = i, d end end
            local o = table.remove(left, b)
            path[#path + 1] = o; px, py = o.x, o.y
        end
        local gap = max(0.055, min(0.10, 1.1 / #path))
        ES.safeFor(gap * #path + 0.8)
        FX.sound("stepcut"); FX.skin(p, sty, gap * #path + 0.5, 1, { inn = 0.03 })
        FX.screen(gap * #path + 0.15, function(P, k) local e = min(1, k * 8) * min(1, (1 - k) * 6); P.gray, P.gr, P.vig, P.keep = 0.55 * e, 3, 0.35 * e, 0 end)
        local lx, ly = c.x, c.y
        ES.every(gap, #path, function(i)
            local o = path[i]
            local zx, zy = o.z:getX(), o.z:getY()
            local a = atan2(zy - ly, zx - lx)
            local x1, y1 = reach(zx, zy, z, a, 0.9)
            if o.z:isDead() then return end
            FX.ghost(lx, ly, z, 0.40, sty.c, 1, x1 - lx - y1 + ly < 0, 0.85, true)
            cutLine(lx, ly, x1, y1, z, 66, 66, sty, 0.30, 20)
            ES.movePlayer(p, x1, y1); p:setTargetAndCurrentDirection(cos(a + pi), sin(a + pi))
            FX.slash(zx, zy, z, a + rnd(-0.9, 0.9), 230, sty, { life = 0.22, flip = i % 2 == 0 }); FX.bits(zx, zy, z, S.blood, { n = 5, sp = 3, vz = 100, up = 66, size = 13, life = 0.5 })
            if i % 2 == 1 then FX.sound("slash", zx, zy, z) end
            FX.kick(cos(a), sin(a), 0.55)
            Z.hurt(o.z, s.dmg * c.w, { src = { x = lx, y = ly }, push = 0.8, down = true, st = s.st, sec = s.stSec, pow = c.w, c = sty.k })
            lx, ly = x1, y1
        end, function()
            if not s.stay then FX.ghost(lx, ly, z, 0.5, sty.c, 1, false, 0.8, true); cutLine(lx, ly, c.x, c.y, z, 66, 66, sty, 0.3, 14); ES.movePlayer(p, c.x, c.y) end
            ES.playMove(p, "sheath", c.dir, sty, c.lv, nil, 2)
            ES.after(0.45, function() FX.sound("sheath") end)
        end)
    end,
    can = function(c) if #Z.near(c.tx, c.ty, c.z, c.s.r * c.rg, 1) == 0 and #Z.near(c.x, c.y, c.z, c.s.r * c.rg, 1, true) == 0 then ES.say(c.p, _L("\233\153\132\232\191\145\230\178\146\230\156\137\230\174\173\229\177\141", 3274), false); return false end end,
    txt = function(s, w) return _L("\229\156\168 ", 3275) .. N(s.r) .. _L(" \230\160\188\229\133\167\231\154\132\230\174\173\229\177\141\228\185\139\233\150\147\233\128\163\231\186\140\233\150\131\231\143\190\239\188\140\230\156\128\229\164\154\230\150\172 ", 3276) .. s.n .. _L(" \229\128\139\239\188\140\230\175\143\229\136\128\229\130\183\229\174\179 ", 3277) .. D(s, w) .. _L("\239\188\140\233\128\148\228\184\173\228\184\141\230\156\131\229\143\151\229\130\183", 3278) .. (s.stay and "" or _L("\239\188\140\230\156\128\229\190\140\229\155\158\229\136\176\229\142\159\229\156\176", 3279)) .. stText(s) end,
}
MOVE.flashstep = "iai"

-- =====================================================================
-- \229\141\135\233\190\141\239\188\154\228\184\128\232\168\152\228\184\138\229\139\190\230\139\179\239\188\140\233\190\141\229\189\177\229\141\183\232\145\151\228\186\186\232\161\157\228\184\138\229\164\169
-- =====================================================================
K.rising = {
    cast = function(c)
        local s, sty = c.s, c.S
        local x, y, z, r = c.x + cos(c.dir) * 0.6, c.y + sin(c.dir) * 0.6, c.z, s.r * c.rg
        FX.sound("rising"); FX.sound("roar")
        FX.pillar(x, y, z, 90 + r * 26, 780, 0.9, sty); FX.wave(x, y, z, r * 1.6, 0.6, 0.9, true)
        FX.ring(x, y, z, 0.2, r * 1.5, 0.5, sty.c, 2, 0.95); FX.ring(x, y, z, 0.2, r * 1.8, 0.6, sty.k, 0, 0.8); FX.shake(9, 0.45); FX.light(x, y, z, sty.c, 8 + r, 0.7)
        FX.decal("crack", x, y, z, r * 0.9, 7, sty.c, rint(4) - 1, true)
        FX.sparks(x, y, z, sty, 14, r)
        if s.dragon ~= false then
            -- \233\190\141\231\185\158\232\145\151\229\133\137\230\159\177\231\155\164\230\151\139\228\184\138\229\142\187
            local P = {}
            local sz = s.size or 105
            local function head(t) local a, u = t * 8.5, t * 1000; local q = (0.9 + t * 0.5) * 90; local sx, sy = at(x, y, z, u); return { sx + cos(a) * q, sy + sin(a) * q * 0.42 } end
            FX.add({ life = 1.15, step = function(o) table.insert(P, 1, o.t); if #P > 60 then P[61] = nil end end, w0 = function(o, k, t)
                local L = {}
                for i = 1, #P do L[i] = head(P[i]) end
                if #L > 2 then FX.dragon(L, sz * 0.62, sty, fade(o, 0.08, 0.35), t, false) end
            end, w1 = function(o, k, t)
                local L = {}
                for i = 1, #P do L[i] = head(P[i]) end
                if #L > 2 then FX.dragon(L, sz * 0.62, sty, fade(o, 0.08, 0.35), t, true) end
            end })
        end
        for _, o in ipairs(Z.near(x, y, z, r)) do Z.hurt(o.z, s.dmg * c.w, { src = { x = x, y = y }, push = 1.4, down = true, up = true, st = s.st, sec = s.stSec, pow = c.w, c = sty.k }) end
        crash(c, x, y, r * 0.8, 6)
    end,
    txt = function(s, w) return _L("\228\184\138\229\139\190\230\139\179\229\184\182\232\181\183\228\184\128\230\162\157\232\161\157\229\164\169\231\154\132", 3280) .. (s.dragon == false and _L("\229\133\137\230\159\177", 3281) or _L("\233\190\141", 3282)) .. _L("\239\188\140\232\186\171\229\137\141 ", 3283) .. N(s.r) .. _L(" \230\160\188\231\154\132\230\174\173\229\177\141\229\133\168\233\131\168\230\137\147\228\184\138\229\164\169\239\188\140\229\130\183\229\174\179 ", 3284) .. D(s, w) .. stText(s) end,
}
MOVE.rising = "upper"

-- =====================================================================
-- \231\162\142\231\169\186\230\139\179\239\188\154\228\184\128\230\139\179\230\137\147\229\156\168\231\169\186\230\176\163\228\184\138\239\188\140\231\169\186\230\176\163\229\131\143\231\142\187\231\146\131\228\184\128\230\168\163\232\163\130\233\150\139
-- =====================================================================
K.crackfist = {
    cast = function(c)
        local s, sty, p = c.s, c.S, c.p
        local r, half = s.r * c.rg, (s.deg or 70) * pi / 360
        local dx, dy = cos(c.dir), sin(c.dir)
        local cx, cy, z = c.x + dx * 1.5, c.y + dy * 1.5, c.z
        FX.sound("aircrack"); FX.kick(dx, dy, 1.5); FX.shake(7, 0.35); FX.impactFrame(0.07, sty.k, 0.8); FX.slow(0.2, 0.14, 0.25)
        FX.screen(0.62, function(P, k) FX.bend(6, cx, cy, z, 74, 2.6 + k * 1.4, k < 0.5 and 0.85 or 0.85 * (1 - (k - 0.5) * 2), 1); P.split = 0.4 * (1 - k) end)
        fist(c.x + dx * 0.3, c.y + dy * 0.3, z, 74, c.dir, 1.6, 190, sty, 0.22, true)
        -- \232\163\130\231\180\139\229\190\158\230\139\179\233\160\173\229\137\141\233\157\162\229\190\128\229\164\150\231\136\172
        FX.add({ life = 0.6, w1 = function(o, k, t)
            local sx, sy = at(cx, cy, z, 74)
            local q = 330 * out(min(1, k * 3)) + 60 * k
            spr(T.crack, sx, sy, q, q * 0.94, 0.3, 1, 1, 1, (1 - k) * 0.95, 0); spr(T.crack, sx, sy, q * 1.25, q * 1.1, 2.2, sty.c[1], sty.c[2], sty.c[3], (1 - k) * 0.8, 1)
            spr(T.glow, sx, sy, q * 1.1, q * 1.1, 0, sty.c[1], sty.c[2], sty.c[3], (1 - k) * 0.5)
        end })
        ES.after(0.16, function()
            FX.sound("shatter"); FX.sound("bigboom")
            for i = 0, 3 do ES.after(i * 0.05, function() local q = 1.5 + i * r * 0.24; FX.wave(c.x + dx * q, c.y + dy * q, z, r * 0.55, 0.4, 0.9, false, 60); FX.bits(c.x + dx * q, c.y + dy * q, z, S.crystal, { n = 8, r = q * 0.35, sp = 5, vz = 160, g = 480, up = 60, size = 20, life = 0.8 }) end) end
            for _, o in ipairs(Z.cone(c.x, c.y, z, c.dir, half, r)) do ES.after(sqrt(o.d) / r * 0.2, function() Z.hurt(o.z, s.dmg * c.w, { src = src(c), push = 7, down = true, up = ZombRand(3) == 0, st = s.st, sec = s.stSec, pow = c.w, c = sty.k }) end) end
            for i = 1, floor(r / 1.7) do ES.after(i * 0.03, function() crash(c, c.x + dx * i * 1.7, c.y + dy * i * 1.7, 1.1 + i * 0.28, 7) end) end
            if ES.phys then local got = {}; for i = 1, floor(r) do local v = ES.phys.carAt(c.x + dx * i, c.y + dy * i, z); if v and not got[v] then got[v] = true; ES.phys.hitCar(v, c.x + dx * i, c.y + dy * i, dx, dy, 5, s.t or c.lv) end end end
        end)
    end,
    txt = function(s, w) return _L("\228\184\128\230\139\179\230\137\147\232\163\130\233\157\162\229\137\141\231\154\132\231\169\186\233\150\147\239\188\140\232\163\130\231\184\171\231\136\134\233\150\139\239\188\140\229\137\141\230\150\185 ", 3285) .. N(s.r) .. _L(" \230\160\188\231\154\132\230\137\135\229\189\162\232\163\161\229\130\183\229\174\179 ", 3286) .. D(s, w) .. _L("\239\188\140\231\137\134\227\128\129\230\177\189\232\187\138\227\128\129\230\174\173\229\177\141\228\184\128\232\181\183\233\163\155\229\135\186\229\142\187", 3287) .. stText(s) end,
}
MOVE.crackfist = "punch"

-- =====================================================================
-- \231\190\189\231\191\188\239\188\154\232\131\140\228\184\138\229\188\181\233\150\139\231\191\133\232\134\128\239\188\140\232\183\159\232\145\151\232\186\171\233\171\148\232\189\137\239\188\140\232\181\176\232\183\175\230\153\130\230\156\131\230\137\135\239\188\140\231\148\168\229\138\155\228\184\128\230\137\135\230\138\138\229\145\168\229\156\141\231\154\132\230\142\128\231\191\187
-- =====================================================================
local WING = { white = 0, bat = 1, light = 2 }
-- \229\156\168 p \232\131\140\228\184\138\231\149\171\228\184\128\229\176\141\231\191\133\232\134\128\227\128\130kind \229\147\170\228\184\128\231\168\174\239\188\140open \229\188\181\233\150\139\229\164\154\229\176\145 0\239\189\1581\239\188\140flap \230\137\135\229\139\149\231\154\132\231\155\184\228\189\141\239\188\140size \229\164\154\233\149\183\239\188\136\230\160\188\239\188\137
local function wings(p, kind, open, flap, size, sty, a, light)
    local x, y, z = p:getX(), p:getY(), p:getZ()
    local cx, cy, cu = ES.bodyPoint(p, 6)
    local d = p:getDirectionAngle() / 57.29578
    local fx, fy = cos(d), sin(d)
    local rx, ry = -fy, fx
    local U = 81                                           -- \232\177\142\231\155\180\230\150\185\229\144\145 1 \230\160\188 = 81 \229\131\143\231\180\160
    local seg = 6
    local base = 0.52 + 0.30 * sin(flap)
    for side = -1, 1, 2 do
        local px, py, pu = cx - fx * 0.10 + rx * side * 0.05, cy - fy * 0.10 + ry * side * 0.05, cu + 14
        local lx, ly, lu, tx, ty, tu                       -- \229\137\141\231\183\163\227\128\129\229\190\140\231\183\163\228\184\138\228\184\128\230\174\181\231\154\132\233\187\158
        for i = 0, seg do
            local q = i / seg
            -- \232\182\138\229\190\128\229\164\150\230\138\152\229\190\151\232\182\138\229\142\178\229\174\179\239\188\140\230\137\135\231\154\132\230\153\130\229\128\153\231\191\133\229\176\150\230\133\162\229\141\138\230\139\141
            local el = base * open + (1 - open) * 1.25 + (0.38 * sin(flap - 0.9) - 0.30) * q * open
            local sw = (0.20 + (1 - open) * 1.1) - 0.10 * sin(flap - 0.6) * q + 0.16 * q
            local step = size / seg * (0.35 + 0.65 * open)
            if i > 0 then
                px = px + (rx * side * cos(el) * cos(sw) - fx * sin(sw) * cos(el)) * step
                py = py + (ry * side * cos(el) * cos(sw) - fy * sin(sw) * cos(el)) * step
                pu = pu + sin(el) * step * U
            end
            -- \231\191\133\232\134\128\231\154\132\229\175\172\239\188\154\229\190\128\228\184\139\227\128\129\229\190\128\229\190\140\229\158\130
            local ch = size * 0.98
            local v0, v1 = -0.36 * ch, 0.64 * ch
            local bx, by, bu = -fx * 0.10, -fy * 0.10, -0.99 * U
            local ax, ay = at(px + bx * v0, py + by * v0, z, pu + bu * v0)
            local ex, ey = at(px + bx * v1, py + by * v1, z, pu + bu * v1)
            if lx then
                local u0, u1 = (i - 1) / seg, q
                local sh = 0.86 + 0.14 * cos(flap + q * 2) * (side * (rx - ry) > 0 and 1 or -1)
                if light then quad(T.wings, lx, ly, ax, ay, ex, ey, tx, ty, sty.c[1], sty.c[2], sty.c[3], a, kind, u0, 0, u1, 1)
                else quad(T.wings, lx, ly, ax, ay, ex, ey, tx, ty, sh * (0.55 + sty.k[1] * 0.45), sh * (0.55 + sty.k[2] * 0.45), sh * (0.55 + sty.k[3] * 0.45), a, kind, u0, 0, u1, 1) end
            end
            lx, ly, tx, ty = ax, ay, ex, ey
        end
    end
end
FX.wings = wings
local wingOn = nil                                         -- \229\144\140\230\153\130\229\143\170\230\156\137\228\184\128\229\176\141
K.wings = {
    cast = function(c)
        local s, sty, p = c.s, c.S, c.p
        local sec = s.sec * c.tm
        local kind = WING[s.look or "white"]
        if wingOn then FX.stop(wingOn, 0.2) end
        ES.addBuff(s.id, sec, s.stats, c.w, s.name)
        FX.sound("wings"); FX.skin(p, sty, sec, 0.62, { inn = 0.3, out = 0.8, wave = 4 })
        FX.ring(c.x, c.y, c.z, 0.3, 4, 0.6, sty.c, 0, 0.9); FX.pillar(c.x, c.y, c.z, 80, 600, 0.9, sty, { follow = p })
        local size = (s.size or 1.65)
        local ph, sp, boost = 0, 2.4, 0
        local lx, ly = c.x, c.y
        local function draw(o, light)
            local d = p:getDirectionAngle() / 57.29578
            local front = cos(d) + sin(d) > 0.12                                -- \233\157\162\230\156\157\233\143\161\233\160\173\239\188\154\231\191\133\232\134\128\229\156\168\232\186\171\229\190\140\239\188\155\232\131\140\229\176\141\233\143\161\233\160\173\239\188\154\231\191\133\232\134\128\232\147\139\229\156\168\232\186\171\228\184\138
            local open = o.t < 0.55 and out(o.t / 0.55) * 1.06 or 1
            local a = fade(o, 0.12, 0.5)
            if kind == 2 then if light then wings(p, kind, open, ph, size, sty, a, true); wings(p, kind, open, ph, size * 0.96, { c = sty.k }, a * 0.5, true) end
            elseif light then wings(p, kind, open, ph, size, sty, a * 0.34, true) else wings(p, kind, open, ph, size, kind == 1 and { k = { sty.c[1] * 0.55, sty.c[2] * 0.55, sty.c[3] * 0.6 } } or sty, a, false) end
            return front
        end
        local function facing() local d = p:getDirectionAngle() / 57.29578; return cos(d) + sin(d) > 0.12 end
        wingOn = FX.add({ life = sec, step = function(o, dt)
            local x, y = p:getX(), p:getY()
            local mv = sqrt((x - lx) ^ 2 + (y - ly) ^ 2) / max(0.001, dt)
            lx, ly = x, y
            boost = max(0, boost - dt * 1.6)
            local want = 2.2 + min(6, mv * 1.4) + boost * 13
            sp = sp + (want - sp) * min(1, dt * 5)
            ph = ph + sp * dt
            if ZombRand(100) < 7 then
                local a = p:getDirectionAngle() / 57.29578 + pi / 2 * (ZombRand(2) * 2 - 1)
                if kind == 0 then FX.p(col({ tex = T.petal, f = rint(8) - 1, x = x + cos(a) * 0.7, y = y + sin(a) * 0.7, z = p:getZ(), up = rnd(70, 130), vx = rnd(-0.3, 0.3), vy = rnd(-0.3, 0.3), vz = -34, life = 2, s0 = 16, s1 = 14, rot = rnd(0, TAU), vr = rnd(-2, 2), a = 0.9, add = false }, { 0.95, 0.96, 1 }))
                else FX.bits(x + cos(a) * 0.7, y + sin(a) * 0.7, p:getZ(), sty, { n = 1, sp = 0.2, vz = -20, up = 100, size = 15, life = 1.1 }) end
            end
            if p:isDead() then o.dead = true end
        end, g0 = function(o) if facing() then draw(o, false) end end, g1 = function(o) if facing() then draw(o, true) end end, w0 = function(o) if not facing() then draw(o, false) end end, w1 = function(o) if not facing() then draw(o, true) end end })
        -- \230\175\143\233\154\148\229\185\190\231\167\146\231\148\168\229\138\155\230\137\135\228\184\128\228\184\139
        local nf = 1.2
        ES.during(sec, function(dt, t)
            if t < nf then return p:isDead() end
            nf = t + (s.gap or 3)
            local x, y, z = p:getX(), p:getY(), p:getZ()
            local l = Z.near(x, y, z, (s.r or 4) * c.rg, nil, true)
            if #l == 0 then nf = t + 0.4; return end
            boost = 1
            FX.sound("wingbeat"); FX.wave(x, y, z, (s.r or 4) * 1.2, 0.5, 0.7, true); FX.ring(x, y, z, 0.4, (s.r or 4) * 1.1, 0.5, sty.c, 0, 0.8); FX.shake(3, 0.25)
            for i = 0, 9 do local a = i * TAU / 10; FX.mist(x + cos(a) * 1.4, y + sin(a) * 1.4, z, { 0.75, 0.72, 0.66 }, 130, 0.8, 0.35, 8) end
            ES.dent(c, x, y, (s.r or 4) * 0.8, 0.45)
            for _, o in ipairs(l) do Z.hurt(o.z, (s.dmg or 1) * c.w, { src = { x = x, y = y }, push = 3.2, down = true, st = s.st, sec = s.stSec, pow = c.w, c = sty.k }) end
        end)
    end,
    txt = function(s, w) return N(s.sec) .. _L(" \231\167\146\229\133\167\232\131\140\229\190\140\229\188\181\233\150\139", 3288) .. (s.look == "bat" and _L("\233\173\148\231\191\188", 3289) or s.look == "light" and _L("\229\133\137\229\136\131\228\185\139\231\191\188", 3290) or _L("\231\190\189\231\191\188", 3291)) .. _L("\239\188\154", 916) .. ES.statText(s.stats, w) .. _L("\227\128\130\230\174\173\229\177\141\233\157\160\232\191\145\230\153\130\231\148\168\229\138\155\228\184\128\230\137\135\239\188\140", 3292) .. N(s.r or 4) .. _L(" \230\160\188\229\133\167\229\130\183\229\174\179 ", 2818) .. D(s, w) .. _L(" \228\184\166\230\142\128\231\191\187", 3293) .. stText(s) end,
}
MOVE.wings = "float"

-- =====================================================================
-- \230\179\149\231\155\184\239\188\154\232\131\140\229\190\140\229\141\135\232\181\183\229\185\190\229\177\164\230\168\147\233\171\152\231\154\132\229\174\136\232\173\183\231\165\158\239\188\140\230\155\191\228\189\160\230\143\174\229\138\141
-- =====================================================================
K.avatar = {
    cast = function(c)
        local s, sty, p = c.s, c.S, c.p
        local sec, r = s.sec * c.tm, s.r * c.rg
        local H = s.size or 560
        FX.sound("avatar"); FX.sound("roar"); FX.shake(8, 0.7); FX.flash(sty.k, 0.25, 0.5)
        ES.addBuff(s.id, sec, s.stats or { guard = 0.4 }, c.w, s.name)
        FX.skin(p, sty, sec, 0.8, { inn = 0.4, out = 0.8, wave = 3 }); FX.grade(sty, min(sec, 3), 0.7, 0.4, 1.2)
        FX.circle(c.x, c.y, c.z, 4.2, 2.6, sty, { follow = p, spin = 0.7 })
        for i = 0, 3 do ES.after(i * 0.15, function() FX.ring(p:getX(), p:getY(), c.z, 0.4, 5 + i, 0.8, i % 2 == 0 and sty.c or sty.k, i % 3, 0.8) end) end
        local fr, swing, dirX = 5, nil, 1
        local function body(o, k, t, light)
            local z = p:getZ()
            local sx, sy = at(p:getX(), p:getY(), z, 0)
            local rise = out(min(1, t / 0.7))
            local a = fade(o, 0.5, 0.7)
            local w, h = H * 0.867, H
            local by = sy - 34 + (1 - rise) * 120
            local dx = -dirX * 30
            local breath = 1 + 0.012 * sin(t * 2.2)
            local f0 = floor(fr)
            local q = fr - f0
            local f1 = min(5, f0 + 1)
            if light then
                local L = min(1, 1.5 / (sty.c[1] + sty.c[2] + sty.c[3]))
                spr(T.glow, sx + dx, by - h * 0.55, w * 1.5, h * 1.3, 0, sty.c[1], sty.c[2], sty.c[3], 0.20 * a * L)
                spr(T.guard, sx + dx, by, w * dirX * breath, h * breath, 0, sty.c[1], sty.c[2], sty.c[3], 0.46 * a * (1 - q) * L, f0, 0.97); spr(T.guard, sx + dx, by, w * dirX * breath, h * breath, 0, sty.c[1], sty.c[2], sty.c[3], 0.46 * a * q * L, f1, 0.97)
                for i = 0, 5 do local f = floor(t * 24 + i * 7) % 32; spr(T.flame, sx + dx + (i - 2.5) * w * 0.13, by - 26, w * 0.26, h * (0.26 + 0.04 * sin(t * 5 + i)), 0, sty.c[1], sty.c[2], sty.c[3], 0.34 * a, f, 0.95) end
            else
                spr(T.guard, sx + dx, by, w * dirX * breath, h * breath, 0, 0.30 + sty.c[1] * 0.5, 0.30 + sty.c[2] * 0.5, 0.30 + sty.c[3] * 0.5, 0.52 * a * (1 - q), f0, 0.97); spr(T.guard, sx + dx, by, w * dirX * breath, h * breath, 0, 0.30 + sty.c[1] * 0.5, 0.30 + sty.c[2] * 0.5, 0.30 + sty.c[3] * 0.5, 0.52 * a * q, f1, 0.97)
            end
        end
        FX.add({ life = sec, step = function(o, dt)
            if swing then
                swing.t = swing.t + dt
                local t = swing.t
                fr = t < 0.22 and 5 * (1 - t / 0.22) or t < 0.34 and 0.2 * (t - 0.22) / 0.12 or t < 0.50 and 0.2 + 3.8 * ((t - 0.34) / 0.16) or t < 0.85 and 4 or min(5, 4 + (t - 0.85) / 0.25)
                if t > 1.1 then swing = nil; fr = 5 end
            end
            if p:isDead() then o.dead = true end
        end, w0 = function(o, k, t) body(o, k, t, false) end, w1 = function(o, k, t) body(o, k, t, true) end })
        local nd = 0.8
        ES.during(sec, function(dt, t)
            if t < nd then return p:isDead() end
            local x, y, z = p:getX(), p:getY(), p:getZ()
            local l = Z.near(x, y, z, r, 1, true)
            if #l == 0 then nd = t + 0.25; return end
            nd = t + (s.gap or 1.5)
            local o = l[1]
            local a = atan2(o.y - y, o.x - x)
            dirX = (cos(a) - sin(a)) > 0 and -1 or 1                              -- \229\138\141\229\190\128\229\147\170\233\130\138\229\138\136
            swing = { t = 0 }
            FX.sound("whoosh")
            ES.after(0.44, function()
                local q = min(r * 0.62, sqrt(o.d))
                local hx, hy = x + cos(a) * q, y + sin(a) * q
                FX.slash(hx, hy, z, a, 620, sty, { life = 0.35, flip = dirX < 0 }); FX.sound("slam", hx, hy, z); FX.sound("sever")
                FX.shake(9, 0.4); FX.kick(cos(a), sin(a), 1.2); FX.wave(hx, hy, z, r * 0.8, 0.5, 0.9, true); FX.decal("crack", hx, hy, z, 2.4, 6, sty.c, rint(4) - 1, true); FX.sparks(hx, hy, z, sty, 10, 2.5)
                FX.sceneHit(hx, hy, z, 3, sty, c.lv)
                for _, q2 in ipairs(Z.cone(x, y, z, a, 1.05, r)) do Z.hurt(q2.z, s.dmg * c.w, { src = { x = x, y = y }, push = 4, down = true, st = s.st, sec = s.stSec, pow = c.w, c = sty.k }) end
                crash(c, hx, hy, 2.2, 7)
            end)
        end)
    end,
    txt = function(s, w) return _L("\232\131\140\229\190\140\229\141\135\232\181\183\229\141\129\229\185\190\231\177\179\233\171\152\231\154\132\229\174\136\232\173\183\231\165\158 ", 3294) .. N(s.sec) .. _L(" \231\167\146\239\188\140\232\183\159\232\145\151\228\189\160\232\181\176\239\188\140\230\175\143 ", 3295) .. N(s.gap or 1.5) .. _L(" \231\167\146\230\156\157\230\156\128\232\191\145\231\154\132\230\174\173\229\177\141\229\138\136\228\184\139\229\183\168\229\138\141\239\188\140", 3296) .. N(s.r) .. _L(" \230\160\188\231\154\132\230\137\135\229\189\162\232\163\161\229\130\183\229\174\179 ", 3286) .. D(s, w) .. _L("\227\128\130\230\156\159\233\150\147", 3297) .. ES.statText(s.stats or { guard = 0.4 }, w) .. stText(s) end,
}
MOVE.avatar = "awaken"

-- =====================================================================
-- \229\133\131\231\180\160\230\136\176\231\148\178\239\188\154\231\162\142\231\137\135\231\185\158\232\145\151\232\186\171\233\171\148\232\189\137\239\188\140\232\135\170\229\139\149\233\163\155\229\135\186\229\142\187\230\137\147\228\186\186\239\188\140\230\153\130\233\150\147\229\136\176\228\186\134\229\133\168\233\131\168\231\130\184\233\150\139
-- =====================================================================
K.armor = {
    cast = function(c)
        local s, sty, p = c.s, c.S, c.p
        local sec, n = s.sec * c.tm, s.n or 12
        local tx = T[sty.spike or "crystal"] or T.crystal
        local tint = sty.solid or sty.c
        FX.sound("armor"); FX.skin(p, sty, sec, 0.85, { inn = 0.2, out = 0.3 })
        ES.addBuff(s.id, sec, s.stats, c.w, s.name)
        local sh = {}
        for i = 1, n do sh[i] = { a = i * TAU / n, u = 26 + (i * 37 % 92), r = 0.62 + (i % 3) * 0.10, sp = 1.5 + (i % 4) * 0.22, f = rint(8) - 1, back = 0, s = rnd(0.85, 1.2) } end
        local function draw(o, k, t, front, light)
            local x, y, z = p:getX(), p:getY(), p:getZ()
            local a0 = fade(o, 0.2, 0.05)
            local come = out(min(1, t / 0.4))
            for i = 1, n do
                local q = sh[i]
                if q.back <= 0 then
                    local a = q.a + t * q.sp
                    local r = q.r + (1 - come) * 2.4
                    local dx, dy = cos(a) * r, sin(a) * r
                    if (dx + dy > 0) == front then
                        local sx, sy = at(x + dx, y + dy, z, q.u + 5 * sin(t * 3 + i))
                        local w = 34 * q.s
                        if light then spr(T.glow, sx, sy, w * 1.7, w * 1.7, 0, sty.c[1], sty.c[2], sty.c[3], 0.5 * a0) else spr(tx, sx, sy, w, w * 1.9, sin(t * 1.3 + i * 2) * 0.5 + (i % 2) * pi, tint[1], tint[2], tint[3], a0, q.f, 0.62) end
                    end
                end
            end
        end
        FX.add({ life = sec, step = function(o, dt) for i = 1, n do if sh[i].back > 0 then sh[i].back = sh[i].back - dt end end; if p:isDead() then o.dead = true end end,
            g0 = function(o, k, t) draw(o, k, t, false, false) end, g1 = function(o, k, t) draw(o, k, t, false, true) end, w0 = function(o, k, t) draw(o, k, t, true, false) end, w1 = function(o, k, t) draw(o, k, t, true, true) end })
        local nd = 0.5
        ES.during(sec, function(dt, t)
            if t < nd then return p:isDead() end
            nd = t + (s.gap or 0.35)
            local x, y, z = p:getX(), p:getY(), p:getZ()
            local l = Z.near(x, y, z, (s.r or 7) * c.rg, nil, true)
            if #l == 0 then return end
            local o = l[rint(#l)]
            local q = nil
            for i = 1, n do if sh[i].back <= 0 then q = sh[i]; break end end
            if not q then return end
            q.back = 1.6
            local a = q.a + t * q.sp
            local d2 = { s = { dmg = s.dmg, st = s.st, stSec = s.stSec, name = s.name, sty = s.sty, kind = "proj", t = s.t }, p = p, S = sty, w = c.w, rg = c.rg, tm = c.tm, x = x, y = y, z = z, tx = o.x, ty = o.y, dir = atan2(o.y - y, o.x - x), auto = true, lv = c.lv }
            local fx0, fy0 = x + cos(a) * q.r, y + sin(a) * q.r
            local dd = max(0.4, sqrt((o.x - fx0) ^ 2 + (o.y - fy0) ^ 2))
            local life = dd / 17
            FX.sound(sty.s[1], x, y, z)
            FX.add({ life = life, w0 = function(e, k2) local gx, gy = o.z:getX(), o.z:getY(); local px, py = fx0 + (gx - fx0) * k2, fy0 + (gy - fy0) * k2; local sx, sy = at(px, py, z, q.u + (62 - q.u) * k2); spr(tx, sx, sy, 34, 66, sang(gx - fx0, gy - fy0) + pi / 2, tint[1], tint[2], tint[3], 1, q.f, 0.5) end,
                w1 = function(e, k2) local gx, gy = o.z:getX(), o.z:getY(); local px, py = fx0 + (gx - fx0) * k2, fy0 + (gy - fy0) * k2; local sx, sy = at(px, py, z, q.u + (62 - q.u) * k2); local bx, by = at(fx0 + (gx - fx0) * max(0, k2 - 0.35), fy0 + (gy - fy0) * max(0, k2 - 0.35), z, q.u); band(T.glow, bx, by, sx, sy, 24, sty.c[1], sty.c[2], sty.c[3], 0.8) end,
                done = function() if o.z:isDead() then return end; local gx, gy = o.z:getX(), o.z:getY(); FX.burst(gx, gy, z, 62, 120, sty.k, 0.2); FX.bits(gx, gy, z, sty, { n = 6, sp = 3, vz = 130, up = 60, size = 15, life = 0.5 }); Z.hurt(o.z, s.dmg * c.w, { src = { x = x, y = y }, push = 1.4, st = s.st, sec = s.stSec, pow = c.w, c = sty.k }) end })
        end, function()
            if p:isDead() then return end
            local x, y, z = p:getX(), p:getY(), p:getZ()
            FX.sound("shatter"); FX.sound(sty.s[2], x, y, z); FX.shake(7, 0.35); FX.wave(x, y, z, 5, 0.5, 0.9, true); FX.ring(x, y, z, 0.3, 4.6, 0.45, sty.c, 1, 0.9)
            for i = 1, n do local a = i * TAU / n; FX.p(col({ tex = tx, f = sh[i].f, x = x + cos(a) * 0.6, y = y + sin(a) * 0.6, z = z, up = sh[i].u, vx = cos(a) * rnd(5, 9), vy = sin(a) * rnd(5, 9), vz = rnd(60, 190), g = 460, life = 0.75, s0 = 42, s1 = 34, h = 1.8, rot = rnd(0, TAU), vr = rnd(-14, 14), a = 1, add = false }, tint)) end
            area(c, x, y, 4.2 * c.rg, s.dmg * 1.6, { push = 3.5, down = true }); crash(c, x, y, 2.4, 5)
        end)
    end,
    txt = function(s, w) return (s.n or 12) .. _L(" \229\161\138\231\162\142\231\137\135\231\185\158\232\145\151\232\186\171\233\171\148\232\189\137 ", 3298) .. N(s.sec) .. _L(" \231\167\146\239\188\154", 2988) .. ES.statText(s.stats, w) .. _L("\239\188\140\228\184\166\232\135\170\229\139\149\229\176\132\229\144\145 ", 3299) .. N(s.r or 7) .. _L(" \230\160\188\229\133\167\231\154\132\230\174\173\229\177\141\239\188\140\230\175\143\229\161\138\229\130\183\229\174\179 ", 3300) .. D(s, w) .. _L("\239\188\140\231\181\144\230\157\159\230\153\130\229\133\168\233\131\168\231\130\184\233\150\139", 3301) .. stText(s) end,
}
MOVE.armor = "power"
