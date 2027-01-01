-- =====================================================================
--  \232\182\133\232\131\189\229\138\155 \194\183 \231\172\172\228\184\137\230\137\185\229\139\149\228\189\156\239\188\136\228\184\139\239\188\137\239\188\154\231\169\186\233\150\147\233\128\163\230\137\147\227\128\129\229\138\141\230\178\179\227\128\129\229\133\131\230\176\163\229\189\136\227\128\129\229\155\158\230\151\139\230\173\166\229\153\168\227\128\129\232\182\133\233\155\187\231\163\129\231\130\174\227\128\129\231\169\191\229\136\186\227\128\129\230\178\153\231\128\145\232\145\172\227\128\129\230\181\174\230\184\184\231\130\174\227\128\129\229\176\142\229\189\136\233\155\168
--  Project Zomboid B42 -- \229\150\174\230\169\159\227\128\129\232\129\175\230\169\159\233\131\189\232\131\189\231\148\168
-- =====================================================================
local ES = Esper
if not ES or not ES.wonder or not ES.wonder.cutLine then return end
local FX, Z, K, W = ES.fx, ES.z, ES.kinds, ES.wonder
local T, S = FX.T, FX.S
local floor, sin, cos, sqrt, abs, max, min, atan2, pi = math.floor, math.sin, math.cos, math.sqrt, math.abs, math.max, math.min, math.atan2, math.pi
local TAU = pi * 2
local rnd, rint = FX.rnd, FX.rint
local at, spr, flat, band, col, fade, cycle, film, flow, quad = FX.at, FX.spr, FX.flat, FX.band, FX.col, FX.fade, FX.cycle, FX.film, FX.flow, FX.quad
local N, D = ES.txtN, ES.txtD
local area, crash, impact, sang = ES.area, ES.crash, ES.impact, ES.sang
local cutLine, fist, reach = W.cutLine, W.fist, W.reach
local function src(c) return { x = c.p:getX(), y = c.p:getY() } end
local function stText(s) return s.st and _L("\239\188\140\233\153\132\229\184\182", 2791) .. (Z.StName[s.st] or s.st) .. (s.stSec and " " .. s.stSec .. _L(" \231\167\146", 2757) or "") or "" end
local function ease(k) k = max(0, min(1, k)); return k * k * (3 - 2 * k) end
local function out(k) k = 1 - max(0, min(1, k)); return 1 - k * k * k end
local MOVE, KEEP = ES.MOVE, ES.KEEP

-- =====================================================================
-- \231\169\186\233\150\147\233\128\163\230\137\147\239\188\154\229\156\168\230\175\143\229\143\170\230\174\173\229\177\141\232\186\171\233\130\138\233\150\139\228\184\128\230\137\135\229\176\143\233\150\128\239\188\140\233\150\128\232\163\161\228\188\184\229\135\186\228\184\128\233\154\187\229\164\167\230\139\179\233\160\173
-- =====================================================================
K.gatefist = {
    cast = function(c)
        local s, sty = c.s, c.S
        local x, y, z, r = c.tx, c.ty, c.z, s.r * c.rg
        local l = Z.near(x, y, z, r, s.n or 14)
        if #l == 0 then ES.say(c.p, _L("\233\130\163\232\163\161\230\178\146\230\156\137\230\174\173\229\177\141", 3328), false); return false end
        local waves = s.waves or 2
        FX.sound("portal"); FX.portal(c.x + cos(c.dir) * 0.9, c.y + sin(c.dir) * 0.9, z, 150, 0.4 + waves * 0.34, sty, 74)
        for w = 1, waves do for i, o in ipairs(l) do ES.after((w - 1) * 0.34 + i * 0.022, function()
            if o.z:isDead() then return end
            local zx, zy = o.z:getX(), o.z:getY()
            local a = rnd(0, TAU)
            local px, py = zx - cos(a) * 1.35, zy - sin(a) * 1.35
            FX.portal(px, py, z, 116, 0.40, sty, 74)
            ES.after(0.10, function()
                fist(px, py, z, 74, a, 1.15, w == waves and 270 or 200, sty, 0.24, true)
                ES.after(0.07, function()
                    if o.z:isDead() then return end
                    FX.burst(zx, zy, z, 72, 104, sty.c, 0.16); FX.wave(zx, zy, z, 1.4, 0.3, 0.6, false, 72)
                    if i % 2 == 0 then FX.sound("impact", zx, zy, z) end
                    Z.hurt(o.z, s.dmg * c.w, { src = { x = px, y = py }, push = w == waves and 4 or 0.6, down = w == waves, st = s.st, sec = s.stSec, pow = c.w, c = sty.k })
                    if w == waves and c.lv >= 7 and i % 3 == 0 then crash(c, zx + cos(a) * 1.5, zy + sin(a) * 1.5, 1.0, 5) end
                end)
            end)
        end) end end
        ES.after(waves * 0.34 + 0.1, function() FX.shake(6, 0.3) end)
    end,
    can = function(c) if #Z.near(c.tx, c.ty, c.z, c.s.r * c.rg, 1) == 0 then ES.say(c.p, _L("\233\130\163\232\163\161\230\178\146\230\156\137\230\174\173\229\177\141", 3328), false); return false end end,
    txt = function(s, w) return _L("\228\184\128\230\139\179\230\137\147\233\128\178\229\130\179\233\128\129\233\150\128\239\188\140", 3341) .. N(s.r) .. _L(" \230\160\188\229\133\167\230\156\128\229\164\154 ", 2960) .. (s.n or 14) .. _L(" \233\154\187\230\174\173\229\177\141\232\186\171\233\130\138\229\144\140\230\153\130\228\188\184\229\135\186\229\183\168\229\164\167\231\154\132\230\139\179\233\160\173\239\188\140\233\128\163\230\137\147 ", 3342) .. (s.waves or 2) .. _L(" \232\188\170\239\188\140\230\175\143\230\139\179\229\130\183\229\174\179 ", 3343) .. D(s, w) .. _L("\239\188\140\230\156\128\229\190\140\228\184\128\230\139\179\230\137\147\233\163\155", 3344) .. stText(s) end,
}
MOVE.gatefist = "punch"

