-- =====================================================================
--  \232\182\133\232\131\189\229\138\155 \194\183 \231\172\172\228\184\137\230\137\185\229\139\149\228\189\156\239\188\136\228\184\173\239\188\137\239\188\154\230\148\185\232\174\138\230\149\180\231\137\135\230\136\176\229\160\180\231\154\132 -- \229\134\176\230\178\179\228\184\150\231\180\128\227\128\129\231\129\171\229\177\177\227\128\129\230\181\183\229\152\175\227\128\129\228\184\150\231\149\140\230\168\185\227\128\129\230\152\159\229\186\167\227\128\129\229\164\169\229\164\150\233\154\149\230\152\159\227\128\129\231\169\186\233\150\147\231\137\162\231\177\160\227\128\129\230\191\128\229\133\137\233\153\163\227\128\129\229\164\169\228\185\139\233\142\150\227\128\129\228\186\164\233\159\191\230\155\178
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
local cutLine = W.cutLine
local function src(c) return { x = c.p:getX(), y = c.p:getY() } end
local function stText(s) return s.st and _L("\239\188\140\233\153\132\229\184\182", 2791) .. (Z.StName[s.st] or s.st) .. (s.stSec and " " .. s.stSec .. _L(" \231\167\146", 2757) or "") or "" end
local function ease(k) k = max(0, min(1, k)); return k * k * (3 - 2 * k) end
local function out(k) k = 1 - max(0, min(1, k)); return 1 - k * k * k end
local function back(k) k = max(0, min(1, k)) - 1; return k * k * (2.7 * k + 1.7) + 1 end
local MOVE = ES.MOVE