-- =====================================================================
-- \229\138\141\230\178\179\239\188\154\229\185\190\229\141\129\230\138\138\229\138\141\230\142\146\230\136\144\228\184\128\230\162\157\233\190\141\239\188\140\232\183\159\232\145\151\230\140\135\230\143\174\231\154\132\230\137\139\230\184\184\232\181\176
-- =====================================================================
K.swordriver = {
    cast = function(c)
        local s, sty, p = c.s, c.S, c.p
        local sec, n = s.sec * c.tm, s.n or 64
        local z = c.z
        FX.sound("swordriver"); FX.sound("swords")
        local hx, hy = c.x + cos(c.dir) * 0.8, c.y + sin(c.dir) * 0.8
        local a = c.dir
        local path, dist = { { x = hx, y = hy, u = 70, d = 0 } }, 0
        local J = {}
        for i = 1, n do J[i] = { q = rnd(-0.34, 0.34), u = rnd(-26, 26), r = rnd(-0.12, 0.12), s = rnd(0.85, 1.25), p = rnd(0, 6) } end
        local spd, gap = 12.5, 0.17
        local tx, ty = c.tx, c.ty
        local nd = 0
        local obj = FX.add({ life = sec + 0.7, step = function(o, dt)
            local t = o.t
            if t < sec then tx, ty = ES.aimAt(p, 22) end
            local want = atan2(ty - hy, tx - hx) + sin(t * 5.5) * 0.55
            local d = want - a
            while d > pi do d = d - TAU end
            while d < -pi do d = d + TAU end
            a = a + max(-1, min(1, d)) * min(1, dt * 9.5)
            hx, hy = hx + cos(a) * spd * dt, hy + sin(a) * spd * dt
            dist = dist + spd * dt
            table.insert(path, 1, { x = hx, y = hy, u = 72 + 34 * sin(t * 4.2), d = dist })
            while #path > 4 and dist - path[#path].d > n * gap + 1 do path[#path] = nil end
        end })
        -- \230\178\191\232\145\151\232\181\176\233\129\142\231\154\132\232\183\175\230\140\137\232\183\157\233\155\162\229\143\150\228\189\141\231\189\174
        local function where(d)
            local q = dist - d
            for i = 2, #path do local b = path[i]; if b.d <= q then local e = path[i - 1]; local k = (q - b.d) / max(0.001, e.d - b.d); return b.x + (e.x - b.x) * k, b.y + (e.y - b.y) * k, b.u + (e.u - b.u) * k, atan2(e.y - b.y, e.x - b.x) end end
        end
        local function draw(o, light)
            local v = fade(o, 0.1, 0.6)
            local t = o.t
            for i = n, 1, -1 do
                local x, y, u, b = where(i * gap)
                if x then
                    local j = J[i]
                    local wob = j.q + 0.10 * sin(t * 6 + j.p)
                    local sx, sy = at(x - sin(b) * wob, y + cos(b) * wob, z, u + j.u)
                    local ro = sang(cos(b), sin(b)) + j.r
                    local w, h = 36 * j.s, 112 * j.s
                    if light then band(T.glow, sx - cos(ro) * h * 0.9, sy - sin(ro) * h * 0.9, sx, sy, 20 * j.s, sty.c[1], sty.c[2], sty.c[3], 0.50 * v); spr(T.arms, sx, sy, w, h, ro + pi / 2, sty.c[1], sty.c[2], sty.c[3], 0.40 * v, i % 7 == 0 and 7 or 0) else spr(T.arms, sx, sy, w, h, ro + pi / 2, 0.55 + sty.k[1] * 0.45, 0.55 + sty.k[2] * 0.45, 0.55 + sty.k[3] * 0.45, v, i % 7 == 0 and 7 or 0) end
                end
            end
        end
        obj.w0 = function(o) draw(o, false) end
        obj.w1 = function(o) draw(o, true); local sx, sy = at(hx, hy, z, 72); spr(T.glow, sx, sy, 190, 190, 0, sty.c[1], sty.c[2], sty.c[3], 0.6 * fade(o, 0.1, 0.6)); spr(T.flare, sx, sy, 150, 150, o.t * 5, sty.k[1], sty.k[2], sty.k[3], 0.7 * fade(o, 0.1, 0.6)) end
        local ns = 0.3
        ES.during(sec, function(dt, t)
            p:faceLocationF(tx, ty)
            if t >= ns then ns = t + 0.42; FX.sound("slash", hx, hy, z) end
            if t < nd then return p:isDead() end
            nd = t + 0.12
            local got = {}
            for i = 1, floor(n * gap / 0.9) do
                local x, y = where(i * 0.9)
                if x then for _, o in ipairs(Z.near(x, y, z, 0.95)) do if not got[o.z] then
                    got[o.z] = true
                    if ZombRand(3) == 0 then FX.slash(o.x, o.y, z, rnd(0, TAU), 130, sty, { life = 0.16, flip = ZombRand(2) == 0 }); FX.bits(o.x, o.y, z, S.blood, { n = 2, sp = 2, vz = 80, up = 60, size = 12, life = 0.45 }) end
                    Z.hurt(o.z, s.dps * 0.12 * c.w, { src = { x = x - cos(a), y = y - sin(a) }, dot = true, st = s.st, sec = s.stSec, pow = c.w, c = sty.k })
                end end end
            end
            if c.lv >= 7 and ZombRand(3) == 0 then crash(c, hx, hy, 0.9, 3) end
            return p:isDead()
        end, function() if not p:isDead() then FX.sound("swords") end end)
    end,
    txt = function(s, w) return (s.n or 64) .. _L(" \230\138\138\233\163\155\229\138\141\230\142\146\230\136\144\228\184\128\230\162\157\233\149\183\233\190\141\239\188\140\232\183\159\232\145\151\233\188\160\230\168\153\230\184\184\232\181\176 ", 3345) .. N(s.sec) .. _L(" \231\167\146\239\188\140\231\162\176\229\136\176\231\154\132\230\174\173\229\177\141\230\175\143\231\167\146\229\143\151\229\136\176 ", 3346) .. D(s, w, "dps") .. _L(" \229\130\183\229\174\179", 2875) .. stText(s) end,
}
MOVE.swordriver = "conduct"
KEEP.swordriver = true

-- =====================================================================
-- \229\133\131\230\176\163\229\189\136\239\188\154\232\136\137\232\181\183\233\155\153\230\137\139\239\188\140\229\155\155\233\157\162\229\133\171\230\150\185\231\154\132\229\133\137\232\129\154\229\136\176\233\160\173\233\160\130\239\188\140\232\182\138\232\129\154\232\182\138\229\164\167\239\188\140\231\132\182\229\190\140\231\160\184\233\129\142\229\142\187
-- =====================================================================
K.spiritbomb = {
    cast = function(c)
        local s, sty, p = c.s, c.S, c.p
        local z, r = c.z, s.r * c.rg
        local ch = s.charge or 1.5
        local big = s.size or 250
        ES.safeFor(ch + 0.8)
        FX.sound("spiritcharge"); FX.skin(p, sty, ch + 0.5, 1, { inn = 0.2 }); FX.grade(sty, ch + 0.8, 0.7, 0.4, 0.6)
        local throw = nil
        local up0 = 190
        local function ball(sx, sy, q, t, light)
            if light then
                spr(T.glow, sx, sy, q * 2.7, q * 2.7, 0, sty.c[1], sty.c[2], sty.c[3], 0.80); spr(T.glow, sx, sy, q * 1.25, q * 1.25, 0, sty.k[1], sty.k[2], sty.k[3], 1)
                spr(T.swirl, sx, sy, q * 1.25, q * 1.25, -t * 5, sty.c[1], sty.c[2], sty.c[3], 0.9, 0); spr(T.swirl, sx, sy, q * 0.95, q * 0.95, t * 7, sty.k[1], sty.k[2], sty.k[3], 0.7, 1); spr(T.dome, sx, sy, q * 1.12, q * 1.12, t, sty.c[1], sty.c[2], sty.c[3], 0.8, 0)
                for i = 0, 2 do spr(T.arc, sx, sy, q * 1.5, q * 0.6, t * 3 + i * 1.05 + floor(t * 20), sty.k[1], sty.k[2], sty.k[3], 0.6, (floor(t * 24) + i * 3) % 8) end
            else spr(T.dome, sx, sy, q * 1.06, q * 1.06, 0, sty.c[1] * 0.6, sty.c[2] * 0.6, sty.c[3] * 0.6, 0.55, 0) end
        end
        -- \232\129\154\230\187\191\228\187\165\229\190\140\229\156\168\233\160\173\233\160\130\229\129\156\228\184\128\228\184\139\239\188\140\231\155\180\229\136\176\231\156\159\231\154\132\230\137\148\229\135\186\229\142\187\239\188\140\228\184\173\233\150\147\228\184\141\232\131\189\230\150\183
        FX.add({ life = ch + 0.18, w0 = function(o, k, t) k = min(1, t / ch); local sx, sy = at(p:getX(), p:getY(), z, up0 + big * 0.42 * k); ball(sx, sy, big * (0.12 + 0.88 * ease(k)), t, false) end,
            w1 = function(o, k, t) k = min(1, t / ch); local sx, sy = at(p:getX(), p:getY(), z, up0 + big * 0.42 * k); ball(sx, sy, big * (0.12 + 0.88 * ease(k)), t, true); if t > 0.3 then FX.bend(5, p:getX(), p:getY(), z, up0 + big * 0.50 * k, 0.5 + big * 0.0062 * k, 0.75 * k, 1) end end })
        local nx = 0
        ES.during(ch, function(dt, t)
            local x, y = p:getX(), p:getY()
            while nx <= t do
                nx = nx + 0.018
                local a, d = rnd(0, TAU), rnd(3.5, 8)
                local fx, fy = x + cos(a) * d, y + sin(a) * d
                local life = rnd(0.45, 0.75)
                FX.p(col({ tex = T.bits, f = 56, x = fx, y = fy, z = z, up = rnd(0, 60), x0 = fx, y0 = fy, home = p, vz = (up0 + big * 0.35) / life, life = life, s0 = rnd(14, 26), s1 = 8, a = 1 }, ZombRand(3) == 0 and sty.k or sty.c))
            end
            FX.shake(0.6 + t * 1.4, 0.12)
            return p:isDead()
        end, function()
            if p:isDead() then return end
            local tx, ty, dir, dist = ES.aimAt(p, s.range * c.rg)
            ES.playMove(p, "raise2", dir, sty, c.lv, nil, 1.9)
            FX.sound("spiritthrow"); FX.kick(cos(dir), sin(dir), 1.3)
            local x0, y0 = p:getX(), p:getY()
            local fly = 0.34 + dist * 0.016
            ES.after(0.16, function()
                FX.add({ life = fly, w0 = function(o, k, t) local q = k * k * (0.4 + 0.6 * k); local sx, sy = at(x0 + (tx - x0) * q, y0 + (ty - y0) * q, z, (up0 + big * 0.42) * (1 - q) + 40); ball(sx, sy, big, t, false) end,
                    w1 = function(o, k, t) local q = k * k * (0.4 + 0.6 * k); local sx, sy = at(x0 + (tx - x0) * q, y0 + (ty - y0) * q, z, (up0 + big * 0.42) * (1 - q) + 40); ball(sx, sy, big, t, true); local q2 = max(0, q - 0.14); local bx, by = at(x0 + (tx - x0) * q2, y0 + (ty - y0) * q2, z, (up0 + big * 0.42) * (1 - q2) + 40); band(T.glow, bx, by, sx, sy, big * 0.9, sty.c[1], sty.c[2], sty.c[3], 0.6) end,
                    done = function()
                        FX.sound("nuke"); FX.sound("bigboom", tx, ty, z); FX.shake(20, 1.1); FX.flash(sty.k, 0.85, 0.6); FX.slow(0.2, 0.22, 0.5); FX.impactFrame(0.08, sty.k, 1); FX.sceneHit(tx, ty, z, r, sty, c.lv)
                        FX.screen(0.9, function(P, k) FX.bend(3, tx, ty, z, 40, 1.2 * (1 - k), 0.35 * (1 - k), 1) end)
                        for i = 0, 3 do ES.after(i * 0.09, function() FX.wave(tx, ty, z, r * (1.4 + i * 0.3), 0.8, 1, true); FX.ring(tx, ty, z, 0.4, r * (1.1 + i * 0.28), 0.8, i % 2 == 0 and sty.c or sty.k, i % 3, 0.95) end) end
                        -- \229\141\138\231\144\131\229\189\162\231\154\132\231\136\134\229\133\137\230\133\162\230\133\162\230\188\178\233\150\139
                        FX.add({ life = 1.0, w1 = function(o, k, t) local sx, sy = at(tx, ty, z, 0); local q = r * 128 * out(k * 1.5); local a = (1 - k) ^ 1.3; spr(T.glow, sx, sy - q * 0.12, q * 1.5, q * 1.2, 0, sty.c[1], sty.c[2], sty.c[3], 0.9 * a); spr(T.dome, sx, sy - q * 0.10, q, q * 0.78, 0, sty.c[1], sty.c[2], sty.c[3], a, 0); spr(T.glow, sx, sy - q * 0.1, q * 0.8, q * 0.64, 0, sty.k[1], sty.k[2], sty.k[3], a) end, g1 = function(o, k) flat(T.glow, tx, ty, z, r * 1.2, 0, sty.k[1], sty.k[2], sty.k[3], (1 - k)) end })
                        FX.sparks(tx, ty, z, sty, 24, r); FX.decal("scorch", tx, ty, z, r * 0.8, 18, { 1, 1, 1 }, rint(2) - 1, false); FX.pillar(tx, ty, z, 140 + r * 20, 900, 0.9, sty)
                        for _, o in ipairs(Z.near(tx, ty, z, r)) do local d = sqrt(o.d) / r; ES.after(d * 0.18, function() Z.hurt(o.z, s.dmg * c.w * (1.2 - 0.5 * d), { src = { x = tx, y = ty }, push = 6, down = true, up = ZombRand(2) == 0, st = s.st, sec = s.stSec, pow = c.w, c = sty.k }) end) end
                        crash(c, tx, ty, r * 0.85, 8)
                        if ES.phys then ES.phys.cars(tx, ty, z, r, 5, 1, s.t or c.lv) end
                    end })
            end)
        end)
    end,
    txt = function(s, w) return _L("\232\136\137\232\181\183\233\155\153\230\137\139\232\129\154\230\176\163 ", 3347) .. N(s.charge or 1.5) .. _L(" \231\167\146\239\188\140\233\160\173\233\160\130\231\154\132\229\133\137\231\144\131\232\182\138\228\190\134\232\182\138\229\164\167\239\188\140\231\132\182\229\190\140\231\160\184\229\144\145\233\188\160\230\168\153\232\153\149\239\188\140", 3348) .. N(s.r) .. _L(" \230\160\188\229\133\167\229\130\183\229\174\179 ", 2818) .. D(s, w) .. _L("\239\188\140\232\129\154\230\176\163\230\153\130\228\184\141\230\156\131\229\143\151\229\130\183", 3349) .. stText(s) end,
}
MOVE.spiritbomb = "raise2"

-- =====================================================================
-- \229\155\158\230\151\139\230\173\166\229\153\168\239\188\154\233\140\152\229\173\144\227\128\129\231\155\190\231\137\140\227\128\129\233\163\155\232\188\170\239\188\140\230\137\147\229\174\140\228\184\128\229\156\136\232\135\170\229\183\177\233\163\155\229\155\158\230\137\139\232\163\161
-- =====================================================================
local TH = { hammer = 0, shield = 1, chakram = 2, boomerang = 3 }
local THN = { hammer = _L("\230\136\176\233\140\152", 3350), shield = _L("\229\156\147\231\155\190", 3351), chakram = _L("\233\163\155\232\188\170", 3352), boomerang = _L("\229\155\158\230\151\139\233\143\162", 3353) }
K.boomerang = {
    cast = function(c)
        local s, sty, p = c.s, c.S, c.p
        local z = c.z
        local f = TH[s.look or "chakram"]
        local size = s.size or 92
        local x, y, u = c.hx or c.x, c.hy or c.y, c.hup or 70
        local left, hits, once = s.n or 5, 0, {}
        local vx, vy = cos(c.dir), sin(c.dir)
        local tgt, home = nil, false
        local spd = 19
        FX.sound(s.look == "shield" and "shieldthrow" or "boomerang")
        local function nextOne()
            local best, bd = nil, 1e9
            for _, o in ipairs(Z.near(x, y, z, hits == 0 and s.range * c.rg or 8 * c.rg)) do if not once[o.z] and not Z.wall(x, y, o.x, o.y, z) then
                local d = o.d
                if hits == 0 then local a = atan2(o.y - y, o.x - x) - c.dir; while a > pi do a = a - TAU end; while a < -pi do a = a + TAU end; d = d * (1 + abs(a) * 3) end
                if d < bd then best, bd = o.z, d end
            end end
            return best
        end
        tgt = nextOne()
        local far = 0
        local nt = 0
        FX.add({ life = 7, step = function(o, dt)
            local gx, gy, gu
            if home then gx, gy, gu = ES.palm(p) elseif tgt and not tgt:isDead() then gx, gy, gu = tgt:getX(), tgt:getY(), 66 end
            if gx then
                local d = sqrt((gx - x) ^ 2 + (gy - y) ^ 2)
                local tx, ty = (gx - x) / max(0.01, d), (gy - y) / max(0.01, d)
                local turn = min(1, dt * (home and 14 or 11))
                vx, vy = vx + (tx - vx) * turn, vy + (ty - vy) * turn
                local l = sqrt(vx * vx + vy * vy); vx, vy = vx / l, vy / l
                u = u + (gu - u) * min(1, dt * 8)
                if d < max(0.45, spd * dt * 1.1) then
                    if home then
                        o.dead = true
                        FX.sound("catch"); FX.burst(gx, gy, z, gu, 130, sty.k, 0.18); FX.kick(vx, vy, 0.5)
                        return
                    end
                    once[tgt] = true; hits = hits + 1; left = left - 1
                    FX.sound(s.look == "hammer" and "hammerhit" or "ricochet", gx, gy, z)
                    FX.burst(gx, gy, z, 66, 170, sty.k, 0.2); FX.bits(gx, gy, z, sty, { n = 6, sp = 3.5, vz = 120, g = 400, up = 60, size = 15, life = 0.5 }); FX.kick(vx, vy, 0.45)
                    if s.look == "hammer" then FX.strike(gx, gy, z, sty, 0.7, hits % 2 == 0); area(c, gx, gy, 1.5, s.dmg * 0.5, { push = 1.5, down = true }); if c.lv >= 6 then crash(c, gx, gy, 1.1, 4) end end
                    Z.hurt(tgt, s.dmg * c.w, { src = { x = x - vx, y = y - vy }, push = 2.4, down = true, st = s.st, sec = s.stSec, pow = c.w, c = sty.k })
                    if left <= 0 then home = true; tgt = nil else tgt = nextOne(); if not tgt then home = true end end
                end
            else
                far = far + spd * dt
                if tgt then tgt = nextOne() end
                if far > (hits == 0 and s.range * c.rg * 0.8 or 1.5) then home = true; tgt = nil end
                if not home and Z.wall(x, y, x + vx * 0.6, y + vy * 0.6, z) then home = true; FX.sound("ricochet", x, y, z); FX.burst(x, y, z, u, 110, sty.k, 0.15); if c.lv >= 6 then crash(c, x + vx * 0.8, y + vy * 0.8, 1.0, 4) end end
            end
            x, y = x + vx * spd * dt, y + vy * spd * dt
            nt = nt + dt
            if nt > 0.35 then nt = 0; FX.sound("spinwhoosh", x, y, z) end
            o.tr = o.tr or {}
            table.insert(o.tr, 1, { x, y, u })
            o.tr[14] = nil
            if p:isDead() then o.dead = true end
        end, w0 = function(o, k, t)
            local sx, sy = at(x, y, z, u)
            local sq = f == 1 and 0.62 or f == 2 and 0.66 or 1
            spr(T.thrown, sx, sy, size, size * sq, f == 1 and 0 or t * (f == 0 and 19 or 26), 0.60 + sty.k[1] * 0.4, 0.60 + sty.k[2] * 0.4, 0.60 + sty.k[3] * 0.4, 1, f)
        end, w1 = function(o, k, t)
            local sx, sy = at(x, y, z, u)
            local tr = o.tr or {}
            for i = 1, #tr - 1 do local a, b = tr[i], tr[i + 1]; local ax, ay = at(a[1], a[2], z, a[3]); local bx, by = at(b[1], b[2], z, b[3]); band(T.glow, ax, ay, bx, by, size * 0.62 * (1 - i / 15), sty.c[1], sty.c[2], sty.c[3], 0.55 * (1 - i / 14)) end
            spr(T.glow, sx, sy, size * 1.9, size * 1.9, 0, sty.c[1], sty.c[2], sty.c[3], 0.55); spr(T.swirl, sx, sy, size * 1.3, size * 1.0, -t * 20, sty.k[1], sty.k[2], sty.k[3], 0.7, 0)
            if sty.elec then spr(T.arc, sx, sy, size * 2.3, size, t * 21, sty.k[1], sty.k[2], sty.k[3], 0.9, floor(t * 28) % 8) end
        end })
    end,
    txt = function(s, w) return _L("\230\137\148\229\135\186", 5892) .. THN[s.look or "chakram"] .. _L("\239\188\140\229\156\168\230\174\173\229\177\141\228\185\139\233\150\147\228\190\134\229\155\158\229\189\136 ", 3354) .. (s.n or 5) .. _L(" \230\172\161\229\134\141\233\163\155\229\155\158\230\137\139\232\163\161\239\188\140\230\175\143\230\172\161\229\130\183\229\174\179 ", 3355) .. D(s, w) .. (s.look == "hammer" and _L("\239\188\140\231\160\184\228\184\173\230\153\130\229\188\149\228\184\139\229\164\169\233\155\183", 3356) or "") .. stText(s) end,
}
MOVE.boomerang = "throw"