-- =====================================================================
-- \229\134\176\230\178\179\228\184\150\231\180\128\239\188\154\229\190\158\232\133\179\228\184\139\233\139\170\233\150\139\231\154\132\229\134\176\239\188\140\228\184\128\231\155\180\233\139\170\229\136\176\233\130\138\228\184\138\239\188\140\232\163\161\233\157\162\231\154\132\230\157\177\232\165\191\229\133\168\233\131\168\229\135\141\230\136\144\229\134\176\233\155\149\239\188\140\231\132\182\229\190\140\228\184\128\232\181\183\231\162\142
-- =====================================================================
K.glacier = {
    cast = function(c)
        local s, sty = c.s, c.S
        local x, y, z, r = c.x, c.y, c.z, s.r * c.rg
        if s.far then x, y = c.tx, c.ty end
        local sec = (s.sec or 3) * c.tm
        local grow = 0.35 + r * 0.055
        local sp = sty.spike or "crystal"
        FX.sound("glacier"); FX.shake(5, grow); FX.light(x, y, z, sty.c, r + 6, sec)
        FX.screen(sec + 0.6, function(P, k, t) local e = min(1, t / 0.4) * min(1, (1 - k) * 4); P.ts, P.tr, P.tg, P.tb, P.vig = 0.30 * e, 0.70 + sty.c[1] * 0.2, 0.80 + sty.c[2] * 0.15, 1, 0.35 * e end)
        local a0 = rnd(0, TAU)
        FX.add({ life = sec + 1.2, g0 = function(o, k, t)
            local q = out(t / grow)
            local a = fade(o, 0.05, 0.8)
            -- \229\133\136\233\139\170\228\184\128\229\177\164\233\128\143\232\145\151\229\133\131\231\180\160\233\161\143\232\137\178\231\154\132\229\134\176\233\157\162\239\188\140\229\134\141\233\149\183\229\135\186\229\134\176\232\138\177\239\188\140\231\153\189\231\154\132\229\143\170\231\149\153\229\156\168\231\180\139\232\183\175\228\184\138
            flat(T.glow, x, y, z, r * 1.30 * q, 0, sty.c[1] * 0.42, sty.c[2] * 0.50, sty.c[3] * 0.62, 0.62 * a)
            flat(T.frost, x, y, z, r * 1.12 * q, a0, 0.34 + sty.c[1] * 0.42, 0.40 + sty.c[2] * 0.46, 0.46 + sty.c[3] * 0.46, 0.80 * a)
            flat(T.frost, x, y, z, r * 0.66 * q, a0 + 1.1, 0.40 + sty.c[1] * 0.45, 0.46 + sty.c[2] * 0.48, 0.50 + sty.c[3] * 0.48, 0.55 * a)
        end, g1 = function(o, k, t)
            local q = out(t / grow)
            local a = fade(o, 0.05, 0.8)
            flat(T.frost, x, y, z, r * 1.12 * q, a0, sty.c[1], sty.c[2], sty.c[3], (0.12 + 0.04 * sin(t * 3)) * a)
            if t < grow + 0.2 then flat(T.rings, x, y, z, r * 1.08 * q, 0, sty.k[1], sty.k[2], sty.k[3], 0.9 * (1 - t / (grow + 0.2)), 0) end
        end })
        local got, l, done = {}, {}, 0
        ES.during(grow, function(dt, t)
            local q = r * out(t / grow)
            -- \229\134\176\230\163\177\230\178\191\232\145\151\230\142\168\233\128\178\231\154\132\233\130\138\231\183\163\228\184\128\229\156\136\229\156\136\229\134\146\229\135\186\228\190\134
            while done < q do
                done = done + 0.8
                local n = max(3, floor(done * 1.2))
                local b = rnd(0, TAU)
                for i = 1, n do if ZombRand(3) > 0 then local a = b + i * TAU / n + rnd(-0.2, 0.2); FX.spike(x + cos(a) * done, y + sin(a) * done, z, sty, { h = rnd(56, 108) + done * 8, hold = sec - t * 0.4 + rnd(0, 0.2), bits = 1 }) end end
                local a = rnd(0, TAU); FX.mist(x + cos(a) * done, y + sin(a) * done, z, sty.mist or sty.c, 210, 1.3, 0.45, 14)
            end
            for _, o in ipairs(Z.near(x, y, z, q)) do if not got[o.z] then
                got[o.z] = true; l[#l + 1] = o
                Z.give(o.z, "freeze", sec + 0.3, c.w); FX.skin(o.z, sty, sec + 0.35, 0.95, { solid = true, inn = 0.1, out = 0.05 })
                FX.burst(o.x, o.y, z, 60, 110, sty.k, 0.25)
            end end
        end)
        ES.after(sec, function()
            FX.sound("shatter"); FX.sound("icebreak", x, y, z); FX.shake(9, 0.45); FX.slow(0.35, 0.10, 0.25); FX.wave(x, y, z, r * 1.2, 0.6, 0.8, true)
            FX.sceneHit(x, y, z, r, sty, c.lv)
            for i, o in ipairs(l) do if not o.z:isDead() then ES.after(rnd(0, 0.18), function()
                if o.z:isDead() then return end
                local zx, zy = o.z:getX(), o.z:getY()
                for _ = 1, 5 do local a = rnd(0, TAU); FX.p(col({ tex = T[sp] or T.crystal, f = rint(8) - 1, x = zx, y = zy, z = z, up = rnd(20, 100), vx = cos(a) * rnd(1.5, 4), vy = sin(a) * rnd(1.5, 4), vz = rnd(60, 220), g = 520, life = rnd(0.6, 0.9), s0 = 26, s1 = 20, h = 1.8, rot = rnd(0, TAU), vr = rnd(-14, 14), a = 1, add = false }, sty.solid or sty.k)) end
                FX.burst(zx, zy, z, 60, 170, sty.k, 0.25); FX.bits(zx, zy, z, sty, { n = 7, sp = 3, vz = 150, g = 420, up = 50, size = 16, life = 0.7 })
                Z.hurt(o.z, s.dmg * c.w, { src = { x = x, y = y }, push = 1.6, down = true, c = sty.k })
            end) end end
            crash(c, x, y, r * 0.8, 5)
        end)
    end,
    txt = function(s, w) return (s.far and _L("\228\187\165\233\188\160\230\168\153\232\153\149\231\130\186\228\184\173\229\191\131", 3302) or _L("\228\187\165\232\135\170\229\183\177\231\130\186\228\184\173\229\191\131", 3172)) .. _L("\239\188\140\229\175\146\230\181\129\229\156\168\229\156\176\228\184\138\233\139\170\233\150\139 ", 3303) .. N(s.r) .. _L(" \230\160\188\239\188\140\232\163\161\233\157\162\231\154\132\230\174\173\229\177\141\229\133\168\233\131\168\229\135\141\230\136\144\233\155\149\229\131\143 ", 3304) .. N(s.sec or 3) .. _L(" \231\167\146\239\188\140\231\132\182\229\190\140\228\184\128\232\181\183\231\162\142\232\163\130\239\188\140\229\130\183\229\174\179 ", 3305) .. D(s, w) end,
}
MOVE.glacier = "ground"

-- =====================================================================
-- \231\129\171\229\177\177\239\188\154\229\156\176\233\157\162\233\188\147\232\181\183\228\190\134\227\128\129\232\163\130\233\150\139\239\188\140\229\183\150\230\188\191\232\161\157\228\184\138\229\164\169\239\188\140\231\134\148\229\183\150\229\189\136\232\144\189\229\190\151\229\136\176\232\153\149\233\131\189\230\152\175
-- =====================================================================
K.volcano = {
    cast = function(c)
        local s, sty = c.s, c.S
        local x, y, z, r = c.tx, c.ty, c.z, s.r * c.rg
        local sec = (s.sec or 6) * c.tm
        FX.sound("volcano"); FX.shake(6, 1.0)
        for i = 0, 3 do ES.after(i * 0.14, function() FX.decal("crack", x + rnd(-0.6, 0.6), y + rnd(-0.6, 0.6), z, r * (0.35 + i * 0.17), sec + 1, sty.c, i, true) end) end
        FX.add({ life = 0.75, g1 = function(o, k, t) flat(T.glow, x, y, z, r * 0.9 * k, 0, sty.c[1], sty.c[2], sty.c[3], 0.8 * k); flat(T.glow, x, y, z, r * 0.45 * k, 0, sty.k[1], sty.k[2], sty.k[3], 0.8 * k) end })
        ES.after(0.62, function()
            FX.sound("bigboom", x, y, z); FX.shake(14, 1.2); FX.flash(sty.k, 0.4, 0.4); FX.sceneHit(x, y, z, r, sty, c.lv)
            FX.wave(x, y, z, r * 1.8, 0.8, 1, true); FX.light(x, y, z, sty.c, r + 9, sec)
            -- \233\160\130\232\181\183\228\190\134\231\154\132\231\129\171\229\177\177\229\143\163
            local rocks = {}
            for i = 1, 11 do local a = i * TAU / 11 + rnd(-0.15, 0.15); local d = i % 2 == 0 and 1.5 or 1.05; rocks[i] = { x = x + cos(a) * d, y = y + sin(a) * d, f = rint(8) - 1, h = rnd(150, 230) - d * 50, l = rnd(-0.16, 0.16) + (cos(a) - sin(a)) * 0.20 } end
            table.sort(rocks, function(a, b) return a.x + a.y < b.x + b.y end)
            FX.add({ life = sec, g0 = function(o, k, t) flat(T.scorch, x, y, z, r * 0.95, 0.5, 1, 1, 1, 0.9 * fade(o, 0.2, 1)); for _, q in ipairs(rocks) do if q.x + q.y <= x + y then local sx, sy = at(q.x, q.y, z, 0); local g = back(t / 0.35) * min(1, (o.life - t) / 0.5); spr(T.rock, sx, sy + 10, q.h * 0.62, q.h * 1.2 * g, q.l, 0.62, 0.44, 0.36, 1, q.f, 1) end end end,
                g1 = function(o, k, t) local v = fade(o, 0.1, 1); flat(T.glow, x, y, z, r * 0.8, 0, sty.c[1], sty.c[2], sty.c[3], 0.55 * v * (0.85 + 0.15 * sin(t * 9))) end,
                w0 = function(o, k, t) for _, q in ipairs(rocks) do if q.x + q.y > x + y then local sx, sy = at(q.x, q.y, z, 0); local g = back(t / 0.35) * min(1, (o.life - t) / 0.5); spr(T.rock, sx, sy + 10, q.h * 0.62, q.h * 1.2 * g, q.l, 0.66, 0.47, 0.38, 1, q.f, 1) end end end,
                w1 = function(o, k, t)
                    local v = t < 1.6 and 1 or max(0.30, 1 - (t - 1.6) / 1.4)
                    v = v * fade(o, 0.05, 0.6)
                    local sx, sy = at(x, y, z, 60)
                    local H = 620 * v
                    for i = 0, 3 do local f = floor(t * 27 + i * 8) % 32; spr(T.flame, sx + (i - 1.5) * 22, sy + 20, 210 * (0.6 + 0.4 * v), H * (0.85 + 0.12 * sin(t * 11 + i * 2)), (i - 1.5) * 0.07, sty.c[1], sty.c[2], sty.c[3], 0.95 * v, f, 1); spr(T.flamecore, sx + (i - 1.5) * 14, sy + 20, 130 * (0.6 + 0.4 * v), H * 0.72, (i - 1.5) * 0.05, sty.k[1], sty.k[2], sty.k[3], 0.9 * v, f, 1) end
                    spr(T.glow, sx, sy - H * 0.3, 520 * v, 760 * v, 0, sty.c[1], sty.c[2], sty.c[3], 0.5 * v)
                    if t < 2.5 then FX.bend(5, x, y, z, 220, 3.2, 0.7 * v, 0.8) end
                end })
            area(c, x, y, min(r, 2.6), s.dmg * 1.5, { push = 5, down = true, up = true }); crash(c, x, y, 2.6, 7)
            -- \231\134\148\229\183\150\229\189\136\239\188\154\231\156\159\231\154\132\230\140\137\230\139\139\231\137\169\231\183\154\233\163\155\239\188\140\230\139\150\232\145\151\231\133\153
            local n = s.n or 16
            ES.every(0.085, n, function(i)
                local a, d = rnd(0, TAU), r * sqrt(rnd(0.10, 1))
                local gx, gy = x + cos(a) * d, y + sin(a) * d
                if i % 2 == 0 then local l = Z.near(x, y, z, r); if #l > 0 then local o = l[rint(#l)]; gx, gy = o.x, o.y end end
                local T0 = rnd(0.75, 1.0)
                local hh = rnd(420, 640)
                local f = rint(4) - 1
                local ns = 0
                FX.add({ life = T0, step = function(o) if o.t >= ns then ns = o.t + 0.05; local k = o.t / o.life; FX.smoke(x + (gx - x) * k, y + (gy - y) * k, z, { 0.22, 0.19, 0.18 }, 70, 0.8, 0.5, 120 + hh * 4 * k * (1 - k) - 120 * k) end end, w0 = function(o, k)
                    local sx, sy = at(x + (gx - x) * k, y + (gy - y) * k, z, 120 * (1 - k) + hh * 4 * k * (1 - k))
                    spr(T.boulder, sx, sy, 58, 58, k * 9 + i, 0.50, 0.30, 0.24, 1, f)
                end, w1 = function(o, k)
                    local sx, sy = at(x + (gx - x) * k, y + (gy - y) * k, z, 120 * (1 - k) + hh * 4 * k * (1 - k))
                    spr(T.glow, sx, sy, 130, 130, 0, sty.c[1], sty.c[2], sty.c[3], 0.9); spr(T.boulder, sx, sy, 56, 56, k * 9 + i, sty.c[1], sty.c[2] * 0.8, sty.c[3] * 0.6, 0.6, f)
                    local k2 = max(0, k - 0.09)
                    local bx, by = at(x + (gx - x) * k2, y + (gy - y) * k2, z, 120 * (1 - k2) + hh * 4 * k2 * (1 - k2))
                    band(T.glow, bx, by, sx, sy, 46, sty.c[1], sty.c[2], sty.c[3], 0.8)
                end, done = function()
                    FX.boom(gx, gy, z, 1.6, sty, { sound = false }); if i % 2 == 0 then FX.sound("boom", gx, gy, z) end
                    area(c, gx, gy, 1.7, s.dmg, { push = 2, down = true }); crash(c, gx, gy, 1.4, 5)
                end })
            end)
            -- \229\183\150\230\188\191\231\149\153\229\156\168\229\156\176\228\184\138
            local nd = 0
            ES.during(sec, function(dt, t)
                if t < nd then return end
                nd = t + 0.5
                for _ = 1, 3 do local a, d = rnd(0, TAU), r * 0.75 * sqrt(rnd(0, 1)); FX.flame(x + cos(a) * d, y + sin(a) * d, z, sty, rnd(70, 130), 0.9) end
                for _, o in ipairs(Z.near(x, y, z, r * 0.8)) do Z.hurt(o.z, (s.dps or s.dmg * 0.4) * 0.5 * c.w, { dot = true, st = s.st or "burn", sec = 4, pow = c.w, c = sty.k }) end
            end)
        end)
    end,
    txt = function(s, w) return _L("\233\188\160\230\168\153\232\153\149\231\154\132\229\156\176\233\157\162\232\163\130\233\150\139\239\188\140\229\153\180\229\135\186\228\184\128\229\186\167\231\129\171\229\177\177\239\188\154", 3306) .. (s.n or 16) .. _L(" \233\161\134\231\134\148\229\183\150\229\189\136\232\144\189\229\156\168 ", 3307) .. N(s.r) .. _L(" \230\160\188\229\133\167\239\188\140\230\175\143\233\161\134\229\130\183\229\174\179 ", 3308) .. D(s, w) .. _L("\239\188\140\229\183\150\230\188\191\231\149\153\229\156\168\229\156\176\228\184\138 ", 3309) .. N(s.sec or 6) .. _L(" \231\167\146\231\185\188\231\186\140\231\135\146", 3310) end,
}
MOVE.volcano = "lift"

-- =====================================================================
-- \230\181\183\229\152\175\239\188\154\229\185\190\229\177\164\230\168\147\233\171\152\231\154\132\230\181\170\231\137\134\229\190\158\232\131\140\229\190\140\230\185\167\228\190\134\239\188\140\229\141\183\232\145\151\228\184\128\229\136\135\229\190\128\229\137\141\230\142\168
-- =====================================================================
-- \228\184\128\230\174\181\230\174\181\230\150\156\232\145\151\232\178\188\231\154\132\230\181\170\231\137\134\239\188\154\230\178\191\232\145\151\229\158\130\231\155\180\230\150\188\229\137\141\233\128\178\230\150\185\229\144\145\231\154\132\228\184\128\230\162\157\231\183\154\239\188\140\231\156\159\231\154\132\232\183\159\232\145\151\229\156\176\233\157\162\231\154\132\233\128\143\232\166\150\232\181\176
local function surf(x, y, z, dir, wide, h, lean, ph, tint, a, f, light)
    local dx, dy = cos(dir), sin(dir)
    local px, py = -dy, dx
    local n = max(5, floor(wide / 0.72))
    local lx1, ly1, lx2, ly2, lu
    for i = 0, n do
        local q = (i / n - 0.5) * wide
        local e = max(0, 1 - (abs(q) / (wide * 0.5)) ^ 2) ^ 0.75            -- \228\184\173\233\150\147\233\171\152\239\188\140\229\190\128\229\133\169\233\160\173\232\182\138\228\190\134\232\182\138\231\159\174\239\188\140\232\178\188\229\136\176\229\156\176\228\184\138
        local H = h * (0.06 + 0.94 * e) * (1 + 0.06 * sin(ph * 5 + q * 1.7) + 0.05 * sin(ph * 8.3 - q * 3.1))
        local fw = e * wide * 0.16 + 0.10 * sin(ph * 6 + q * 2.3)            -- \228\184\173\233\150\147\232\161\157\229\156\168\229\137\141\233\157\162\239\188\140\230\181\170\233\160\173\230\152\175\228\184\128\230\162\157\229\188\167\231\183\154
        local bx, by = at(x + px * q + dx * fw, y + py * q + dy * fw, z, -8)
        local tx, ty = at(x + px * q + dx * (fw + lean * e), y + py * q + dy * (fw + lean * e), z, H)
        local u = (q / 2.4 + ph * 0.35 + 100) % 1
        if lx1 then
            local u0, u1 = lu, u
            if u1 < u0 then u1 = u1 + 1 end
            local w = u1 - u0
            local v0 = min(u0, 1 - w)
            quad(T.surf, lx1, ly1, tx, ty, bx, by, lx2, ly2, tint[1], tint[2], tint[3], a * min(1, 0.15 + e), f, max(0, v0), 0, min(1, max(0, v0) + w), 1)
            -- \230\181\170\229\176\150\231\191\187\229\141\183\231\154\132\231\153\189\230\178\171\239\188\140\232\133\179\228\184\139\230\191\186\233\150\139\231\154\132\230\176\180\232\138\177\239\188\154\230\138\138\231\155\180\231\183\154\229\133\168\233\131\168\232\147\139\230\142\137
            if light then
                local s1 = floor(ph * 22 + i * 5) % 16
                spr(T.splash, (lx2 + bx) / 2, (ly2 + by) / 2 + 26, h * 0.62, h * (0.34 + 0.16 * e), 0, 0.72, 0.86, 0.95, a * 1.5 * (0.35 + 0.65 * e), s1, 0.88)
                spr(T.mist, (lx1 + tx) / 2, (ly1 + ty) / 2 + 4, h * 0.58, h * 0.22, sin(ph * 3 + i) * 0.3, 0.80, 0.92, 1, a * 1.05 * e, i % 4)
            end
        end
        lx1, ly1, lx2, ly2, lu = tx, ty, bx, by, u
    end
end
K.tsunami = {
    cast = function(c)
        local s, sty = c.s, c.S
        local dir, z = c.dir, c.z
        local R, wide = s.range * c.rg, (s.wide or 9) * c.rg ^ 0.5
        local x0, y0 = c.x - cos(dir) * 3.2, c.y - sin(dir) * 3.2
        local spd = 8.2
        local life = (R + 3.2) / spd
        local H = s.h or 300
        local deep = { sty.c[1] * 0.40 + 0.05, sty.c[2] * 0.52 + 0.10, sty.c[3] * 0.58 + 0.12 }
        if not sty.water then deep = { sty.c[1] * 0.62 + 0.06, sty.c[2] * 0.62 + 0.06, sty.c[3] * 0.62 + 0.06 } end
        FX.sound("tsunami"); FX.shake(7, life + 0.4); ES.safeFor(1)
        local once, ns = {}, 0
        local px, py = -sin(dir), cos(dir)
        FX.add({ life = life, step = function(o, dt)
            local t = o.t
            local d = t * spd
            local x, y = x0 + cos(dir) * d, y0 + sin(dir) * d
            if t >= ns then
                ns = t + 0.05
                for _ = 1, 3 do local q = rnd(-0.5, 0.5) * wide; FX.p(col({ tex = T.splash, anim = 16, x = x + px * q + cos(dir) * 0.5, y = y + py * q + sin(dir) * 0.5, z = z, up = 24, vx = cos(dir) * 3, vy = sin(dir) * 3, life = 0.6, s0 = 150, s1 = 210, a = 0.9 }, sty.k)) end
                local q = rnd(-0.5, 0.5) * wide; FX.mist(x + px * q, y + py * q, z, { 0.8, 0.9, 1 }, 240, 0.9, 0.35, H * 0.7); FX.bits(x + px * q, y + py * q, z, sty, { n = 2, sp = 3, vz = 180, up = H * 0.8, size = 17, life = 0.7 })
            end
            for _, q in ipairs(Z.line(x - px * wide * 0.5, y - py * wide * 0.5, x + px * wide * 0.5, y + py * wide * 0.5, z, 1.0)) do
                if not once[q.z] then
                    once[q.z] = true
                    Z.hurt(q.z, s.dmg * c.w, { src = { x = q.x - cos(dir) * 2, y = q.y - sin(dir) * 2 }, push = 6.5, down = true, st = s.st, sec = s.stSec, pow = c.w, c = sty.k })
                end
            end
            if ES.phys and floor(t * 10) ~= floor((t - dt) * 10) then
                crash(c, x + px * rnd(-0.4, 0.4) * wide, y + py * rnd(-0.4, 0.4) * wide, 1.8, 6)
                for i = -1, 1 do local v = ES.phys.carAt(x + px * i * wide * 0.3, y + py * i * wide * 0.3, z); if v and not once[v] then once[v] = true; ES.phys.hitCar(v, x, y, cos(dir), sin(dir), 4.5, s.t or c.lv) end end
            end
        end, g0 = function(o, k, t)
            local d = t * spd
            local a = fade(o, 0.25, 0.45)
            -- \232\186\171\229\190\140\231\149\153\228\184\139\231\154\132\230\176\180
            for i = 1, 5 do local q = d - i * 1.5; if q > 0 then flat(T.wash, x0 + cos(dir) * q, y0 + sin(dir) * q, z, wide * 0.50, dir + i, deep[1], deep[2], deep[3], 0.26 * a * (1 - i / 6), i % 4) end end
        end, w0 = function(o, k, t)
            local d = t * spd
            local a = fade(o, 0.25, 0.4)
            local g = min(1, 0.35 + t * 1.6) * min(1, (o.life - t) / 0.4)
            local f = floor(t * 7)
            for i = 2, 0, -1 do local q = d - i * 0.55; surf(x0 + cos(dir) * q, y0 + sin(dir) * q, z, dir, wide * (1 - i * 0.06), H * g * (1 - i * 0.13), 0.75, t + i * 0.37, { deep[1] * (1.75 - i * 0.35), deep[2] * (1.75 - i * 0.35), deep[3] * (1.75 - i * 0.35) }, a * 0.96, (f + i) % 4) end
        end, w1 = function(o, k, t)
            local d = t * spd
            local a = fade(o, 0.25, 0.4)
            local g = min(1, 0.35 + t * 1.6) * min(1, (o.life - t) / 0.4)
            surf(x0 + cos(dir) * d, y0 + sin(dir) * d, z, dir, wide, H * g, 0.75, t, sty.k, a * 0.30, floor(t * 7) % 4, true)
        end })
    end,
    txt = function(s, w) return _L("\232\186\171\229\190\140\230\185\167\232\181\183\228\184\128\233\129\147 ", 3311) .. N(s.wide or 9) .. _L(" \230\160\188\229\175\172\231\154\132\229\183\168\230\181\170\239\188\140\230\156\157\233\188\160\230\168\153\230\150\185\229\144\145\232\161\157\229\135\186 ", 3312) .. N(s.range) .. _L(" \230\160\188\239\188\140\229\130\183\229\174\179 ", 2895) .. D(s, w) .. _L("\239\188\140\230\174\173\229\177\141\227\128\129\230\177\189\232\187\138\227\128\129\229\174\182\229\133\183\229\133\168\233\131\168\232\162\171\229\141\183\232\181\176", 3313) .. stText(s) end,
}
MOVE.tsunami = "push2"

-- =====================================================================
-- \228\184\150\231\149\140\230\168\185\239\188\154\230\168\185\230\160\185\229\190\158\229\156\176\232\163\161\233\137\134\229\135\186\228\190\134\231\186\143\228\189\143\230\174\173\229\177\141\239\188\140\229\164\167\230\168\185\229\185\190\231\167\146\233\144\152\233\149\183\230\136\144\239\188\140\230\168\185\228\184\139\229\155\158\232\161\128
-- =====================================================================
K.worldtree = {
    cast = function(c)
        local s, sty = c.s, c.S
        local x, y, z, r = c.tx, c.ty, c.z, s.r * c.rg
        local sec = s.sec * c.tm
        local H = s.size or 640
        FX.sound("worldtree"); FX.shake(6, 1.1); FX.circle(x, y, z, r, 2.2, sty, { spin = 0.4 })
        FX.decal("crack", x, y, z, 2.6, sec, sty.c, rint(4) - 1, true)
        for i = 0, 2 do ES.after(i * 0.16, function() for j = 1, 9 + i * 4 do local a = j * TAU / (9 + i * 4) + rnd(-0.15, 0.15); local d = r * (0.32 + i * 0.27); FX.spike(x + cos(a) * d, y + sin(a) * d, z, { c = sty.c, k = sty.k, spike = "thorn", solid = { 0.42, 0.62, 0.30 }, bits = sty.bits }, { h = rnd(90, 160), hold = sec - 0.6 - i * 0.2, bits = 1 }) end end) end
        FX.light(x, y, z, sty.c, r + 6, sec)
        local crown = sty == S.sakura and { 1, 0.62, 0.78 } or { 0.30 + sty.c[1] * 0.45, 0.45 + sty.c[2] * 0.45, 0.22 + sty.c[3] * 0.45 }
        FX.add({ life = sec, w0 = function(o, k, t)
            local sx, sy = at(x, y, z, 0)
            local a = fade(o, 0.05, 0.7)
            local g = back(t / 0.9)
            local g2 = back((t - 0.35) / 0.85)
            local sway = sin(t * 1.1) * 0.012
            spr(T.tree, sx, sy + 16, H * 0.8 * (0.55 + 0.45 * g), H * g, sway * 0.4, 0.62, 0.47, 0.34, a, 0, 1)
            if t > 0.35 then spr(T.tree, sx, sy + 16 - H * 0.02, H * 1.16 * g2, H * 1.10 * g2, sway, crown[1], crown[2], crown[3], a, 1, 1) end
        end, w1 = function(o, k, t)
            local sx, sy = at(x, y, z, 0)
            local a = fade(o, 0.4, 0.7)
            local g2 = back((t - 0.35) / 0.85)
            if t > 0.35 then spr(T.tree, sx, sy + 16 - H * 0.02, H * 1.16 * g2, H * 1.10 * g2, sin(t * 1.1) * 0.012, sty.c[1], sty.c[2], sty.c[3], (0.30 + 0.08 * sin(t * 2.3)) * a, 1, 1); spr(T.glow, sx, sy - H * 0.68, H * 1.5 * g2, H * 1.0 * g2, 0, sty.c[1], sty.c[2], sty.c[3], 0.30 * a) end
            for i = 0, 4 do local q = (t * 0.32 + i / 5) % 1; spr(T.beam, sx + sin(i * 2.4) * H * 0.05, sy - H * 0.42 * q, 26, H * 0.24, 0, sty.k[1], sty.k[2], sty.k[3], 0.25 * a * (1 - q), 1) end
        end, g1 = function(o, k, t) flat(T.glow, x, y, z, r, 0, sty.c[1], sty.c[2], sty.c[3], 0.28 * fade(o, 0.5, 0.7)) end })
        local nd, nl = 0.5, 0
        ES.during(sec, function(dt, t)
            if t >= nl then nl = t + 0.07; local a, d = rnd(0, TAU), H / 64 * 0.38 * sqrt(rnd(0, 1)); FX.p(col({ tex = T.petal, f = rint(8) - 1, x = x + cos(a) * d * 0.7, y = y + sin(a) * d * 0.7, z = z, up = H * rnd(0.5, 0.95), vx = rnd(-0.5, 0.5), vy = rnd(-0.5, 0.5), vz = rnd(-110, -60), life = rnd(2.2, 3.4), s0 = 15, s1 = 13, rot = rnd(0, TAU), vr = rnd(-3, 3), a = 0.95, add = false }, crown)) end
            if t < nd then return end
            nd = t + 0.5
            for _, o in ipairs(Z.near(x, y, z, r)) do
                Z.give(o.z, "root", 0.8, c.w)
                if ZombRand(2) == 0 then FX.spike(o.x, o.y, z, { c = sty.c, k = sty.k, spike = "thorn", solid = { 0.42, 0.62, 0.30 }, bits = sty.bits }, { h = rnd(80, 120), hold = 0.3, bits = 2 }) end
                Z.hurt(o.z, s.dps * 0.5 * c.w, { dot = true, c = sty.k })
            end
            ES.dent(c, x, y, r * min(1, 0.3 + t * 0.25), 0.3)                    -- \230\168\185\230\160\185\229\190\158\229\156\176\228\184\139\233\160\130\228\184\138\228\190\134
            local p = c.p
            if (p:getX() - x) ^ 2 + (p:getY() - y) ^ 2 <= r * r and not p:isDead() then ES.healPlayer(p, (s.heal or 4) * 0.5, true, 1); FX.bits(p:getX(), p:getY(), z, S.life, { n = 2, r = 0.4, sp = 0.2, vz = 90, up = 10, size = 16, life = 0.9 }) end
        end)
    end,
    txt = function(s, w) return _L("\233\188\160\230\168\153\232\153\149\233\149\183\229\135\186\228\184\128\230\163\181\229\143\131\229\164\169\229\164\167\230\168\185 ", 3314) .. N(s.sec) .. _L(" \231\167\146\239\188\154\230\168\185\230\160\185\231\186\143\228\189\143 ", 3315) .. N(s.r) .. _L(" \230\160\188\229\133\167\231\154\132\230\174\173\229\177\141\239\188\140\230\175\143\231\167\146\229\130\183\229\174\179 ", 3263) .. D(s, w, "dps") .. _L("\239\188\155\228\189\160\231\171\153\229\156\168\230\168\185\228\184\139\230\175\143\231\167\146\230\129\162\229\190\169 ", 3316) .. N(s.heal or 4) .. _L(" \233\187\158\231\148\159\229\145\189", 2768) end,
}
MOVE.worldtree = "ground"

-- =====================================================================
-- \230\152\159\229\186\167\239\188\154\229\164\156\231\169\186\232\163\161\231\154\132\230\152\159\228\184\128\233\161\134\233\161\134\228\186\174\232\181\183\228\190\134\239\188\140\233\128\163\230\136\144\229\156\150\230\161\136\239\188\140\230\175\143\233\161\134\230\152\159\232\144\189\228\184\139\228\184\128\233\129\147\229\133\137
-- =====================================================================
local STARS = {
    { _L("\229\140\151\233\172\165\228\184\131\230\152\159", 3317), { { -0.95, 0.30 }, { -0.60, 0.42 }, { -0.28, 0.26 }, { 0.02, 0.10 }, { 0.12, -0.28 }, { 0.62, -0.30 }, { 0.70, 0.12 } }, { { 1, 2 }, { 2, 3 }, { 3, 4 }, { 4, 5 }, { 5, 6 }, { 6, 7 }, { 7, 4 } } },
    { _L("\231\141\181\230\136\182\229\186\167", 3318), { { -0.42, 0.80 }, { 0.40, 0.72 }, { -0.16, 0.10 }, { 0.02, 0.04 }, { 0.20, -0.02 }, { -0.36, -0.68 }, { 0.46, -0.74 }, { 0.02, 1.02 } }, { { 1, 3 }, { 2, 5 }, { 3, 4 }, { 4, 5 }, { 3, 6 }, { 5, 7 }, { 1, 8 }, { 8, 2 } } },
    { _L("\229\164\169\232\160\141\229\186\167", 3319), { { -0.90, 0.62 }, { -0.86, 0.34 }, { -0.80, 0.06 }, { -0.42, 0.16 }, { -0.12, 0.00 }, { 0.12, -0.30 }, { 0.36, -0.62 }, { 0.70, -0.66 }, { 0.92, -0.38 }, { 0.80, -0.12 } }, { { 1, 4 }, { 2, 4 }, { 3, 4 }, { 4, 5 }, { 5, 6 }, { 6, 7 }, { 7, 8 }, { 8, 9 }, { 9, 10 } } },
    { _L("\231\141\133\229\173\144\229\186\167", 3320), { { -0.90, 0.10 }, { -0.62, 0.52 }, { -0.28, 0.66 }, { -0.10, 0.36 }, { -0.30, 0.02 }, { -0.36, -0.36 }, { 0.42, 0.06 }, { 0.92, -0.22 }, { 0.46, -0.32 } }, { { 1, 2 }, { 2, 3 }, { 3, 4 }, { 4, 5 }, { 5, 6 }, { 5, 7 }, { 7, 8 }, { 8, 9 }, { 9, 7 }, { 9, 6 } } },
    { _L("\229\176\132\230\137\139\229\186\167", 3321), { { -0.80, 0.02 }, { -0.42, -0.10 }, { -0.36, 0.40 }, { -0.44, -0.58 }, { 0.10, 0.10 }, { 0.36, 0.36 }, { 0.66, 0.12 }, { 0.48, -0.22 }, { 0.12, -0.28 } }, { { 1, 2 }, { 2, 3 }, { 2, 4 }, { 3, 5 }, { 5, 6 }, { 6, 7 }, { 7, 8 }, { 8, 9 }, { 9, 5 }, { 9, 4 }, { 2, 5 } } },
    { _L("\229\164\169\233\181\157\229\186\167", 3322), { { 0.00, 1.00 }, { 0.02, 0.42 }, { 0.04, -0.10 }, { 0.06, -0.86 }, { -0.44, 0.24 }, { -0.92, -0.08 }, { 0.48, 0.52 }, { 0.94, 0.42 } }, { { 1, 2 }, { 2, 3 }, { 3, 4 }, { 2, 5 }, { 5, 6 }, { 2, 7 }, { 7, 8 } } },
}
K.constell = {
    cast = function(c)
        local s, sty = c.s, c.S
        local x, y, z, r = c.tx, c.ty, c.z, s.r * c.rg
        local q = STARS[rint(#STARS)]
        local P, L = q[2], q[3]
        local n = #P
        local up, sc = 520, 60 + r * 26
        local on, beams = 0.07, s.waves or 2
        local t1 = on * n + 0.35
        local life = t1 + beams * 0.5 + 0.9
        FX.sound("constell"); FX.screen(life, function(o, k, t) local e = min(1, t / 0.35) * min(1, (1 - k) * 5); o.vig = 0.55 * e; o.ts, o.tr, o.tg, o.tb = 0.22 * e, 0.60, 0.68, 1 end); FX.dim(life, 0.13, 0.35, 0.5)
        FX.circle(x, y, z, r, life - 0.2, sty, { spin = 0.35 })
        local function pos(i) local sx, sy = at(x, y, z, up); return sx + P[i][1] * sc * 1.5, sy - P[i][2] * sc end
        FX.add({ life = life, w1 = function(o, k, t)
            local v = fade(o, 0.1, 0.5)
            for i, e in ipairs(L) do
                local s1 = max(e[1], e[2]) * on
                local g = min(1, max(0, (t - s1) / 0.16))
                if g > 0 then local ax, ay = pos(e[1]); local bx, by = pos(e[2]); bx, by = ax + (bx - ax) * g, ay + (by - ay) * g; band(T.glow, ax, ay, bx, by, 16, sty.c[1], sty.c[2], sty.c[3], 0.75 * v); band(T.beamcore, ax, ay, bx, by, 4, sty.k[1], sty.k[2], sty.k[3], 0.95 * v, 0) end
            end
            for i = 1, n do if t > i * on then
                local sx, sy = pos(i)
                local g = min(1, (t - i * on) / 0.15)
                local tw = 0.8 + 0.2 * sin(t * 9 + i * 2)
                local b = t - i * on < 0.25 and 1.6 - (t - i * on) * 2.4 or 1
                spr(T.glow, sx, sy, 92 * b, 92 * b, 0, sty.c[1], sty.c[2], sty.c[3], 0.9 * v * tw); spr(T.flare, sx, sy, 110 * g * b, 110 * g * b, 0, sty.k[1], sty.k[2], sty.k[3], v * tw); spr(T.glow, sx, sy, 26, 26, 0, 1, 1, 1, v)
            end end
        end })
        ES.after(on * n, function() FX.text(x, y, z, q[1], sty.k, true) end)
        ES.after(t1, function()
            for w = 1, beams do ES.after((w - 1) * 0.5, function() for i = 1, n do ES.after(i * 0.045, function()
                -- \229\190\158\233\130\163\233\161\134\230\152\159\231\155\180\231\155\180\229\156\176\232\144\189\229\136\176\230\174\173\229\177\141\233\160\173\228\184\138
                local l = Z.near(x, y, z, r)
                local gx, gy
                if #l > 0 and ZombRand(4) > 0 then local o = l[rint(#l)]; gx, gy = o.x, o.y else local a, d = rnd(0, TAU), r * sqrt(rnd(0, 1)); gx, gy = x + cos(a) * d, y + sin(a) * d end
                FX.add({ life = 0.42, w1 = function(o, k, t) local ax, ay = pos(i); local bx, by = at(gx, gy, z, 0); local g = min(1, t / 0.07); bx, by = ax + (bx - ax) * g, ay + (by - ay) * g; local e = 1 - k; flow(T.beam, ax, ay, bx, by, 64 * e, sty.c[1], sty.c[2], sty.c[3], e, 0, t, 6); flow(T.beamcore, ax, ay, bx, by, 26 * e, sty.k[1], sty.k[2], sty.k[3], e, 0, t, 8) end })
                ES.after(0.07, function()
                    if i % 2 == 0 then FX.sound("starhit", gx, gy, z) end
                    FX.burst(gx, gy, z, 16, 190, sty.k, 0.3); FX.ring(gx, gy, z, 0.1, 1.9, 0.35, sty.c, i % 3, 0.9); FX.bits(gx, gy, z, sty, { n = 6, sp = 3, vz = 170, g = 380, up = 12, size = 18, life = 0.6 }); FX.shake(3, 0.15)
                    area(c, gx, gy, s.area or 1.6, s.dmg, { push = 1.6, down = true }); crash(c, gx, gy, 1.1, 4)
                end)
            end) end end) end
            -- \230\156\128\229\190\140\229\133\168\233\131\168\231\154\132\230\152\159\229\133\137\229\144\136\230\136\144\228\184\128\233\129\147
            ES.after(beams * 0.5 + 0.15, function()
                FX.sound("holy"); FX.sound("bigboom", x, y, z); FX.pillar(x, y, z, 120 + r * 26, 900, 0.8, sty); FX.wave(x, y, z, r * 1.5, 0.7, 1, true); FX.shake(11, 0.5); FX.sceneHit(x, y, z, r, sty, c.lv)
                for i = 0, 2 do ES.after(i * 0.07, function() FX.ring(x, y, z, 0.4, r * (1 + i * 0.2), 0.6, i == 1 and sty.k or sty.c, i, 0.95) end) end
                area(c, x, y, r, s.dmg * 1.4, { push = 3, down = true }); crash(c, x, y, r * 0.7, 6)
            end)
        end)
    end,
    txt = function(s, w) return _L("\233\188\160\230\168\153\228\184\138\231\169\186\228\186\174\232\181\183\228\184\128\229\185\133\230\152\159\229\186\167\239\188\136\229\133\173\231\168\174\233\154\168\230\169\159\239\188\137\239\188\140\230\152\159\229\133\137\228\184\128\233\161\134\233\161\134\232\144\189\228\184\139 ", 3323) .. (s.waves or 2) .. _L(" \232\188\170\239\188\140\230\175\143\233\129\147\229\130\183\229\174\179 ", 3324) .. D(s, w) .. _L("\239\188\140\230\156\128\229\190\140\229\144\136\230\136\144\228\184\128\233\129\147\229\133\137\230\159\177\232\189\159\228\184\139\239\188\140", 3325) .. N(s.r) .. _L(" \230\160\188\229\133\167\229\130\183\229\174\179 ", 2818) .. D(s, w * 1.4) .. stText(s) end,
}
MOVE.constell = "raise1"

-- =====================================================================
-- \229\164\169\229\164\150\233\154\149\230\152\159\239\188\154\228\184\128\233\161\134\230\175\148\230\136\191\229\173\144\233\130\132\229\164\167\231\154\132\231\159\179\233\160\173
-- =====================================================================
K.asteroid = {
    cast = function(c)
        local s, sty = c.s, c.S
        local x, y, z, r = c.tx, c.ty, c.z, s.r * c.rg
        local fall = s.fall or 1.7
        local size = s.size or 560
        local ox, oy = -620, -1500                                             -- \229\190\158\231\149\171\233\157\162\229\183\166\228\184\138\232\167\146\230\150\156\232\145\151\231\160\184\228\184\139\228\190\134
        ES.safeFor(fall + 1.2)
        FX.sound("asteroid"); FX.dim(fall, 0.17, fall * 0.8, 0.05)
        FX.push({ x = x, y = y, z = z }, 1.05, fall + 0.3, fall, 0.2)
        FX.screen(fall, function(o, k) o.ts, o.tr, o.tg, o.tb = 0.35 * k, 1, 0.55 + sty.c[2] * 0.3, 0.35 + sty.c[3] * 0.4; o.vig = 0.4 * k end)
        FX.add({ life = fall, g0 = function(o, k) flat(T.dark, x, y, z, r * (0.35 + 0.75 * k), 0, 0, 0, 0, 0.75 * k, 1) end, g1 = function(o, k, t) flat(T.rings, x, y, z, r * (1.25 - 0.25 * k), t, sty.c[1], sty.c[2], sty.c[3], 0.65 * (0.6 + 0.4 * sin(t * 14)), 2) end,
        w0 = function(o, k, t)
            local q = k * k
            local sx, sy = at(x, y, z, 30)
            local w = size * (0.26 + 0.74 * q)
            sx, sy = sx + ox * (1 - q), sy + oy * (1 - q)
            spr(T.asteroid, sx, sy, w, w, t * 0.5, 0.86, 0.74, 0.68, 1, floor(t * 3) % 4)
        end, w1 = function(o, k, t)
            local q = k * k
            local sx, sy = at(x, y, z, 30)
            local w = size * (0.26 + 0.74 * q)
            local bx, by = sx + ox * (1 - q), sy + oy * (1 - q)
            local ro = atan2(-oy, -ox) - pi / 2                                    -- \231\129\171\231\132\176\230\156\157\228\190\134\231\154\132\230\150\185\229\144\145\230\139\150
            for i = 0, 4 do local f = floor(t * 26 + i * 6) % 32; local e = (i - 2) * 0.12; spr(T.flame, bx - ox / 1623 * w * 0.12, by - oy / 1623 * w * 0.12, w * 0.92, w * (2.1 + 0.2 * sin(t * 13 + i)), ro + pi + e + pi, sty.c[1], sty.c[2], sty.c[3], 0.75, f, 0.90) end
            spr(T.glow, bx, by, w * 1.9, w * 1.9, 0, sty.c[1], sty.c[2], sty.c[3], 0.55); spr(T.asteroid, bx, by, w, w, t * 0.5, sty.c[1], sty.c[2] * 0.7, sty.c[3] * 0.5, 0.35 + 0.35 * q, floor(t * 3) % 4)
            spr(T.glow, bx - ox / 1623 * w * 0.35, by - oy / 1623 * w * 0.35, w * 0.9, w * 0.9, 0, sty.k[1], sty.k[2], sty.k[3], 0.45 * q)
        end, done = function()
            FX.sound("nuke"); FX.sound("bigboom", x, y, z); FX.sound("deep")
            FX.flash({ 1, 0.96, 0.88 }, 0.95, 0.9); FX.shake(26, 1.8); FX.impactFrame(0.10, sty.k, 1); FX.slow(0.18, 0.28, 0.6)
            FX.sceneHit(x, y, z, r, sty, c.lv)
            for i = 0, 3 do ES.after(i * 0.11, function() FX.wave(x, y, z, r * (1.6 + i * 0.4), 0.9, 1, true); FX.ring(x, y, z, 0.6, r * (1.3 + i * 0.35), 0.9, i % 2 == 0 and sty.c or sty.k, i % 3, 0.95) end) end
            FX.boom(x, y, z, r * 0.62, sty, { sound = false }); FX.sparks(x, y, z, sty, 30, r)
            FX.decal("scorch", x, y, z, r * 0.95, 25, { 1, 1, 1 }, rint(2) - 1, false); FX.decal("crack", x, y, z, r * 1.15, 14, sty.c, rint(4) - 1, true)
            for i = 1, 26 do local a, d = rnd(0, TAU), rnd(0.2, 1); FX.p(col({ tex = T.boulder, f = rint(4) - 1, x = x + cos(a) * d, y = y + sin(a) * d, z = z, up = 20, vx = cos(a) * rnd(3, 11), vy = sin(a) * rnd(3, 11), vz = rnd(220, 560), g = 620, life = rnd(1.1, 1.7), s0 = rnd(26, 74), s1 = 22, rot = rnd(0, TAU), vr = rnd(-9, 9), a = 1, add = false }, { 0.62, 0.52, 0.46 })) end
            for i = 0, 17 do local a = i * TAU / 18; FX.smoke(x + cos(a) * r * 0.5, y + sin(a) * r * 0.5, z, { 0.32, 0.28, 0.26 }, 260, 2.4, 0.6, 20) end
            for _, o in ipairs(Z.near(x, y, z, r)) do local d = sqrt(o.d) / r; ES.after(d * 0.22, function() Z.hurt(o.z, s.dmg * c.w * (1.25 - 0.6 * d), { src = { x = x, y = y }, push = 7, down = true, up = ZombRand(2) == 0, st = s.st or "burn", sec = s.stSec or 5, pow = c.w, c = sty.k }) end) end
            crash(c, x, y, r * 0.75, 9); ES.after(0.2, function() crash(c, x, y, r * 0.95, 7) end)
            if ES.phys then ES.phys.cars(x, y, z, r * 1.2, 6, 1, s.t or c.lv) end
        end })
    end,
    txt = function(s, w) return _L("\229\164\169\231\169\186\230\154\151\228\184\139\228\190\134\239\188\140\228\184\128\233\161\134\229\183\168\229\164\167\231\154\132\233\154\149\230\152\159\231\160\184\229\156\168\233\188\160\230\168\153\232\153\149\239\188\140", 3326) .. N(s.r) .. _L(" \230\160\188\229\133\167\229\130\183\229\174\179 ", 2818) .. D(s, w) .. _L("\239\188\140\231\137\134\227\128\129\230\168\185\227\128\129\230\177\189\232\187\138\229\133\168\233\131\168\230\142\128\233\163\155\227\128\130\228\189\160\232\135\170\229\183\177\228\184\141\230\156\131\229\143\151\229\130\183", 3327) .. stText(s) end,
}
MOVE.asteroid = "crush2"

-- =====================================================================
-- \231\169\186\233\150\147\231\137\162\231\177\160\239\188\154\230\175\143\229\143\170\230\174\173\229\177\141\233\151\156\233\128\178\228\184\128\229\128\139\233\128\143\230\152\142\231\154\132\230\150\185\229\161\138\239\188\140\230\150\185\229\161\138\232\182\138\231\184\174\232\182\138\229\176\143\239\188\140\231\184\174\230\136\144\228\184\128\229\128\139\233\187\158
-- =====================================================================
local function cube(x, y, z, h, H, a, sty, al, lift)
    local P = {}
    for i = 0, 3 do local q = a + i * pi / 2 + pi / 4; P[i + 1] = { x + cos(q) * h * 1.414, y + sin(q) * h * 1.414 } end
    local b, t = {}, {}
    for i = 1, 4 do b[i] = { at(P[i][1], P[i][2], z, lift) }; t[i] = { at(P[i][1], P[i][2], z, lift + H) } end
    for i = 1, 4 do
        local j = i % 4 + 1
        local front = (P[i][1] + P[i][2] + P[j][1] + P[j][2]) / 2 > x + y
        quad(T.glow, t[i][1], t[i][2], t[j][1], t[j][2], b[j][1], b[j][2], b[i][1], b[i][2], sty.c[1], sty.c[2], sty.c[3], (front and 0.34 or 0.20) * al, 0, 0.36, 0.36, 0.64, 0.64)
        for _, e in ipairs({ { b[i], b[j] }, { t[i], t[j] }, { b[i], t[i] } }) do band(T.glow, e[1][1], e[1][2], e[2][1], e[2][2], 15, sty.c[1], sty.c[2], sty.c[3], 0.75 * al); band(T.beamcore, e[1][1], e[1][2], e[2][1], e[2][2], 3.5, sty.k[1], sty.k[2], sty.k[3], al, 0) end
    end
    quad(T.glow, t[1][1], t[1][2], t[2][1], t[2][2], t[3][1], t[3][2], t[4][1], t[4][2], sty.k[1], sty.k[2], sty.k[3], 0.26 * al, 0, 0.36, 0.36, 0.64, 0.64)
end
K.cubes = {
    cast = function(c)
        local s, sty = c.s, c.S
        local x, y, z, r = c.tx, c.ty, c.z, s.r * c.rg
        local l = Z.near(x, y, z, r, s.n or 24)
        if #l == 0 then ES.say(c.p, _L("\233\130\163\232\163\161\230\178\146\230\156\137\230\174\173\229\177\141", 3328), false); return false end
        local hold = s.hold or 0.9
        FX.sound("cubes")
        for i, o in ipairs(l) do ES.after((i - 1) * 0.03, function()
            if o.z:isDead() then return end
            Z.hold(o.z, hold + 0.7, 0)
            local a0, sp = rnd(0, 1.5), rnd(0.3, 0.7) * (i % 2 == 0 and 1 or -1)
            FX.add({ life = hold + 0.42, w1 = function(e, k, t)
                local zx, zy = o.z:getX(), o.z:getY()
                local g = t < 0.16 and back(t / 0.16) or 1
                local q = t > hold and max(0.02, 1 - ((t - hold) / 0.40) ^ 2) or 1
                local a = a0 + t * sp + (1 - q) * 5
                cube(zx, zy, z, 0.46 * g * q, 150 * g * q, a, sty, min(1, t / 0.08), 75 * (1 - q))
                if q < 0.7 then local sx, sy = at(zx, zy, z, 75); spr(T.flare, sx, sy, 200 * (1 - q), 200 * (1 - q), t * 6, sty.k[1], sty.k[2], sty.k[3], 1 - q) end
            end, done = function()
                if o.z:isDead() then return end
                local zx, zy = o.z:getX(), o.z:getY()
                FX.burst(zx, zy, z, 75, 230, sty.k, 0.25); FX.wave(zx, zy, z, 1.6, 0.35, 0.8, false, 75); FX.bits(zx, zy, z, sty, { n = 9, sp = 4, vz = 120, up = 75, size = 16, life = 0.5 }); FX.bits(zx, zy, z, S.blood, { n = 5, sp = 2, vz = 60, up = 70, size = 13, life = 0.6 })
                if i % 2 == 1 then FX.sound("cubepop", zx, zy, z) end
                if i <= 12 then ES.dent(c, zx, zy, 1.1, 0.9) end
                Z.free(o.z); Z.hurt(o.z, s.dmg * c.w, { src = { x = zx + rnd(-0.1, 0.1), y = zy + rnd(-0.1, 0.1) }, down = true, st = s.st, sec = s.stSec, pow = c.w, c = sty.k })
            end })
        end) end
        ES.after(hold + 0.45, function() FX.shake(6, 0.35) end)
    end,
    can = function(c) if #Z.near(c.tx, c.ty, c.z, c.s.r * c.rg, 1) == 0 then ES.say(c.p, _L("\233\130\163\232\163\161\230\178\146\230\156\137\230\174\173\229\177\141", 3328), false); return false end end,
    txt = function(s, w) return _L("\230\138\138 ", 5891) .. N(s.r) .. _L(" \230\160\188\229\133\167\230\156\128\229\164\154 ", 2960) .. (s.n or 24) .. _L(" \233\154\187\230\174\173\229\177\141\229\144\132\233\151\156\233\128\178\228\184\128\229\128\139\231\169\186\233\150\147\230\150\185\229\161\138\239\188\140\230\150\185\229\161\138\231\184\174\230\136\144\228\184\128\229\128\139\233\187\158\239\188\140\229\130\183\229\174\179 ", 3329) .. D(s, w) .. stText(s) end,
}
MOVE.cubes = "clench"

-- =====================================================================
-- \230\191\128\229\133\137\233\153\163\239\188\154\228\184\128\233\157\162\230\191\128\229\133\137\231\185\148\230\136\144\231\154\132\231\182\178\228\190\134\229\155\158\230\142\131
-- =====================================================================
K.lasergrid = {
    cast = function(c)
        local s, sty = c.s, c.S
        local dir, z = c.dir, c.z
        local wide, R = (s.wide or 7) * c.rg ^ 0.5, s.range * c.rg
        local px, py, dx, dy = -sin(dir), cos(dir), cos(dir), sin(dir)
        local pass = s.n or 3
        local sec = R / 9.5
        FX.sound("lasergrid")
        local x0, y0 = c.x + dx * 0.9, c.y + dy * 0.9
        FX.add({ life = pass * sec + 0.35, step = function(o, dt)
            local t = o.t - 0.2
            if t < 0 then return end
            local i = floor(t / sec)
            if i >= pass then return end
            if i ~= o.i then o.i = i; o.once = {}; FX.sound("lasersweep") end
            local k = t / sec - i
            if i % 2 == 1 then k = 1 - k end
            local x, y = x0 + dx * R * k, y0 + dy * R * k
            o.x, o.y = x, y
            for _, q in ipairs(Z.line(x - px * wide / 2, y - py * wide / 2, x + px * wide / 2, y + py * wide / 2, z, 0.55)) do
                if not o.once[q.z] then
                    o.once[q.z] = true
                    FX.burst(q.x, q.y, z, rnd(40, 90), 110, sty.k, 0.18); FX.bits(q.x, q.y, z, sty, { n = 5, sp = 3, vz = 130, g = 420, up = 60, size = 13, life = 0.45 }); FX.bits(q.x, q.y, z, S.blood, { n = 3, sp = 2, vz = 60, up = 60, size = 12, life = 0.5 })
                    Z.hurt(q.z, s.dmg * c.w, { src = { x = x - dx, y = y - dy }, push = 0.6, down = i == pass - 1, st = s.st, sec = s.stSec, pow = c.w, c = sty.k })
                end
            end
            if c.lv >= 7 and ZombRand(100) < 14 then local q = rnd(-0.5, 0.5) * wide; crash(c, x + px * q, y + py * q, 0.8, 4) end
            if ZombRand(100) < 40 then local q = rnd(-0.5, 0.5) * wide; FX.bits(x + px * q, y + py * q, z, sty, { n = 1, sp = 1.5, vz = 60, up = rnd(4, 130), size = 13, life = 0.3 }) end
        end, w1 = function(o, k, t)
            if not o.x then return end
            local a = fade(o, 0.15, 0.25)
            local function line(q1, u1, q2, u2, w)
                local ax, ay = at(o.x + px * q1, o.y + py * q1, z, u1)
                local bx, by = at(o.x + px * q2, o.y + py * q2, z, u2)
                band(T.glow, ax, ay, bx, by, w * 5, sty.c[1], sty.c[2], sty.c[3], 0.6 * a); band(T.beamcore, ax, ay, bx, by, w, sty.k[1], sty.k[2], sty.k[3], a, 0)
            end
            local fl = 0.85 + 0.15 * sin(t * 50)
            for i = 0, 4 do line(-wide / 2, 8 + i * 32, wide / 2, 8 + i * 32, 3.2 * fl) end
            local n = floor(wide / 0.75)
            for i = 0, n do local q = -wide / 2 + wide * i / n; line(q, 2, q, 142, 3.2 * fl) end
            for _, e in ipairs({ -1, 1 }) do local sx, sy = at(o.x + px * wide / 2 * e, o.y + py * wide / 2 * e, z, 70); spr(T.glow, sx, sy, 90, 220, 0, sty.c[1], sty.c[2], sty.c[3], 0.7 * a) end
        end, g1 = function(o, k, t) if o.x then flat(T.glow, o.x, o.y, z, wide * 0.55, 0, sty.c[1], sty.c[2], sty.c[3], 0.35 * fade(o, 0.15, 0.25)) end end })
    end,
    txt = function(s, w) return _L("\230\148\190\229\135\186\228\184\128\233\157\162 ", 3330) .. N(s.wide or 7) .. _L(" \230\160\188\229\175\172\231\154\132\230\191\128\229\133\137\231\182\178\239\188\140\230\156\157\233\188\160\230\168\153\230\150\185\229\144\145\228\190\134\229\155\158\230\142\131 ", 3331) .. (s.n or 3) .. _L(" \232\182\159\239\188\140\230\156\128\233\129\160 ", 3332) .. N(s.range) .. _L(" \230\160\188\239\188\140\230\175\143\232\182\159\229\136\135\229\137\178\229\130\183\229\174\179 ", 3333) .. D(s, w) .. stText(s) end,
}
MOVE.lasergrid = "sweep"

-- =====================================================================
-- \229\164\169\228\185\139\233\142\150\239\188\154\229\141\138\231\169\186\230\137\147\233\150\139\228\184\128\229\128\139\229\128\139\229\133\137\229\156\136\239\188\140\229\176\132\229\135\186\233\142\150\233\143\136\230\138\138\230\174\173\229\177\141\233\135\152\229\156\168\229\142\159\229\156\176\239\188\140\230\156\128\229\190\140\228\184\128\232\181\183\230\148\182\231\183\138
-- =====================================================================
K.chains = {
    cast = function(c)
        local s, sty = c.s, c.S
        local x, y, z, r = c.tx, c.ty, c.z, s.r * c.rg
        local l = Z.near(x, y, z, r, s.n or 12)
        if #l == 0 then ES.say(c.p, _L("\233\130\163\232\163\161\230\178\146\230\156\137\230\174\173\229\177\141", 3328), false); return false end
        local sec = (s.sec or 4) * c.tm
        FX.sound("chains")
        for i, o in ipairs(l) do ES.after((i - 1) * 0.05, function()
            if o.z:isDead() then return end
            Z.hold(o.z, sec + 0.4, 0); FX.skin(o.z, sty, sec, 0.7, { inn = 0.1 })
            local E = {}
            local many = i > 4 and 2 or 3
            for j = 1, many do local a = rnd(0, TAU); E[j] = { x = o.x + cos(a) * rnd(1.6, 2.8), y = o.y + sin(a) * rnd(1.6, 2.8), u = rnd(170, 330), h = rnd(34, 96), d = j * 0.05 } end
            FX.burst(o.x, o.y, z, 66, 120, sty.k, 0.2)
            FX.add({ life = sec + 0.12, w0 = function(e, k, t)
                local zx, zy = o.z:getX(), o.z:getY()
                local a = fade(e, 0.05, 0.12)
                for j = 1, many do local q = E[j]; local g = max(0, min(1, (t - q.d) / 0.12)); if g > 0 then
                    local ax, ay = at(q.x, q.y, z, q.u)
                    local jig = t > sec - 0.35 and rnd(-3, 3) or 0
                    local bx, by = at(zx, zy, z, q.h + jig)
                    bx, by = ax + (bx - ax) * g, ay + (by - ay) * g
                    flow(T.links, ax, ay, bx, by, 22, 0.55 + sty.k[1] * 0.45, 0.55 + sty.k[2] * 0.45, 0.55 + sty.k[3] * 0.45, a, 0, 0, 0)
                end end
            end, w1 = function(e, k, t)
                local zx, zy = o.z:getX(), o.z:getY()
                local a = fade(e, 0.05, 0.12)
                for j = 1, many do local q = E[j]
                    local ax, ay = at(q.x, q.y, z, q.u)
                    local g = max(0, min(1, (t - q.d) / 0.12))
                    local gs = min(1, t / 0.1) * (t > 0.5 and max(0.62, 1 - (t - 0.5) * 0.6) or 1); spr(T.rings, ax, ay, 66 * gs, 40 * gs, 0, sty.c[1], sty.c[2], sty.c[3], 0.85 * a, 2); spr(T.swirl, ax, ay, 54 * gs, 32 * gs, 0, sty.k[1], sty.k[2], sty.k[3], 0.45 * a, 0); spr(T.glow, ax, ay, 92 * gs, 60 * gs, 0, sty.c[1], sty.c[2], sty.c[3], 0.42 * a)
                    if g > 0 then local bx, by = at(zx, zy, z, q.h); bx, by = ax + (bx - ax) * g, ay + (by - ay) * g; band(T.glow, ax, ay, bx, by, 26, sty.c[1], sty.c[2], sty.c[3], (0.22 + 0.5 * max(0, 1 - t / 0.4) + (t > sec - 0.35 and 0.5 or 0)) * a) end
                end
            end, done = function()
                if o.z:isDead() then return end
                local zx, zy = o.z:getX(), o.z:getY()
                FX.burst(zx, zy, z, 66, 240, sty.k, 0.3); FX.bits(zx, zy, z, sty, { n = 12, sp = 4, vz = 150, g = 300, up = 66, size = 16, life = 0.6 }); FX.wave(zx, zy, z, 1.8, 0.35, 0.7, false, 66)
                if i % 2 == 1 then FX.sound("chainsnap", zx, zy, z) end
                Z.free(o.z); Z.hurt(o.z, s.dmg * c.w, { src = { x = zx, y = zy + 0.1 }, down = true, st = s.st, sec = s.stSec, pow = c.w, c = sty.k })
            end })
        end) end
        ES.after(sec, function() FX.shake(7, 0.4) end)
    end,
    can = function(c) if #Z.near(c.tx, c.ty, c.z, c.s.r * c.rg, 1) == 0 then ES.say(c.p, _L("\233\130\163\232\163\161\230\178\146\230\156\137\230\174\173\229\177\141", 3328), false); return false end end,
    txt = function(s, w) return _L("\229\141\138\231\169\186\229\176\132\229\135\186\233\142\150\233\143\136\239\188\140\230\138\138 ", 3334) .. N(s.r) .. _L(" \230\160\188\229\133\167\230\156\128\229\164\154 ", 2960) .. (s.n or 12) .. _L(" \233\154\187\230\174\173\229\177\141\233\142\150\228\189\143 ", 3335) .. N(s.sec or 4) .. _L(" \231\167\146\239\188\140\230\156\128\229\190\140\228\184\128\232\181\183\230\148\182\231\183\138\239\188\140\229\130\183\229\174\179 ", 3336) .. D(s, w) .. stText(s) end,
}
MOVE.chains = "clench"

-- =====================================================================
-- \229\145\189\233\129\139\228\186\164\233\159\191\230\155\178\239\188\154\230\143\174\229\139\149\230\140\135\230\143\174\230\163\146\239\188\140\228\184\137\231\159\173\228\184\128\233\149\183\239\188\140\228\184\128\228\184\139\230\175\148\228\184\128\228\184\139\233\135\141
-- =====================================================================
K.orchestra = {
    cast = function(c)
        local s, sty, p = c.s, c.S, c.p
        local r = s.r * c.rg
        local rounds = s.n or 2
        local BEAT = { 0.00, 0.19, 0.38, 0.60 }
        local bar = 1.45
        local sec = rounds * bar + 0.5
        FX.sound("orchestra"); FX.skin(p, sty, sec, 0.8, { inn = 0.1, wave = 8 })
        if rounds > 1 then for i = 1, rounds - 1 do ES.after(i * bar, function() FX.sound(i % 2 == 1 and "orchestra2" or "orchestra") end) end end
        -- \228\186\148\231\183\154\232\173\156\231\185\158\232\145\151\228\186\186\232\189\137\239\188\140\233\159\179\231\172\166\233\160\134\232\145\151\232\173\156\231\183\154\229\190\128\229\164\150\233\163\155
        FX.add({ life = sec, w1 = function(o, k, t)
            local a = fade(o, 0.2, 0.4)
            local x, y, z = p:getX(), p:getY(), p:getZ()
            for j = 0, 4 do
                local lx, ly
                for i = 0, 22 do
                    local q = i / 22 * TAU * 0.92 + t * 1.9
                    local rr = 1.7 + 0.5 * sin(q * 2 + t * 3)
                    local sx, sy = at(x + cos(q) * rr, y + sin(q) * rr, z, 46 + j * 13 + 26 * sin(q * 1.5 + t * 2.4))
                    if lx then band(T.glow, lx, ly, sx, sy, 8, sty.c[1], sty.c[2], sty.c[3], 0.8 * a); band(T.beamcore, lx, ly, sx, sy, 2, sty.k[1], sty.k[2], sty.k[3], 0.9 * a, 0) end
                    lx, ly = sx, sy
                end
            end
        end })
        local nn = 0
        ES.during(sec, function(dt, t) if t >= nn then nn = t + 0.06; local a = rnd(0, TAU); local v = rnd(3, 6); FX.p(col({ tex = T.bits, f = 12 + ZombRand(2), x = p:getX() + cos(a) * 1.4, y = p:getY() + sin(a) * 1.4, z = p:getZ(), up = rnd(40, 110), vx = cos(a) * v, vy = sin(a) * v, vz = rnd(10, 60), life = 0.9, s0 = 34, s1 = 26, rot = rnd(-0.4, 0.4), vr = rnd(-1, 1), a = 0.95 }, ZombRand(2) == 0 and sty.c or sty.k)) end return p:isDead() end)
        for m = 0, rounds - 1 do for i, b in ipairs(BEAT) do ES.after(m * bar + b + 0.06, function()
            if p:isDead() then return end
            local x, y, z = p:getX(), p:getY(), p:getZ()
            local long = i == 4
            local q = r * (long and 1 or 0.55 + i * 0.08)
            local d = s.dmg * (long and 2.2 or 0.6)
            FX.wave(x, y, z, q * 1.15, long and 0.75 or 0.4, long and 1 or 0.6, true); FX.ring(x, y, z, 0.4, q, long and 0.65 or 0.38, sty.c, long and 2 or 0, 0.95); FX.ring(x, y, z, 0.4, q * 1.1, long and 0.75 or 0.45, sty.k, 1, 0.7); FX.shake(long and 11 or 4, long and 0.6 or 0.18); FX.kick(0, long and 0.9 or 0.35, long and 1 or 0.6)
            if long then FX.sceneHit(x, y, z, r, sty, c.lv); FX.pillar(x, y, z, 90, 620, 0.7, sty, { follow = p }) end
            for _, o in ipairs(Z.near(x, y, z, q)) do ES.after(sqrt(o.d) / q * 0.16, function() Z.hurt(o.z, d * c.w, { src = { x = x, y = y }, push = long and 4.5 or 0.7, down = long or i == 2, st = long and s.st or nil, sec = s.stSec, pow = c.w, c = sty.k }) end) end
            if long then crash(c, x, y, r * 0.75, 6) end
        end) end end
    end,
    txt = function(s, w) return _L("\230\140\135\230\143\174\228\184\128\230\174\181\228\184\137\231\159\173\228\184\128\233\149\183\231\154\132\227\128\140\229\145\189\233\129\139\227\128\141\239\188\140\229\133\177 ", 3337) .. (s.n or 2) .. _L(" \229\176\143\231\175\128\239\188\140\230\175\143\229\128\139\233\159\179\233\131\189\233\156\135\233\150\139\229\145\168\229\156\141\239\188\140\231\159\173\233\159\179\229\130\183\229\174\179 ", 3338) .. D(s, w * 0.6) .. _L("\239\188\140\233\149\183\233\159\179 ", 3339) .. N(s.r) .. _L(" \230\160\188\229\133\167\229\130\183\229\174\179 ", 2818) .. D(s, w * 2.2) .. _L(" \228\184\166\229\133\168\233\131\168\230\142\128\233\163\155", 3340) .. stText(s) end,
}
MOVE.orchestra = "conduct"
ES.KEEP.orchestra = function(s) return (s.n or 2) * 1.45 + 0.3 end