-- =====================================================================
-- \232\182\133\233\155\187\231\163\129\231\130\174\239\188\154\231\161\172\229\185\163\229\189\136\232\181\183\228\190\134\239\188\140\232\144\189\229\136\176\230\140\135\229\176\150\231\154\132\228\184\128\231\158\172\233\150\147\229\176\132\229\135\186\229\142\187
-- =====================================================================
K.railgun = {
    cast = function(c)
        local s, sty, p = c.s, c.S, c.p
        local z = c.z
        local wait = 0.36
        local hx, hy, hu = c.hx or c.x, c.hy or c.y, c.hup or 74
        FX.sound("coinflip")
        FX.add({ life = wait, w0 = function(o, k, t) local sx, sy = at(hx, hy, z, hu + 90 * 4 * k * (1 - k)); spr(T.bits, sx, sy, 30, 30 * max(0.15, abs(cos(t * 26))), 0, 1, 0.86, 0.45, 1, 8) end, w1 = function(o, k, t) local sx, sy = at(hx, hy, z, hu + 90 * 4 * k * (1 - k)); spr(T.flare, sx, sy, 70, 70, t * 9, sty.k[1], sty.k[2], sty.k[3], 0.8); local x2, y2 = at(hx, hy, z, hu); spr(T.arc, x2, y2, 120 * k, 60 * k, t * 23, sty.c[1], sty.c[2], sty.c[3], k, floor(t * 30) % 8); spr(T.glow, x2, y2, 130 * k, 130 * k, 0, sty.c[1], sty.c[2], sty.c[3], 0.8 * k) end })
        ES.after(wait, function()
            if p:isDead() then return end
            local tx, ty, dir = ES.aimAt(p, 30)
            hx, hy, hu = ES.palm(p, dir)
            local dx, dy = cos(dir), sin(dir)
            local R = s.range * c.rg
            local x0, y0 = p:getX(), p:getY()
            local ex, ey = x0 + dx * R, y0 + dy * R
            if c.lv < 6 then for i = 1, floor(R) do if Z.wall(x0, y0, x0 + dx * i, y0 + dy * i, z) then ex, ey = x0 + dx * i, y0 + dy * i; break end end end
            local L = sqrt((ex - x0) ^ 2 + (ey - y0) ^ 2)
            local wd = s.width or 90
            FX.sound("railgun"); FX.sound("thunder"); FX.shake(15, 0.6); FX.flash(sty.k, 0.7, 0.25); FX.impactFrame(0.07, sty.k, 1); FX.slow(0.15, 0.12, 0.3); FX.kick(-dx, -dy, 2.2); FX.smear(dx, dy, 0.25, 1); FX.streak(0.6, 1, 0.02, 0.5)
            FX.flare(hx, hy, z, hu, 110, sty, 0.5)
            FX.add({ life = 0.62, w1 = function(o, k, t)
                local e = (1 - k) ^ 1.4
                local ax, ay = at(hx, hy, z, hu)
                local bx, by = at(ex, ey, z, hu)
                flow(T.beam, ax, ay, bx, by, wd * 3.0 * e, sty.c[1], sty.c[2], sty.c[3], 0.8 * e, 0, t, 14); flow(T.beam, ax, ay, bx, by, wd * 1.5 * e, sty.c[1], sty.c[2], sty.c[3], e, 1, t, 18); flow(T.beamcore, ax, ay, bx, by, wd * 1.1 * e, 1, 1, 1, e, 0, t, 18)
                -- \231\185\158\232\145\151\229\189\136\233\129\147\231\154\132\228\184\128\229\156\136\229\156\136\230\176\163\230\181\170
                for i = 1, floor(L / 1.5) do local q = i * 1.5 / L; local g = min(1, max(0, t * 7 - q * 1.2)); if g > 0 then local sx, sy = ax + (bx - ax) * q, ay + (by - ay) * q; local w = wd * (0.7 + 2.4 * g); spr(T.rings, sx, sy, w * 0.42, w, sang(dx, dy), sty.k[1], sty.k[2], sty.k[3], (1 - g) * 0.95, i % 3) end end
                for i = 0, 3 do local q = ((i * 0.27 + floor(t * 25) * 0.19) % 1); local sx, sy = ax + (bx - ax) * q, ay + (by - ay) * q; spr(T.arc, sx, sy, wd * 4, wd * 1.4, sang(dx, dy) + rnd(-0.3, 0.3), sty.c[1], sty.c[2], sty.c[3], e, (floor(t * 30) + i * 2) % 8) end
            end, g1 = function(o, k) for i = 1, floor(L / 0.9) do flat(T.glow, x0 + dx * i * 0.9, y0 + dy * i * 0.9, z, 0.9, 0, sty.c[1], sty.c[2], sty.c[3], 0.7 * (1 - k)) end end })
            -- \229\156\176\228\184\138\231\135\146\231\180\133\231\154\132\228\184\128\233\129\147\230\186\157
            FX.add({ life = 5, g0 = function(o, k) for i = 1, floor(L / 1.0) do flat(T.scorch, x0 + dx * i, y0 + dy * i, z, 0.75, i, 1, 1, 1, 0.75 * fade(o, 0.1, 1.5), i % 2) end end, g1 = function(o, k) local v = (1 - k) ^ 2; for i = 1, floor(L / 0.7) do flat(T.glow, x0 + dx * i * 0.7, y0 + dy * i * 0.7, z, 0.42, 0, 1, 0.42, 0.10, 0.75 * v) end end })
            for _, o in ipairs(Z.line(x0, y0, ex, ey, z, 0.7 + wd / 160)) do Z.hurt(o.z, s.dmg * c.w, { src = { x = o.x - dx, y = o.y - dy }, push = 6, down = true, st = s.st, sec = s.stSec, pow = c.w, c = sty.k }) end
            local got = {}
            for i = 1, floor(L / 1.3) do ES.after(i * 0.012, function()
                local qx, qy = x0 + dx * i * 1.3, y0 + dy * i * 1.3
                crash(c, qx, qy, 1.2, 8)
                local v = ES.phys and ES.phys.carAt(qx, qy, z)
                if v and not got[v] then got[v] = true; ES.phys.hitCar(v, qx, qy, dx, dy, 6, s.t or c.lv); FX.boom(qx, qy, z, 1.4, S.fire, {}) end
            end) end
            -- \229\190\140\229\157\144\229\138\155\239\188\154\228\186\186\229\190\128\229\190\140\230\187\145
            local bx, by = reach(x0, y0, z, dir + pi, 0.75)
            ES.during(0.16, function(_, _, k) local q = out(k); ES.movePlayer(p, x0 + (bx - x0) * q, y0 + (by - y0) * q); if ZombRand(2) == 0 then FX.mist(p:getX(), p:getY(), z, { 0.7, 0.66, 0.6 }, 80, 0.5, 0.4, 4) end end)
        end)
    end,
    txt = function(s, w) return _L("\229\189\136\232\181\183\228\184\128\230\158\154\231\161\172\229\185\163\239\188\140\231\148\168\233\155\187\231\163\129\229\138\155\228\187\165\229\185\190\229\128\141\233\159\179\233\128\159\229\176\132\229\135\186\229\142\187\239\188\140\232\178\171\231\169\191 ", 3357) .. N(s.range) .. _L(" \230\160\188\229\133\167\231\154\132\228\184\128\229\136\135\239\188\140\229\130\183\229\174\179 ", 3358) .. D(s, w) .. _L("\239\188\140\229\156\176\228\184\138\231\149\153\228\184\139\228\184\128\233\129\147\231\135\146\231\180\133\231\154\132\230\186\157", 3359) .. stText(s) end,
}
MOVE.railgun = "gun"

-- =====================================================================
-- \231\169\191\229\136\186\239\188\154\230\175\143\229\143\170\230\174\173\229\177\141\232\133\179\228\184\139\233\131\189\229\136\186\229\135\186\229\185\190\230\160\185\233\149\183\230\167\141\239\188\140\230\138\138\229\174\131\230\140\145\229\136\176\229\141\138\231\169\186
-- =====================================================================
K.impale = {
    cast = function(c)
        local s, sty = c.s, c.S
        local x, y, z, r = c.tx, c.ty, c.z, s.r * c.rg
        local l = Z.near(x, y, z, r, s.n or 26)
        FX.sound("impale"); FX.circle(x, y, z, r, 1.3, sty, { spin = 0.8 }); FX.shake(5, 0.5)
        FX.add({ life = 1.6, g0 = function(o, k) flat(T.splat, x, y, z, r * 0.9, 1, sty.c[1] * 0.5, sty.c[2] * 0.5, sty.c[3] * 0.5, 0.65 * fade(o, 0.2, 0.6), 1) end })
        local tint = sty.solid or { 0.45 + sty.c[1] * 0.55, 0.45 + sty.c[2] * 0.55, 0.45 + sty.c[3] * 0.55 }
        local function spear(px, py, h, lean, hold, delay)
            ES.after(delay, function()
                FX.add({ life = hold, w0 = function(o, k, t)
                    local sx, sy = at(px, py, z, 0)
                    local g = t < 0.07 and t / 0.07 or 1
                    local dn = o.life - t < 0.18 and (o.life - t) / 0.18 or 1
                    spr(T.arms, sx, sy + 26, h * 0.40, h * 1.06 * g * dn, lean, tint[1], tint[2], tint[3], 1, 2, 1)
                end, w1 = function(o, k, t)
                    local sx, sy = at(px, py, z, 0)
                    local g = t < 0.07 and t / 0.07 or 1
                    spr(T.arms, sx, sy + 26, h * 0.40, h * 1.06 * g, lean, sty.c[1], sty.c[2], sty.c[3], 0.45 * (1 - k), 2, 1); if t < 0.16 then spr(T.glow, sx, sy - h * 0.4, 90, h * 1.6, 0, sty.k[1], sty.k[2], sty.k[3], (1 - t / 0.16) * 0.9) end
                end })
                FX.bits(px, py, z, sty, { n = 3, sp = 2, vz = 180, g = 420, up = 6, size = 15, life = 0.5 })
            end)
        end
        for i, o in ipairs(l) do
            local d = 0.10 + sqrt(o.d) / r * 0.35
            for j = 1, 3 do spear(o.x + rnd(-0.32, 0.32), o.y + rnd(-0.32, 0.32), rnd(170, 250), (j - 2) * 0.26 + rnd(-0.06, 0.06), 1.0 + rnd(0, 0.2), d + j * 0.03) end
            ES.after(d + 0.05, function()
                if o.z:isDead() then return end
                if i % 3 == 1 then FX.sound("impalehit", o.x, o.y, z) end
                FX.bits(o.x, o.y, z, S.blood, { n = 7, sp = 2, vz = 230, g = 460, up = 50, size = 14, life = 0.8 }); FX.burst(o.x, o.y, z, 60, 120, sty.k, 0.18)
                Z.hurt(o.z, s.dmg * c.w, { src = { x = o.x + rnd(-0.1, 0.1), y = o.y + rnd(-0.1, 0.1) }, push = 0.4, down = true, up = true, st = s.st, sec = s.stSec, pow = c.w, c = sty.k })
            end)
        end
        -- \230\178\146\230\156\137\230\174\173\229\177\141\231\154\132\229\156\176\230\150\185\228\185\159\229\134\146\229\185\190\230\160\185\239\188\140\231\156\139\232\145\151\230\137\141\230\152\175\228\184\128\231\137\135\230\167\141\230\158\151
        for i = 1, 10 do local a, d = rnd(0, TAU), r * sqrt(rnd(0.1, 1)); spear(x + cos(a) * d, y + sin(a) * d, rnd(120, 200), rnd(-0.3, 0.3), 0.9, 0.12 + d / r * 0.35) end
        crash(c, x, y, r * 0.6, 4)
    end,
    txt = function(s, w) return _L("\233\188\160\230\168\153\229\145\168\229\156\141 ", 3266) .. N(s.r) .. _L(" \230\160\188\229\133\167\239\188\140\230\175\143\229\143\170\230\174\173\229\177\141\232\133\179\228\184\139\233\131\189\229\136\186\229\135\186\233\149\183\230\167\141\230\138\138\229\174\131\230\140\145\232\181\183\228\190\134\239\188\140\229\130\183\229\174\179 ", 3360) .. D(s, w) .. stText(s) end,
}
MOVE.impale = "lift"

-- =====================================================================
-- \230\178\153\231\128\145\232\145\172\239\188\154\230\138\138\230\174\173\229\177\141\228\184\128\233\154\187\229\143\170\232\163\185\232\181\183\228\190\134\232\136\137\229\136\176\229\141\138\231\169\186\239\188\140\230\137\139\228\184\128\230\143\161\239\188\140\229\133\168\233\131\168\230\141\143\231\162\142
-- =====================================================================
K.sandcoffin = {
    cast = function(c)
        local s, sty, p = c.s, c.S, c.p
        local x, y, z, r = c.tx, c.ty, c.z, s.r * c.rg
        local l = Z.near(x, y, z, r, s.n or 10)
        if #l == 0 then ES.say(p, _L("\233\130\163\232\163\161\230\178\146\230\156\137\230\174\173\229\177\141", 3328), false); return false end
        local hold = s.sec or 1.6
        local tint = sty.solid or sty.mist or { 0.4 + sty.c[1] * 0.5, 0.4 + sty.c[2] * 0.5, 0.4 + sty.c[3] * 0.5 }
        FX.sound("sandcoffin")
        for i, o in ipairs(l) do
            Z.hold(o.z, hold + 0.6, 0)
            local ph = rnd(0, 6)
            FX.add({ life = hold, step = function(e, dt)
                e.n = (e.n or 0) + dt
                if e.n > 0.04 then e.n = 0; local a = rnd(0, TAU); local fx, fy = o.x + cos(a) * rnd(0.6, 1.6), o.y + sin(a) * rnd(0.6, 1.6); FX.p(col({ tex = T.mist, f = rint(4) - 1, x = fx, y = fy, z = z, up = rnd(0, 40), x0 = fx, y0 = fy, home = o.z, vz = rnd(40, 160), life = 0.35, s0 = 60, s1 = 30, rot = rnd(0, TAU), a = 0.6, add = false }, tint)) end
            end, w0 = function(e, k, t)
                local g = min(1, t / 0.55)
                local lift = 58 * ease((t - 0.5) / 0.5) + 4 * sin(t * 4 + ph)
                local sx, sy = at(o.z:getX(), o.z:getY(), z, lift)
                local q = t > hold - 0.14 and max(0.2, 1 - (t - hold + 0.14) / 0.14 * 0.7) or 1
                local jig = t > hold - 0.4 and rnd(-2.5, 2.5) or 0
                spr(T.dark, sx, sy + lift + 4, 90, 46, 0, 0, 0, 0, 0.5, 0)
                spr(T.cocoon, sx + jig, sy + 12, 92 * q, 172 * g * q, 0, tint[1], tint[2], tint[3], min(1, t / 0.15), 0, 1)
                for j = 0, 2 do local a = t * 3.2 + j * 2.1 + ph; spr(T.mist, sx + cos(a) * 46, sy - 70 + sin(a) * 16 + j * 24, 90, 54, a, tint[1], tint[2], tint[3], 0.55, j) end
            end, w1 = function(e, k, t) local sx, sy = at(o.z:getX(), o.z:getY(), z, 58 * ease((t - 0.5) / 0.5)); spr(T.glow, sx, sy - 74, 150, 230, 0, sty.c[1], sty.c[2], sty.c[3], 0.28 + 0.4 * k * k) end,
            done = function()
                if o.z:isDead() then return end
                local zx, zy = o.z:getX(), o.z:getY()
                FX.burst(zx, zy, z, 120, 210, sty.k, 0.22); FX.wave(zx, zy, z, 1.7, 0.35, 0.7, false, 110)
                for _ = 1, 9 do local a = rnd(0, TAU); FX.p(col({ tex = T.mist, f = rint(4) - 1, x = zx, y = zy, z = z, up = 110, vx = cos(a) * rnd(0.5, 2.6), vy = sin(a) * rnd(0.5, 2.6), vz = rnd(-60, 120), g = 260, life = 0.9, s0 = 70, s1 = 130, rot = a, a = 0.8, add = false }, tint)) end
                FX.bits(zx, zy, z, S.blood, { n = 12, sp = 3, vz = 60, g = 420, up = 110, size = 15, life = 0.8 })
                Z.free(o.z); Z.hurt(o.z, s.dmg * c.w, { src = { x = zx, y = zy + 0.1 }, down = true, st = s.st, sec = s.stSec, pow = c.w, c = sty.k })
            end })
        end
        ES.after(hold - 0.12, function()
            if p:isDead() then return end
            ES.playMove(p, "clench", p:getDirectionAngle() / 57.29578, sty, c.lv, nil, 2.2)
            FX.sound("crush"); FX.shake(8, 0.35); FX.slow(0.4, 0.08, 0.2)
        end)
    end,
    can = function(c) if #Z.near(c.tx, c.ty, c.z, c.s.r * c.rg, 1) == 0 then ES.say(c.p, _L("\233\130\163\232\163\161\230\178\146\230\156\137\230\174\173\229\177\141", 3328), false); return false end end,
    txt = function(s, w) return _L("\230\138\138 ", 5891) .. N(s.r) .. _L(" \230\160\188\229\133\167\230\156\128\229\164\154 ", 2960) .. (s.n or 10) .. _L(" \233\154\187\230\174\173\229\177\141\232\163\185\232\181\183\228\190\134\232\136\137\229\136\176\229\141\138\231\169\186\239\188\140", 3361) .. N(s.sec or 1.6) .. _L(" \231\167\146\229\190\140\230\143\161\230\139\179\230\141\143\231\162\142\239\188\140\229\130\183\229\174\179 ", 3362) .. D(s, w) .. stText(s) end,
}
MOVE.sandcoffin = "lift"

-- =====================================================================
-- \230\181\174\230\184\184\231\130\174\239\188\154\229\185\190\230\158\182\229\176\143\233\163\155\232\161\140\229\153\168\232\183\159\229\156\168\232\130\169\232\134\128\230\151\129\233\130\138\239\188\140\232\135\170\229\139\149\231\158\132\230\186\150\233\150\139\231\129\171
-- =====================================================================
K.funnels = {
    cast = function(c)
        local s, sty, p = c.s, c.S, c.p
        local sec, n = s.sec * c.tm, s.n or 6
        local r = s.r * c.rg
        local U = {}
        FX.sound("funnels")
        for i = 1, n do U[i] = { x = c.x, y = c.y, u = 70, vx = 0, vy = 0, a = rnd(0, TAU), next = 0.6 + i * (s.gap or 0.7) / n, fl = 0 } end
        local function drawAll(o, light, front)
            local z = p:getZ()
            local v = fade(o, 0.1, 0.35)
            for i = 1, n do
                local q = U[i]
                if (q.x + q.y >= p:getX() + p:getY()) == front then
                    local sx, sy = at(q.x, q.y, z, q.u)
                    local f = (floor((q.a - pi / 4) / (pi / 4) + 0.5) + 800) % 8                      -- \229\133\171\229\128\139\230\150\185\229\144\145\231\154\132\229\156\150\239\188\1540 \232\153\159\230\156\157\231\149\171\233\157\162\230\173\163\228\184\139\230\150\185
                    if light then
                        spr(T.glow, sx, sy, 62, 62, 0, sty.c[1], sty.c[2], sty.c[3], 0.55 * v)
                        local bx, by = at(q.x - cos(q.a) * 0.42, q.y - sin(q.a) * 0.42, z, q.u)
                        band(T.glow, sx, sy, bx, by, 18, sty.k[1], sty.k[2], sty.k[3], 0.8 * v)
                        if q.fl > 0 then local gx, gy = at(q.x + cos(q.a) * 0.3, q.y + sin(q.a) * 0.3, z, q.u); spr(T.flare, gx, gy, 130 * q.fl, 130 * q.fl, q.fl * 5, sty.k[1], sty.k[2], sty.k[3], q.fl) end
                    else spr(T.drone, sx, sy, 58, 58, 0, 0.62 + sty.c[1] * 0.3, 0.64 + sty.c[2] * 0.3, 0.70 + sty.c[3] * 0.3, v, f) end
                end
            end
        end
        FX.add({ life = sec, step = function(o, dt)
            local x, y, z = p:getX(), p:getY(), p:getZ()
            local d = p:getDirectionAngle() / 57.29578
            for i = 1, n do
                local q = U[i]
                -- \230\175\143\230\158\182\229\174\136\232\145\151\232\135\170\229\183\177\231\154\132\228\189\141\231\189\174\239\188\140\232\183\159\233\129\142\229\142\187\231\154\132\230\153\130\229\128\153\230\133\162\229\141\138\230\139\141
                local b = d + pi + (i - (n + 1) / 2) * (2.5 / n)
                local rr = 0.95 + (i % 2) * 0.35
                local tx, ty = x + cos(b) * rr, y + sin(b) * rr
                if o.life - o.t < 0.4 then q.u = q.u + dt * 900 else q.u = q.u + ((92 + (i % 3) * 20 + 7 * sin(o.t * 2.6 + i * 1.7)) - q.u) * min(1, dt * 4) end
                q.vx, q.vy = q.vx + ((tx - q.x) * 46 - q.vx * 9) * dt, q.vy + ((ty - q.y) * 46 - q.vy * 9) * dt
                q.x, q.y = q.x + q.vx * dt, q.y + q.vy * dt
                q.fl = max(0, q.fl - dt * 7)
                if q.tgt and q.tgt:isDead() then q.tgt = nil end
                local want = q.tgt and atan2(q.tgt:getY() - q.y, q.tgt:getX() - q.x) or d
                local e = want - q.a
                while e > pi do e = e - TAU end
                while e < -pi do e = e + TAU end
                q.a = q.a + e * min(1, dt * 11)
            end
            if p:isDead() then o.dead = true end
        end, w0 = function(o) drawAll(o, false, false); drawAll(o, false, true) end, w1 = function(o) drawAll(o, true, false); drawAll(o, true, true) end })
        ES.during(sec - 0.4, function(dt, t)
            local x, y, z = p:getX(), p:getY(), p:getZ()
            local l = nil
            for i = 1, n do
                local q = U[i]
                if t >= q.next then
                    l = l or Z.near(x, y, z, r, nil, true)
                    local best = nil
                    for _ = 1, 4 do if #l > 0 then local o = l[rint(#l)]; if not o.z:isDead() and not Z.wall(x, y, o.x, o.y, z) then best = o; break end end end
                    if best then
                        q.next = t + (s.gap or 0.7) * rnd(0.85, 1.15); q.tgt = best.z
                        ES.after(0.12, function()
                            if best.z:isDead() then return end
                            q.fl = 1
                            local zx, zy = best.z:getX(), best.z:getY()
                            local ax, ay, au = q.x + cos(q.a) * 0.3, q.y + sin(q.a) * 0.3, q.u
                            FX.sound("funnelshot", q.x, q.y, z)
                            FX.add({ life = 0.20, w1 = function(o, k, t2) local e = 1 - k; local x1, y1 = at(ax, ay, z, au); local x2, y2 = at(zx, zy, z, 62); band(T.glow, x1, y1, x2, y2, 30 * e, sty.c[1], sty.c[2], sty.c[3], 0.9 * e); flow(T.beamcore, x1, y1, x2, y2, 13 * e, sty.k[1], sty.k[2], sty.k[3], e, 0, t2, 10) end })
                            FX.burst(zx, zy, z, 62, 105, sty.k, 0.16); FX.bits(zx, zy, z, sty, { n = 4, sp = 3, vz = 110, g = 380, up = 60, size = 13, life = 0.4 })
                            Z.hurt(best.z, s.dmg * c.w, { src = { x = ax, y = ay }, push = 0.5, st = s.st, sec = s.stSec, pow = c.w, c = sty.k })
                        end)
                    else q.next = t + 0.3; q.tgt = nil end
                end
            end
            return p:isDead()
        end)
    end,
    txt = function(s, w) return (s.n or 6) .. _L(" \230\158\182\230\181\174\230\184\184\231\130\174\232\183\159\232\145\151\228\189\160\233\163\155 ", 3363) .. N(s.sec) .. _L(" \231\167\146\239\188\140\232\135\170\229\139\149\229\176\132\230\147\138 ", 3364) .. N(s.r) .. _L(" \230\160\188\229\133\167\231\154\132\230\174\173\229\177\141\239\188\140\230\175\143\230\158\182\230\175\143 ", 3365) .. N(s.gap or 0.7) .. _L(" \231\167\146\228\184\128\231\153\188\239\188\140\229\130\183\229\174\179 ", 3366) .. D(s, w) .. stText(s) end,
}
MOVE.funnels = "raise1"

-- =====================================================================
-- \229\176\142\229\189\136\233\155\168\239\188\154\229\190\158\232\131\140\229\190\140\232\161\157\229\164\169\232\128\140\232\181\183\239\188\140\230\139\150\232\145\151\231\153\189\231\133\153\229\156\168\231\169\186\228\184\173\230\149\163\233\150\139\239\188\140\229\134\141\229\144\132\230\137\190\229\144\132\231\154\132\231\155\174\230\168\153
-- =====================================================================
K.missiles = {
    cast = function(c)
        local s, sty, p = c.s, c.S, c.p
        local z, n = c.z, s.n or 14
        local r = s.r * c.rg
        local tx, ty = c.tx, c.ty
        FX.sound("missiles")
        ES.every(s.gap or 0.055, n, function(i)
            if p:isDead() then return true end
            local x0, y0 = p:getX(), p:getY()
            local gx, gy, gz
            local l = Z.near(tx, ty, z, r)
            if #l > 0 and ZombRand(5) > 0 then local o = l[(i - 1) % #l + 1]; gz = o.z; gx, gy = o.x, o.y else local a, d = rnd(0, TAU), r * sqrt(rnd(0, 1)); gx, gy = tx + cos(a) * d, ty + sin(a) * d end
            local a = c.dir + pi + rnd(-1.3, 1.3)
            local far = rnd(1.2, 3.2)
            local mx, my, mu = x0 + cos(a) * far, y0 + sin(a) * far, rnd(420, 620)             -- \229\133\136\229\190\128\228\184\138\227\128\129\229\190\128\229\190\140\230\149\163\233\150\139
            local T0 = rnd(0.95, 1.3)
            local w1, w2 = rnd(0.3, 0.8) * (i % 2 == 0 and 1 or -1), rnd(7, 10)
            local px, py = nil, nil
            local function pos(k)
                if gz and not gz:isDead() then gx, gy = gz:getX(), gz:getY() end
                local q = k * k * (1.5 - 0.5 * k)
                local e = 1 - q
                local s1 = sin(k * w2) * w1 * 4 * k * (1 - k)
                return e * e * x0 + 2 * e * q * mx + q * q * gx - sin(c.dir) * s1, e * e * y0 + 2 * e * q * my + q * q * gy + cos(c.dir) * s1, e * e * 96 + 2 * e * q * mu * 1.7 + q * q * 8
            end
            if i % 2 == 1 then FX.sound("missilego", x0, y0, z) end
            FX.add({ life = T0, step = function(o, dt)
                o.n = (o.n or 0) + dt
                if o.n > 0.022 then o.n = 0; local x, y, u = pos(o.t / o.life); FX.p(col({ tex = T.mist, f = rint(4) - 1, x = x, y = y, z = z, up = u, vx = rnd(-0.15, 0.15), vy = rnd(-0.15, 0.15), vz = rnd(-6, 14), life = 0.85, s0 = 24, s1 = 74, rot = rnd(0, TAU), vr = rnd(-1, 1), a = 0.62, add = false }, { 0.86, 0.87, 0.90 })) end
            end, w0 = function(o, k)
                local x, y, u = pos(k)
                local x2, y2, u2 = pos(max(0, k - 0.03))
                local sx, sy = at(x, y, z, u)
                local bx, by = at(x2, y2, z, u2)
                spr(T.missile, sx, sy, 24, 66, atan2(sy - by, sx - bx) + pi / 2, 0.86, 0.88, 0.92, 1)
            end, w1 = function(o, k, t)
                local x, y, u = pos(k)
                local x2, y2, u2 = pos(max(0, k - 0.045))
                local sx, sy = at(x, y, z, u)
                local bx, by = at(x2, y2, z, u2)
                band(T.glow, bx, by, sx, sy, 24, 1, 0.62, 0.22, 0.95); spr(T.glow, bx, by, 46, 46, 0, sty.c[1], sty.c[2], sty.c[3], 0.9); spr(T.flare, bx, by, 44, 44, t * 9, 1, 0.9, 0.7, 0.8)
            end, done = function()
                FX.boom(gx, gy, z, s.area or 1.5, sty, { sound = false }); if i % 2 == 0 then FX.sound("boom", gx, gy, z) end
                area(c, gx, gy, s.area or 1.5, s.dmg, { push = 2.4, down = true }); crash(c, gx, gy, (s.area or 1.5) * 0.9, 5)
            end })
        end)
    end,
    txt = function(s, w) return _L("\228\184\128\229\143\163\230\176\163\229\176\132\229\135\186 ", 3367) .. (s.n or 14) .. _L(" \230\158\154\229\176\142\229\189\136\239\188\140\229\156\168\231\169\186\228\184\173\230\149\163\233\150\139\229\134\141\229\144\132\232\135\170\232\191\189\232\185\164\233\188\160\230\168\153\229\145\168\229\156\141 ", 3368) .. N(s.r) .. _L(" \230\160\188\229\133\167\231\154\132\230\174\173\229\177\141\239\188\140\230\175\143\230\158\154\229\130\183\229\174\179 ", 3369) .. D(s, w) .. _L("\239\188\140\231\130\184\233\150\139 ", 3370) .. N(s.area or 1.5) .. _L(" \230\160\188", 612) .. stText(s) end,
}
MOVE.missiles = "raise1"

-- =====================================================================
-- \229\166\130\230\132\143\230\163\146\239\188\154\229\133\136\230\141\133\229\135\186\229\142\187\229\185\190\229\141\129\231\177\179\233\149\183\239\188\140\229\134\141\230\142\132\232\181\183\228\190\134\231\160\184\228\184\139\229\142\187
-- =====================================================================
-- \229\190\158 A \229\136\176 B \231\149\171\228\184\128\230\160\185\230\163\141\229\173\144\239\188\154\231\180\133\232\137\178\230\163\141\232\186\171\239\188\140\229\133\169\233\160\173\233\135\145\231\174\141
-- \233\157\160\230\137\139\231\154\132\228\184\128\233\160\173\231\180\176\239\188\140\232\182\138\229\190\128\229\164\150\232\182\138\231\178\151\239\188\140\229\131\143\232\161\157\232\145\151\233\143\161\233\160\173\228\188\184\229\135\186\229\142\187
local function rod(ax, ay, bx, by, w, a, light, sty, thin)
    local dx, dy = bx - ax, by - ay
    local L = sqrt(dx * dx + dy * dy)
    if L < 4 then return end
    dx, dy = dx / L, dy / L
    local nx, ny = -dy / 2, dx / 2
    local wn = w * (thin or 0.62)
    local function part(p, q, f, r, g, b)
        local x1, y1, x2, y2 = ax + dx * p, ay + dy * p, ax + dx * q, ay + dy * q
        local u, v = wn + (w - wn) * p / L, wn + (w - wn) * q / L
        quad(T.staff, x1 - nx * u, y1 - ny * u, x1 + nx * u, y1 + ny * u, x2 + nx * v, y2 + ny * v, x2 - nx * v, y2 - ny * v, r, g, b, a, f, 0, 0, 1, 1)
    end
    local cap, cap0 = min(L * 0.3, w * 2.1), min(L * 0.3, wn * 2.1)
    if light then
        band(T.glow, ax, ay, bx, by, w * 3.2, sty.c[1], sty.c[2], sty.c[3], 0.5 * a)
        part(0, cap0, 1, sty.c[1] * a, sty.c[2] * a, sty.c[3] * a); part(L - cap, L, 1, sty.c[1] * a, sty.c[2] * a, sty.c[3] * a)
        return
    end
    local p, seg = cap0, w * 3
    while p < L - cap do local q = min(L - cap, p + seg); part(p, q, 0, 0.86, 0.20, 0.14); p = q end
    part(0, cap0, 1, 1, 0.80, 0.30); part(L - cap, L, 1, 1, 0.80, 0.30)
end
K.staff = {
    cast = function(c)
        local s, sty, p = c.s, c.S, c.p
        local z, R = c.z, s.range * c.rg
        local wd = (s.width or 1.4)
        local dir = c.dir
        local hx, hy, hu = c.hx or c.x, c.hy or c.y, c.hup or 74
        local dx, dy = cos(dir), sin(dir)
        FX.sound("staff"); FX.kick(dx, dy, 1.2)
        ES.safeFor(1.6)
        local px = 46 * wd
        -- \230\163\146\229\173\144\230\143\161\229\156\168\230\137\139\232\163\161\239\188\154\230\137\139\229\136\176\229\147\170\232\163\161\239\188\140\230\163\146\229\176\190\229\176\177\229\156\168\229\147\170\232\163\161
        local gx, gy, gu = hx, hy, hu
        local function grip(side) if p:isDead() then return end; local x, y, u = ES.palm(p, dir, side); gx, gy, gu = x - dx * 0.42, y - dy * 0.42, u end
        -- \228\184\128\227\128\129\230\141\133\239\188\154\230\137\139\232\163\161\231\154\132\230\163\146\229\173\144\228\184\128\228\184\139\229\173\144\228\188\184\233\149\183
        FX.add({ life = 0.50, w0 = function(o, k, t) grip(); local g = out(t / 0.12) * (t > 0.34 and 1 - ease((t - 0.34) / 0.16) or 1); local ax, ay = at(gx, gy, z, gu); local bx, by = at(hx + dx * R * g, hy + dy * R * g, z, hu * (1 - 0.35 * g)); rod(ax, ay, bx, by, px * (0.55 + 0.45 * g), 1, false, sty) end,
            w1 = function(o, k, t) local g = out(t / 0.12) * (t > 0.34 and 1 - ease((t - 0.34) / 0.16) or 1); local ax, ay = at(gx, gy, z, gu); local bx, by = at(hx + dx * R * g, hy + dy * R * g, z, hu * (1 - 0.35 * g)); rod(ax, ay, bx, by, px * (0.55 + 0.45 * g), t < 0.2 and 1 or max(0, 1 - (t - 0.2) / 0.3), true, sty); spr(T.flare, bx, by, 220 * (1 - k), 220 * (1 - k), t * 6, sty.k[1], sty.k[2], sty.k[3], 1 - k) end })
        ES.after(0.05, function()
            for _, o in ipairs(Z.line(c.x, c.y, c.x + dx * R, c.y + dy * R, z, wd * 0.8)) do ES.after(sqrt((o.x - c.x) ^ 2 + (o.y - c.y) ^ 2) / R * 0.07, function() Z.hurt(o.z, s.dmg * 0.6 * c.w, { src = { x = o.x - dx, y = o.y - dy }, push = 5, down = true, c = sty.k }) end) end
            for i = 1, floor(R / 1.6) do crash(c, c.x + dx * i * 1.6, c.y + dy * i * 1.6, 1.0, 6) end
            FX.shake(6, 0.25)
        end)
        -- \228\186\140\227\128\129\231\160\184\239\188\154\228\186\186\230\138\138\229\174\131\230\142\132\233\129\142\233\160\173\233\160\130\239\188\140\232\174\138\229\190\151\230\155\180\231\178\151\230\155\180\233\149\183\239\188\140\230\149\180\230\160\185\230\139\141\228\184\139\228\190\134
        ES.after(0.52, function()
            if p:isDead() then return end
            local tx, ty, d2 = ES.aimAt(p, R)
            dir = d2; dx, dy = cos(dir), sin(dir)
            ES.playMove(p, "crush2", dir, sty, c.lv, nil, 1.40)
            FX.sound("whoosh")
            local x0, y0 = p:getX(), p:getY()
            local fall, R2, w2 = 0.42, R * 1.12, px * 1.9
            local function tip(k) local a = (1 - k * k) * 1.42; return x0 + dx * R2 * cos(a), y0 + dy * R2 * cos(a), R2 * 81 * sin(a) + 26 end
            FX.add({ life = fall + 0.55, g0 = function(o, k, t) local e = min(1, t / fall); for i = 1, floor(R2) do flat(T.dark, x0 + dx * i, y0 + dy * i, z, wd * 1.1, 0, 0, 0, 0, 0.55 * e * fade(o, 0.05, 0.2), 1) end end,
                w0 = function(o, k, t) if t < fall + 0.10 then grip(3) end; local e = min(1, t / fall); local x, y, u = tip(e); local ax, ay = at(gx, gy, z, gu); local bx, by = at(x, y, z, u); rod(ax, ay, bx, by, w2, fade(o, 0.08, 0.22), false, sty, 0.30) end,
                w1 = function(o, k, t) local e = min(1, t / fall); local x, y, u = tip(e); local ax, ay = at(gx, gy, z, gu); local bx, by = at(x, y, z, u); rod(ax, ay, bx, by, w2, (t < fall and 0.8 or max(0, 1.4 - (t - fall) * 3)) * fade(o, 0.08, 0.2), true, sty, 0.30)
                    if t < fall then for i = 1, 4 do local x2, y2, u2 = tip(max(0, e - i * 0.05)); local cx, cy = at(x2, y2, z, u2); band(T.glow, ax, ay, cx, cy, w2 * 0.9, sty.c[1], sty.c[2], sty.c[3], 0.16) end end end })
            ES.after(fall, function()
                FX.sound("slam"); FX.sound("bigboom"); FX.shake(17, 0.8); FX.slow(0.25, 0.14, 0.35); FX.flash(sty.k, 0.3, 0.3); FX.sceneHit(x0 + dx * R2 * 0.6, y0 + dy * R2 * 0.6, z, 5, sty, c.lv)
                for i = 1, floor(R2 / 1.5) do
                    local x, y = x0 + dx * i * 1.5, y0 + dy * i * 1.5
                    FX.ring(x, y, z, 0.2, wd * 1.9, 0.45, i % 2 == 0 and sty.c or sty.k, i % 3, 0.8); FX.bits(x, y, z, S.earth, { n = 4, sp = 3.4, vz = 230, g = 480, up = 6, size = 18, life = 0.8 }); if i % 2 == 0 then FX.decal("crack", x, y, z, wd * 1.5, 8, sty.c, i % 4, true); FX.mist(x, y, z, { 0.72, 0.64, 0.52 }, 200, 1.1, 0.5, 8) end
                    crash(c, x, y, wd * 1.2, 7)
                    local v = ES.phys and ES.phys.carAt(x, y, z)
                    if v then ES.phys.hitCar(v, x, y, dx, dy, 4, s.t or c.lv) end
                end
                FX.wave(x0 + dx * R2 * 0.55, y0 + dy * R2 * 0.55, z, R2 * 0.7, 0.6, 0.9, true)
                for _, o in ipairs(Z.line(x0, y0, x0 + dx * R2, y0 + dy * R2, z, wd * 1.5)) do Z.hurt(o.z, s.dmg * c.w, { src = { x = o.x + rnd(-0.2, 0.2), y = o.y + rnd(-0.2, 0.2) }, push = 2.5, down = true, up = ZombRand(2) == 0, st = s.st, sec = s.stSec, pow = c.w, c = sty.k }) end
            end)
        end)
    end,
    txt = function(s, w) return _L("\230\163\146\229\173\144\228\184\128\228\184\139\228\188\184\233\149\183 ", 3371) .. N(s.range) .. _L(" \230\160\188\230\141\133\231\169\191\229\137\141\233\157\162\231\154\132\228\184\128\229\136\135\239\188\140\229\130\183\229\174\179 ", 3372) .. D(s, w * 0.6) .. _L("\239\188\155\230\142\165\232\145\151\230\142\132\233\129\142\233\160\173\233\160\130\230\149\180\230\160\185\231\160\184\228\184\139\228\190\134\239\188\140\229\130\183\229\174\179 ", 3373) .. D(s, w) .. _L("\239\188\140\231\160\184\229\135\186\228\184\128\230\162\157\230\186\157", 3374) .. stText(s) end,
}
MOVE.staff = "punch"
