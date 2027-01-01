-- =====================================================================
--  \232\182\133\232\131\189\229\138\155 \194\183 \231\172\172\228\186\140\230\137\185\229\139\149\228\189\156\239\188\136\228\184\139\239\188\137\239\188\154\231\169\186\232\165\178\227\128\129\230\160\184\231\136\134\227\128\129\232\144\172\229\175\182\228\185\139\229\186\171\227\128\129\233\160\152\229\159\159\229\177\149\233\150\139\227\128\129\230\176\180\229\162\168\227\128\129\230\152\142\230\156\136\227\128\129\230\163\139\229\177\128\227\128\129\230\153\130\233\144\152\229\161\148\227\128\129\229\164\169\233\190\141\227\128\129\232\170\133\228\187\153\229\138\141\233\153\163\227\128\129\233\142\174\233\173\130\233\144\152\227\128\129\231\181\178\231\183\154\227\128\129\229\164\169\231\156\188\227\128\129\233\172\188\233\150\128\227\128\129\232\147\174\232\135\186
--  Project Zomboid B42 -- \229\150\174\230\169\159\227\128\129\232\129\175\230\169\159\233\131\189\232\131\189\231\148\168
-- =====================================================================
local ES = Esper
if not ES or not ES.wonder then return end
local FX, Z, K, W = ES.fx, ES.z, ES.kinds, ES.wonder
local T, S = FX.T, FX.S
local floor, sin, cos, sqrt, abs, max, min, atan2, pi = math.floor, math.sin, math.cos, math.sqrt, math.abs, math.max, math.min, math.atan2, math.pi
local TAU = pi * 2
local rnd, rint = FX.rnd, FX.rint
local at, spr, flat, band, col, fade, cycle, film = FX.at, FX.spr, FX.flat, FX.band, FX.col, FX.fade, FX.cycle, FX.film
local N, D = ES.txtN, ES.txtD
local area, crash, impact, shoot, spots, sang = ES.area, ES.crash, ES.impact, ES.shoot, W.spots, ES.sang
local clamp = ES.clamp
local function src(c) return { x = c.p:getX(), y = c.p:getY() } end
local function stText(s) return s.st and _L("\239\188\140\233\153\132\229\184\182", 2791) .. (Z.StName[s.st] or s.st) .. (s.stSec and " " .. s.stSec .. _L(" \231\167\146", 2757) or "") or "" end
local function ease(k) return k * k * (3 - 2 * k) end

-- =====================================================================
-- \231\169\186\232\165\178\239\188\154\232\189\159\231\130\184\230\169\159\229\190\158\233\160\173\233\160\130\233\163\155\233\129\142\239\188\140\228\184\128\232\183\175\228\184\159\231\130\184\229\189\136
-- =====================================================================
K.airstrike = {
    cast = function(c)
        local s = c.s
        local dx, dy = cos(c.dir), sin(c.dir)
        local n, gap, spd, H = s.n, s.gap or 1.55, 15, 430
        local len = (n - 1) * gap
        local x0, y0 = c.tx - dx * len / 2, c.ty - dy * len / 2
        FX.sound("jet"); FX.text(c.x, c.y, c.z, _L("\231\169\186\232\165\178\232\173\166\229\160\177", 3198), { 1, 0.5, 0.35 }, true)
        FX.add({ life = 1.5, g1 = function(o, k, t) for i = 0, n - 1 do flat(T.rings, x0 + dx * gap * i, y0 + dy * gap * i, c.z, s.r * 0.8, t * 2, 1, 0.25, 0.15, (0.5 + 0.4 * sin(t * 16)) * fade(o, 0.2, 0.3), 2) end end })
        local wings = s.planes or 1
        for w = 1, wings do ES.after((w - 1) * 0.55, function()
            local off = (w - (wings + 1) / 2) * 3.2
            local lead = 19
            local ox, oy = -dy * off, dx * off
            local life = (lead * 2 + len) / spd
            FX.add({ life = life, g0 = function(o, k, t)
                local p = t * spd - lead
                flat(T.plane, x0 + dx * p + ox, y0 + dy * p + oy, c.z, 3.4, c.dir + pi, 0, 0, 0, 0.36)
            end, w0 = function(o, k, t)
                local p = t * spd - lead
                -- \233\163\155\230\169\159\230\156\172\233\171\148\229\156\168\229\141\138\231\169\186\239\188\140\231\148\168\229\156\176\233\157\162\231\154\132\233\128\143\232\166\150\231\149\171\239\188\140\231\156\139\232\145\151\230\137\141\230\152\175\229\185\179\232\145\151\233\163\155\233\129\142\229\142\187
                flat(T.plane, x0 + dx * p + ox, y0 + dy * p + oy, c.z, 3.4, c.dir + pi, 0.62, 0.68, 0.72, 1, 0, H)
            end, w1 = function(o, k, t)
                local p = t * spd - lead
                for _, e in ipairs({ -1, 1 }) do
                    local x, y = x0 + dx * (p - 1.9) + ox - dy * e * 0.9, y0 + dy * (p - 1.9) + oy + dx * e * 0.9
                    local ax, ay = at(x, y, c.z, H)
                    local bx, by = at(x - dx * 3, y - dy * 3, c.z, H)
                    band(T.glow, ax, ay, bx, by, 26, 1, 0.7, 0.35, 0.7)
                end
            end })
            for i = 0, n - 1 do ES.after((lead + i * gap) / spd - 0.34, function()
                local x, y = x0 + dx * gap * i + ox + rnd(-0.4, 0.4), y0 + dy * gap * i + oy + rnd(-0.4, 0.4)
                if i % 3 == 0 then FX.sound("whistle", x, y, c.z) end
                FX.add({ life = 0.62, w0 = function(o, k, t)
                    local sx, sy = at(x - dx * (1 - k) * 3, y - dy * (1 - k) * 3, c.z, H * (1 - k * k))
                    spr(T.bombs, sx, sy, 34, 68, (1 - k) * 1.3 * (dx - dy > 0 and 1 or -1), 0.60, 0.66, 0.60, 1, 0, 1)
                end, g0 = function(o, k) flat(T.dark, x, y, c.z, 0.5 * k, 0, 0, 0, 0, 0.5 * k, 0) end, done = function()
                    FX.boom(x, y, c.z, s.r, S.fire, { sound = false }); FX.sound(i % 2 == 0 and "bigboom" or "boom", x, y, c.z)
                    area(c, x, y, s.r, s.dmg, { push = 3, down = true }); crash(c, x, y, s.r, 5)
                end })
            end) end
        end) end
    end,
    txt = function(s, w) return _L("\229\145\188\229\143\171", 3199) .. ((s.planes or 1) > 1 and " " .. s.planes .. _L(" \230\158\182", 3069) or _L("\228\184\128\230\158\182", 5890)) .. _L("\232\189\159\231\130\184\230\169\159\229\190\158\233\160\173\233\160\130\233\163\155\233\129\142\239\188\140\230\178\191\233\188\160\230\168\153\230\150\185\229\144\145\228\184\159\228\184\139 ", 3200) .. s.n * (s.planes or 1) .. _L(" \233\161\134\231\130\184\229\189\136\239\188\140\230\175\143\233\161\134 ", 3201) .. N(s.r) .. _L(" \230\160\188\229\133\167\229\130\183\229\174\179 ", 2818) .. D(s, w) .. stText(s) end,
}

-- =====================================================================
-- \230\160\184\231\136\134
-- =====================================================================
K.nuke = {
    cast = function(c)
        local s = c.s
        local x, y, z, r = c.tx, c.ty, c.z, s.r * c.rg
        FX.sound("rankup"); FX.sound("whistle", x, y, z)
        FX.text(x, y, z, "3", { 1, 0.4, 0.3 }, true); ES.after(0.3, function() FX.text(x, y, z, "2", { 1, 0.4, 0.3 }, true) end); ES.after(0.6, function() FX.text(x, y, z, "1", { 1, 0.4, 0.3 }, true) end)
        FX.add({ life = 0.95, g1 = function(o, k, t) flat(T.rings, x, y, z, r * (1.3 - k), t * 3, 1, 0.3, 0.1, 0.9, 2); flat(T.circles, x, y, z, r * 0.5, -t * 2, 1, 0.4, 0.1, 0.8, 15) end,
            w0 = function(o, k) local sx, sy = at(x, y, z, 1300 * (1 - k * k)); spr(T.bombs, sx, sy, 64, 128, sin(k * 20) * 0.04, 0.55, 0.60, 0.50, 1, 0, 1) end,
            done = function()
                ES.safeFor(3)
                FX.sound("nuke"); FX.sound("deep")
                FX.flash({ 1, 1, 0.94 }, 1, 1.3); FX.shake(26, 2.6)
                -- \229\133\136\230\152\175\231\133\167\228\186\174\228\184\128\229\136\135\231\154\132\229\188\183\229\133\137\239\188\136\230\149\180\229\128\139\231\149\171\233\157\162\229\143\141\232\137\178\228\184\128\228\184\139\239\188\137\239\188\140\229\134\141\230\152\175\232\161\157\230\147\138\230\179\162\227\128\129\231\134\177\230\181\170\227\128\129\232\152\145\232\143\135\233\155\178
                FX.screen(0.22, function(P, k) P.inv, P.r1, P.r2 = 1 - k, 3, 0; P.cx, P.cy = FX.frac(x, y, z, 0) end)
                FX.screen(5, function(P, k) local q = (1 - k) ^ 2; P.ts, P.tr, P.tg, P.tb, P.vig = 0.55 * q, 1, 0.62, 0.30, 0.5 * q end)
                ES.after(0.1, function() FX.wave(x, y, z, r * 2.4, 1.3, 1, true) end); ES.after(0.4, function() FX.wave(x, y, z, r * 2.6, 1.4, 0.7, true) end)
                for i = 0, 3 do ES.after(0.1 + i * 0.14, function() FX.ring(x, y, z, 1, r * (1.8 + i * 0.3), 1.1, i % 2 == 0 and { 1, 0.75, 0.4 } or { 1, 1, 0.9 }, i % 3, 0.9) end) end
                FX.light(x, y, z, { 1, 0.75, 0.4 }, 24, 4)
                local size = 250 + r * 64
                local flip = rint(2) == 1 and -1 or 1
                FX.add({ life = 5.2, g0 = function(o, k, t) flat(T.scorch, x, y, z, r * 1.15, 0.6, 1, 1, 1, 0.95 * min(1, t * 2)) end, w0 = function(o, k, t)
                    local sx, sy = at(x, y, z, 0)
                    film(T.nukesmoke, sx, sy, size * flip, size * 1.125, 0, 0.60, 0.53, 0.48, 1, k * 47, 0.745)
                end, w1 = function(o, k, t)
                    local sx, sy = at(x, y, z, 0)
                    film(T.nuke, sx, sy, size * flip, size * 1.125, 0, 1, 0.38, 0.08, 1, k * 47, 0.745); film(T.nukecore, sx, sy, size * flip, size * 1.125, 0, 1, 0.84, 0.46, 0.95, k * 47, 0.745)
                    local v = max(0, 1 - t / 2.2)
                    spr(T.glow, sx, sy - size * 0.45, size * 1.6, size * 1.5, 0, 1, 0.5, 0.15, 0.55 * v)
                    if t < 3.2 then FX.bend(5, x, y, z, size * 0.4, r * 0.8, 0.8 * (1 - t / 3.2), 0.8) end
                end })
                -- \232\144\189\231\129\176
                ES.every(0.05, 80, function() local a, d = rnd(0, TAU), r * 1.6 * sqrt(ZombRandFloat(0, 1)); FX.p(col({ tex = T.glow, x = x + cos(a) * d, y = y + sin(a) * d, z = z, up = rnd(180, 420), vx = rnd(-0.3, 0.3), vy = rnd(-0.3, 0.3), vz = rnd(-95, -50), life = rnd(1.6, 3), s0 = rnd(5, 10), s1 = 4, a = 0.8, add = false }, { 0.35, 0.33, 0.31 })) end)
                FX.sparks(x, y, z, S.fire, 26, r * 0.7)
                for _, o in ipairs(Z.near(x, y, z, r)) do ES.after(sqrt(o.d) / r * 0.35, function() Z.hurt(o.z, s.dmg * c.w * (1.2 - 0.6 * sqrt(o.d) / r), { src = { x = x, y = y }, push = 8, down = true, up = ZombRand(2) == 0, st = "burn", sec = 8, pow = c.w, c = S.fire.k }) end) end
                crash(c, x, y, r * 0.85, 9); ES.after(0.3, function() crash(c, x, y, r * 0.95, 7) end)
                if ES.phys then ES.phys.cars(x, y, z, r * 1.3, 7, 1, s.t or c.lv) end
                -- \232\188\187\229\176\132\239\188\154\231\149\153\229\156\168\229\142\159\229\156\176\231\154\132\231\182\160\229\133\137
                local nd = 0
                ES.after(1.5, function() ES.during(s.rad or 9, function(dt, t)
                    if t < nd then return end
                    nd = t + 0.5
                    for _ = 1, 4 do local a, d = rnd(0, TAU), r * 0.8 * sqrt(ZombRandFloat(0, 1)); FX.mist(x + cos(a) * d, y + sin(a) * d, z, { 0.45, 0.75, 0.20 }, 190, 1.6, 0.32); FX.bits(x + cos(a) * d, y + sin(a) * d, z, S.acid, { n = 1, sp = 0.3, vz = 60, g = 0, up = 10, size = 14, life = 1.2 }) end
                    for _, o in ipairs(Z.near(x, y, z, r * 0.85)) do Z.hurt(o.z, s.dmg * 0.06 * c.w, { dot = true, c = S.acid.k }) end
                end) end)
            end })
    end,
    txt = function(s, w) return _L("\229\156\168\233\188\160\230\168\153\232\153\149\229\188\149\231\136\134\228\184\128\233\161\134\230\160\184\229\189\136\239\188\154\229\188\183\229\133\137\227\128\129\232\161\157\230\147\138\230\179\162\227\128\129\229\185\190\229\141\129\231\177\179\233\171\152\231\154\132\232\152\145\232\143\135\233\155\178\239\188\140", 3202) .. N(s.r) .. _L(" \230\160\188\229\133\167\229\130\183\229\174\179 ", 2818) .. D(s, w) .. _L("\239\188\140\231\137\134\227\128\129\230\168\185\227\128\129\230\177\189\232\187\138\229\133\168\233\131\168\230\142\128\233\163\155\239\188\140\231\149\153\228\184\139 ", 3203) .. N(s.rad or 9) .. _L(" \231\167\146\231\154\132\232\188\187\229\176\132\229\141\128\227\128\130\228\189\160\232\135\170\229\183\177\228\184\141\230\156\131\229\143\151\229\130\183", 3204) end,
}

-- =====================================================================
-- \232\144\172\229\175\182\228\185\139\229\186\171\239\188\154\229\141\138\231\169\186\230\137\147\233\150\139\228\184\128\230\137\135\230\137\135\233\135\145\232\137\178\231\154\132\233\150\128\239\188\140\229\176\132\229\135\186\229\144\132\231\168\174\229\133\181\229\153\168
-- =====================================================================
K.treasury = {
    cast = function(c)
        local s = c.s
        local sec, r = s.sec * c.tm, s.r * c.rg
        local G = { c = { 1, 0.74, 0.24 }, k = { 1, 0.95, 0.70 }, bits = { 57, 56, 10 } }
        FX.sound("holy"); FX.sound("swords")
        local L = {}
        local dx, dy = cos(c.dir), sin(c.dir)
        for i = 1, s.n do
            local row = (i - 1) % 3                                                   -- \228\184\137\230\142\146\230\137\135\233\157\162\239\188\140\232\182\138\233\171\152\232\182\138\233\157\160\229\190\140
            local a = floor((i - 1) / 3) - (floor((s.n - 1) / 3)) / 2 + (row % 2) * 0.5 - 0.25
            local back = 0.9 + row * 0.55 + abs(a) * 0.18
            L[i] = { x = c.x - dx * back - dy * a * 1.35, y = c.y - dy * back + dx * a * 1.35, up = 125 + row * 112 + rnd(-10, 10), dl = i * 0.05, next = 0.35 + rnd(0, 0.5), f = rint(8) - 1, s = rnd(0.85, 1.2) }
        end
        table.sort(L, function(a, b) return a.x + a.y < b.x + b.y end)
        local function fireOne(q, t)
            local tx, ty = ES.aimNow(c)
            local l = Z.near(tx, ty, c.z, r)
            if #l > 0 then local o = l[rint(#l)]; tx, ty = o.x, o.y else tx, ty = tx + rnd(-r, r) * 0.6, ty + rnd(-r, r) * 0.6 end
            local f, u0 = q.f, q.up
            FX.sound("arrow", q.x, q.y, c.z)
            FX.add({ life = 0.2, w0 = function(o, k)
                local sx, sy = at(q.x + (tx - q.x) * k, q.y + (ty - q.y) * k, c.z, u0 * (1 - k) + 20 * k)
                local ex, ey = at(tx, ty, c.z, 20)
                local bx, by = at(q.x, q.y, c.z, u0)
                spr(T.arms, sx, sy, 74, 148, atan2(ey - by, ex - bx) + pi / 2, 1, 0.92, 0.70, 1, f)
            end, w1 = function(o, k)
                local bx, by = at(q.x + (tx - q.x) * max(0, k - 0.5), q.y + (ty - q.y) * max(0, k - 0.5), c.z, u0 + (20 - u0) * max(0, k - 0.5))
                local sx, sy = at(q.x + (tx - q.x) * k, q.y + (ty - q.y) * k, c.z, u0 * (1 - k) + 20 * k)
                band(T.beam, bx, by, sx, sy, 60, 1, 0.75, 0.25, 0.9, 0); band(T.beamcore, bx, by, sx, sy, 26, 1, 1, 0.8, 0.9, 0)
            end, done = function()
                FX.burst(tx, ty, c.z, 14, 150, G.k, 0.18); FX.ring(tx, ty, c.z, 0.1, 1.5, 0.3, G.c, 0, 0.8); FX.bits(tx, ty, c.z, G, { n = 5, sp = 3, vz = 150, size = 14, up = 8 }); FX.shake(2.4, 0.14)
                FX.sound(rint(3) == 1 and "impact" or "slash", tx, ty, c.z)
                area(c, tx, ty, s.area or 1.3, s.dmg, { push = 1.8, down = true }); if ZombRand(4) == 0 then crash(c, tx, ty, 1.2, 3) end
                -- \229\133\181\229\153\168\230\150\156\230\143\146\229\156\168\229\156\176\228\184\138\239\188\140\233\129\142\228\184\128\230\156\131\229\133\146\229\140\150\230\136\144\233\135\145\229\133\137
                local rot = pi + rnd(-0.45, 0.45)
                FX.add({ life = 1.5, w0 = function(o, k) local sx, sy = at(tx, ty, c.z, -6); spr(T.arms, sx, sy, 66, 132, rot, 1, 0.92, 0.70, 1 - k * k, f, 0.12) end })
            end })
            q.f = rint(8) - 1
        end
        FX.add({ life = sec + 0.4, step = function(o, dt)
            for _, q in ipairs(L) do if o.t > q.next + q.dl and o.t < sec then q.next = o.t - q.dl + (s.gap or 0.5) * rnd(0.8, 1.25); fireOne(q, o.t); q.out = -0.25 end; q.out = min(1, (q.out or 0) + dt / (s.gap or 0.5)) end
        end, w0 = function(o, k, t)
            for _, q in ipairs(L) do
                local e = clamp((t - q.dl) / 0.3, 0, 1) * clamp((o.life - t) / 0.35, 0, 1)
                if e > 0 then local sx, sy = at(q.x, q.y, c.z, q.up); spr(T.dark, sx, sy, 150 * q.s * e, 140 * q.s * e, 0, 0.18, 0.09, 0, 0.78 * e, 0); spr(T.swirl, sx, sy, 112 * q.s * e, 104 * q.s * e, t * 2 + q.up, 0.95, 0.62, 0.15, 0.85 * e, 0); spr(T.rings, sx, sy, 122 * q.s * e, 114 * q.s * e, 0, 1, 0.74, 0.26, 0.95 * e, 0) end
                if e > 0 and (q.out or 0) > 0 then                                                   -- \229\133\181\229\153\168\229\190\158\233\150\128\232\163\161\230\133\162\230\133\162\230\142\162\229\135\186\233\160\173
                    local tx, ty = c.tx, c.ty
                    local sx, sy = at(q.x, q.y, c.z, q.up)
                    local ex, ey = at(tx, ty, c.z, 20)
                    local ang = atan2(ey - sy, ex - sx)
                    local p = 58 * q.out
                    local tex, uv = FX.tex(T.arms), T.arms.uv[q.f]
                    if tex then                                                                       -- \229\143\170\231\149\171\230\142\162\229\135\186\228\190\134\231\154\132\233\130\163\228\184\128\230\136\170
                        local ca, sa = cos(ang), sin(ang)
                        local hw = 30
                        local nx, ny = -sa * hw, ca * hw
                        local fx, fy = sx + ca * p, sy + sa * p
                        getRenderer():renderPoly(tex, fx + nx, fy + ny, fx - nx, fy - ny, sx - nx, sy - ny, sx + nx, sy + ny, 1, 0.92, 0.70, e, uv[3], uv[2], uv[1], uv[2], uv[1], uv[2] + (uv[4] - uv[2]) * p / 120, uv[3], uv[2] + (uv[4] - uv[2]) * p / 120)
                    end
                end
            end
        end, w1 = function(o, k, t)
            for i, q in ipairs(L) do
                local e = clamp((t - q.dl) / 0.3, 0, 1) * clamp((o.life - t) / 0.35, 0, 1)
                if e > 0 then
                    local sx, sy = at(q.x, q.y, c.z, q.up)
                    local w = 116 * q.s * e
                    for j = 0, 2 do local g = (t * 0.7 + j / 3 + i * 0.13) % 1; spr(T.rings, sx, sy, w * (0.3 + g), w * (0.3 + g) * 0.92, 0, 1, 0.72, 0.22, (1 - g) * e * 0.55, 0) end
                    spr(T.glow, sx, sy, w * 1.3, w * 1.3, 0, 1, 0.6, 0.12, 0.26 * e)
                end
            end
        end })
    end,
    txt = function(s, w) return _L("\232\186\171\229\190\140\231\154\132\229\141\138\231\169\186\230\137\147\233\150\139 ", 3205) .. s.n .. _L(" \230\137\135\233\135\145\232\137\178\231\154\132\233\150\128\239\188\140", 3206) .. N(s.sec) .. _L(" \231\167\146\229\133\167\229\144\132\231\168\174\229\133\181\229\153\168\230\186\144\230\186\144\228\184\141\230\150\183\229\176\132\229\144\145\233\188\160\230\168\153\232\153\149 ", 3207) .. N(s.r) .. _L(" \230\160\188\239\188\140\230\175\143\230\138\138\229\130\183\229\174\179 ", 3208) .. D(s, w) .. _L("\239\188\140\233\130\138\232\181\176\233\130\138\230\148\190", 3209) .. stText(s) end,
}

-- =====================================================================
-- \233\160\152\229\159\159\229\177\149\233\150\139\239\188\154\232\133\179\228\184\139\232\174\138\230\136\144\230\152\159\231\169\186\239\188\140\232\163\161\233\157\162\231\154\132\228\184\128\229\136\135\232\162\171\231\156\139\228\184\141\232\166\139\231\154\132\230\150\172\230\147\138\229\136\135\231\162\142
-- =====================================================================
K.domain = {
    cast = function(c)
        local s, sty = c.s, c.S
        local r, sec = s.r * c.rg, s.sec * c.tm
        local x, y, z = c.x, c.y, c.z
        FX.sound("gong"); FX.sound("hole")
        W.word(x, y, z, 320, s.word or "void", 300, sty.c, 1.3)
        -- \233\187\145\230\154\151\229\190\158\232\133\179\228\184\139\233\139\170\233\150\139\239\188\140\232\147\139\228\189\143\230\149\180\229\128\139\231\149\171\233\157\162
        FX.add({ life = sec + 1.1, g0 = function(o, k, t)
            local SW, SH = FX.size()
            local v = min(1, t / 0.7) * min(1, (o.life - t) / 0.6)
            local tx, uv = FX.tex(T.space), T.space.uv[0]
            if not tx then return end
            FX.rect(0, 0, SW, SH, { 0, 0, 0.02 }, 0.93 * v)
            local e = uv[3] - uv[1]
            local d = (t * 0.012) % 1
            local h = SW * 0.5
            local top = SH * 0.5 - h * 0.5 - (SH > h and (SH - h) * 0.5 or 0)
            local R = getRenderer()
            local H = max(SH, h)
            R:renderPoly(tx, -SW * d, top, SW * (1 - d), top, SW * (1 - d), top + H, -SW * d, top + H, 0.35 + sty.c[1] * 0.65, 0.35 + sty.c[2] * 0.65, 0.35 + sty.c[3] * 0.65, v, uv[1], uv[2], uv[3], uv[2], uv[3], uv[4], uv[1], uv[4])
            R:renderPoly(tx, SW * (1 - d), top, SW * (2 - d), top, SW * (2 - d), top + H, SW * (1 - d), top + H, 0.35 + sty.c[1] * 0.65, 0.35 + sty.c[2] * 0.65, 0.35 + sty.c[3] * 0.65, v, uv[1], uv[2], uv[3], uv[2], uv[3], uv[4], uv[1], uv[4])
        end, g1 = function(o, k, t)
            local v = min(1, t / 0.7) * min(1, (o.life - t) / 0.6)
            local e = min(1, t / 0.6)
            flat(T.circles, x, y, z, r * e, t * 0.12, sty.c[1], sty.c[2], sty.c[3], 0.65 * v, 10); flat(T.circles, x, y, z, r * 0.55 * e, -t * 0.2, sty.k[1], sty.k[2], sty.k[3], 0.4 * v, sty.circle); flat(T.rings, x, y, z, r * e, 0, sty.c[1], sty.c[2], sty.c[3], 0.9 * v, 0)
        end })
        FX.screen(sec + 1, function(P, k, t) local v = min(1, t / 0.6) * min(1, (sec + 1 - t) / 0.5); P.vig = max(P.vig, 0.55 * v); if t < 0.5 then P.cx, P.cy = FX.frac(x, y, z, 40); P.inv, P.r1, P.r2 = 1 - t / 0.5, t * 3, max(0, t * 3 - 0.3) end end)
        local nd, nl, ns = 0.7, 0.6, 0
        ES.during(sec, function(dt, t)
            if t > 0.4 and t >= ns then ns = t + 0.3; for _, o in ipairs(Z.near(x, y, z, r)) do Z.hold(o.z, 0.7, 0) end end
            while nl <= t do
                nl = nl + 0.035
                local l = Z.near(x, y, z, r)
                local px, py = x + rnd(-r, r) * 0.8, y + rnd(-r, r) * 0.8
                if #l > 0 and ZombRand(4) > 0 then local o = l[rint(#l)]; px, py = o.x, o.y end
                local a, len, u = rnd(0, TAU), rnd(240, 620), rnd(30, 120)
                FX.add({ life = 0.15, w1 = function(o, k) local sx, sy = at(px, py, z, u); local e = 1 - k; spr(T.bits, sx, sy, 16 * e, len, a, 1, 1, 1, e, 57); spr(T.bits, sx, sy, 60 * e, len * 1.15, a, sty.c[1], sty.c[2], sty.c[3], e, 57) end })
            end
            while nd <= t do
                nd = nd + 0.2
                FX.sound(ZombRand(2) == 0 and "slash" or "sever", x + rnd(-4, 4), y + rnd(-4, 4), z); FX.shake(3, 0.15)
                for i, o in ipairs(Z.near(x, y, z, r)) do Z.hurt(o.z, s.dps * 0.2 * c.w, { dot = true, quiet = i > 14, c = sty.k }); if i <= 6 then FX.bits(o.x, o.y, z, S.blood, { n = 2, sp = 2.5, up = 70, size = 10, life = 0.4 }) end end
            end
            return c.p:isDead()
        end, function()
            -- \233\160\152\229\159\159\231\162\142\230\142\137
            FX.sound("glass"); FX.sound("bigboom"); FX.flash(sty.k, 0.4, 0.3); FX.shake(16, 0.6); FX.wave(x, y, z, r * 1.5, 0.7, 1, true)
            ES.during(0.45, function(dt, t) FX.bend(6, x, y, z, 60, r, 1 - t / 0.45, 0.8) end)
            for _, o in ipairs(Z.near(x, y, z, r)) do Z.free(o.z); Z.hurt(o.z, s.dmg * c.w, { src = { x = x, y = y }, push = 6, down = true, up = ZombRand(3) == 0, st = s.st, sec = s.stSec, pow = c.w, c = sty.k }) end
            crash(c, x, y, r * 0.7, 6)
        end)
    end,
    txt = function(s, w) return _L("\229\177\149\233\150\139 ", 3210) .. N(s.r) .. _L(" \230\160\188\231\154\132\231\181\149\229\176\141\233\160\152\229\159\159 ", 3211) .. N(s.sec) .. _L(" \231\167\146\239\188\154\229\164\167\229\156\176\232\174\138\230\136\144\230\152\159\231\169\186\239\188\140\232\163\161\233\157\162\231\154\132\230\174\173\229\177\141\229\133\168\233\131\168\229\174\154\228\189\143\239\188\140\232\162\171\231\156\139\228\184\141\232\166\139\231\154\132\230\150\172\230\147\138\228\184\141\229\129\156\229\136\135\229\137\178\239\188\140\230\175\143\231\167\146\229\130\183\229\174\179 ", 3212) .. D(s, w, "dps") .. _L("\239\188\140\230\156\128\229\190\140\233\160\152\229\159\159\231\162\142\232\163\130\239\188\140\229\134\141\229\130\183\229\174\179 ", 3213) .. D(s, w) .. stText(s) end,
}

-- =====================================================================
-- \230\176\180\229\162\168\239\188\154\228\184\128\231\173\134\228\184\139\229\142\187\239\188\140\229\162\168\232\137\178\231\154\132\229\136\128\229\133\137
-- =====================================================================
local INK = { 0.05, 0.05, 0.07 }
local function inkScreen(sec) FX.screen(sec, function(P, k, t) local v = min(1, t / 0.15) * min(1, (sec - t) / 0.4); P.gray, P.gr, P.keep = 0.85 * v, 3, 0; P.ts, P.tr, P.tg, P.tb = 0.18 * v, 1, 0.97, 0.88 end) end
W.inkScreen = inkScreen
function W.splat(x, y, z, size, life)
    local f, rot = rint(4) - 1, rnd(0, TAU)
    FX.add({ life = life or 6, g0 = function(o, k, t) flat(T.splat, x, y, z, size * min(1, t * 9), rot, INK[1], INK[2], INK[3], 0.92 * min(1, (o.life - t) / 2), f) end })
end
K.inkslash = {
    cast = function(c)
        local s = c.s
        local r = s.r * c.rg
        FX.sound("ink"); inkScreen(1.3 + s.n * 0.1)
        local x, y = c.tx, c.ty
        for i = 1, s.n do ES.after((i - 1) * 0.12, function()
            local a = c.dir + (i % 2 == 0 and 0.75 or -0.75) + rnd(-0.35, 0.35)
            if i == s.n then a = c.dir end
            local L = r * 1.5 * (i == s.n and 1.35 or 1)
            local ax, ay, bx, by = x - cos(a) * L, y - sin(a) * L, x + cos(a) * L, y + sin(a) * L
            local f = rint(4) - 1
            local big = i == s.n and 1.6 or 1
            FX.sound(i == s.n and "sever" or "slash", x, y, c.z)
            FX.add({ life = 0.85, w0 = function(o, k, t)
                local q = min(1, t / 0.10)
                local x1, y1 = at(ax, ay, c.z, 60)
                local x2, y2 = at(ax + (bx - ax) * q, ay + (by - ay) * q, c.z, 60)
                band(T.stroke, x1, y1, x2, y2, 150 * big, INK[1], INK[2], INK[3], t < 0.45 and 0.97 or 0.97 * (1 - (t - 0.45) / 0.4), f, 0, q)
            end })
            for j = -2, 2 do local q = j * 0.42 + rnd(-0.1, 0.1); W.splat(x + cos(a) * L * q, y + sin(a) * L * q, c.z, rnd(0.6, 1.2) * big, 7) end
            for _, o in ipairs(Z.line(ax, ay, bx, by, c.z, 0.9 * big)) do
                FX.add({ life = 0.5, f = rint(4) - 1, w0 = function(q, k) local sx, sy = at(o.x, o.y, c.z, 70); spr(T.splat, sx, sy, 150 * (0.5 + k), 150 * (0.5 + k), o.x * 9, INK[1], INK[2], INK[3], 1 - k, q.f) end })
                Z.hurt(o.z, s.dmg * (i == s.n and 1.6 or 1) * c.w, { src = src(c), push = i == s.n and 3.2 or 0.6, down = i == s.n, st = s.st, sec = s.stSec, pow = c.w, c = { 0.85, 0.85, 0.9 } })
            end
            if i == s.n then crash(c, x, y, r * 0.8, 5); FX.shake(8, 0.3) end
        end) end
    end,
    txt = function(s, w) return _L("\229\164\169\229\156\176\232\164\170\230\136\144\228\184\128\229\188\181\229\174\163\231\180\153\239\188\140\230\143\144\231\173\134\233\128\163\230\143\174 ", 3214) .. s.n .. _L(" \233\129\147\229\162\168\231\151\149\239\188\140\229\162\168\229\136\176\228\185\139\232\153\149\231\154\134\230\150\183\239\188\140\230\175\143\231\173\134\229\130\183\229\174\179 ", 3215) .. D(s, w) .. _L("\239\188\140\230\156\128\229\190\140\228\184\128\231\173\134\230\156\128\233\135\141", 3216) .. stText(s) end,
}
-- \229\162\168\233\190\141\239\188\154\228\184\128\230\162\157\231\148\168\231\173\134\231\149\171\229\135\186\228\190\134\231\154\132\233\190\141\239\188\140\231\185\158\232\145\151\230\149\181\228\186\186\230\184\184\228\184\128\229\156\136\229\134\141\228\191\175\232\161\157\228\184\139\228\190\134
local INKD = { c = { -0.05, -0.05, -0.02 }, k = { 0.1, 0.1, 0.12 } }          -- \229\162\168\232\137\178\231\154\132\233\190\141\239\188\154\229\185\190\228\185\142\229\133\168\233\187\145\239\188\140\229\143\170\231\149\153\228\184\128\233\187\158\233\171\152\229\133\137
K.inkdragon = {
    cast = function(c)
        local s = c.s
        local r = s.r * c.rg
        local x, y = c.tx, c.ty
        local sec = s.sec * c.tm
        FX.sound("ink"); FX.sound("roar"); inkScreen(sec + 0.8)
        W.word(c.x, c.y, c.z, 250, "dragon", 190, INK, 1.2, { ink = true })
        local tr, once, nd = {}, {}, 0
        local function pos(t)
            local k = t / sec
            local a = c.dir + pi + t * 3.1
            if k < 0.72 then return x + cos(a) * r * (1.05 - 0.35 * k), y + sin(a) * r * (1.05 - 0.35 * k), 150 + 90 * sin(t * 2.4) end
            local e = (k - 0.72) / 0.28
            local a2 = c.dir + pi + 0.72 * sec * 3.1
            local d = r * 0.8 * (1 - e)
            local u0 = 150 + 90 * sin(0.72 * sec * 2.4)
            return x + cos(a2 + e * 2) * d, y + sin(a2 + e * 2) * d, (u0 + 190 * sin(e * pi)) * (1 - e * e) + 8
        end
        FX.add({ life = sec, step = function(o, dt)
            local px, py, pu = pos(o.t)
            table.insert(tr, 1, { px, py, pu })
            tr[80] = nil
            if o.t >= nd then
                nd = o.t + 0.14
                for i = 1, #tr, 5 do for _, q in ipairs(Z.near(tr[i][1], tr[i][2], c.z, 1.15, 4)) do Z.hurt(q.z, s.dps * 0.14 * c.w, { src = { x = tr[i][1], y = tr[i][2] }, push = 0.7, c = { 0.85, 0.85, 0.9 } }) end end
                if ZombRand(3) == 0 then W.splat(px + rnd(-0.6, 0.6), py + rnd(-0.6, 0.6), c.z, rnd(0.4, 0.8), 5) end
            end
        end, w0 = function(o, k, t)
            local a = min(1, t / 0.3)
            for i = #tr - 1, 1, -1 do                                                              -- \233\190\141\232\186\171\239\188\154\228\184\128\231\175\128\231\175\128\229\162\168\229\156\152\239\188\140\229\176\190\229\183\180\232\182\138\228\190\134\232\182\138\231\180\176
                local q, p = tr[i], tr[i + 1]
                local w = 118 * (1 - i / 82) * (0.8 + 0.2 * sin(i * 0.9 - t * 9))
                local x1, y1 = at(q[1], q[2], c.z, q[3])
                local x2, y2 = at(p[1], p[2], c.z, p[3])
                if i % 3 == 0 then spr(T.wash, x1, y1, w * 1.7, w * 1.3, i * 0.7, INK[1], INK[2], INK[3], 0.5 * a, i % 4) end
                band(T.stroke, x1, y1, x2 + (x2 - x1) * 1.6, y2 + (y2 - y1) * 1.6, w * 0.8, INK[1], INK[2], INK[3], 0.6 * a, i % 4, 0.05, 0.4)
            end
            local P = {}
            for i = 1, #tr do local sx, sy = at(tr[i][1], tr[i][2], c.z, tr[i][3]); P[i] = { sx, sy } end
            FX.dragon(P, 104, INKD, a, t)
        end, done = function()
            FX.sound("slam", x, y, c.z); FX.sound("bigboom", x, y, c.z); FX.shake(17, 0.6); FX.wave(x, y, c.z, r * 1.7, 0.7, 1, true)
            for i = 1, 10 do local a, d = i * TAU / 10, r * rnd(0.3, 1); W.splat(x + cos(a) * d, y + sin(a) * d, c.z, rnd(1, 2.4), 9) end
            FX.add({ life = 0.6, w0 = function(o, k) local sx, sy = at(x, y, c.z, 50); for i = 0, 3 do spr(T.splat, sx, sy, r * 190 * (0.4 + k), r * 150 * (0.4 + k), i * 1.6, INK[1], INK[2], INK[3], (1 - k) * 0.95, i) end end })
            area(c, x, y, r, s.dmg, { push = 5, down = true, up = true }); crash(c, x, y, r * 0.8, 7)
        end })
    end,
    txt = function(s, w) return _L("\231\149\171\229\135\186\228\184\128\230\162\157\229\162\168\233\190\141\239\188\140\231\185\158\233\188\160\230\168\153\232\153\149 ", 3217) .. N(s.r) .. _L(" \230\160\188\230\184\184\232\181\176 ", 3218) .. N(s.sec) .. _L(" \231\167\146\239\188\140\230\147\166\233\129\142\229\176\177\229\130\183\239\188\140\230\175\143\231\167\146 ", 3219) .. D(s, w, "dps") .. _L("\239\188\140\230\156\128\229\190\140\228\191\175\232\161\157\231\160\184\228\184\139\239\188\140\229\130\183\229\174\179 ", 3220) .. D(s, w) .. stText(s) end,
}

-- =====================================================================
-- \230\152\142\230\156\136 / \232\161\128\230\156\136\239\188\154\228\184\128\232\188\170\229\164\167\230\156\136\228\186\174\229\141\135\232\181\183\228\190\134\239\188\140\230\156\136\229\133\137\228\184\128\233\129\147\233\129\147\232\144\189\228\184\139
-- =====================================================================
K.moon = {
    cast = function(c)
        local s, sty = c.s, c.S
        local sec, r = s.sec * c.tm, s.r * c.rg
        local red = s.red
        local mc = red and { 1, 0.24, 0.20 } or { 0.86, 0.93, 1 }
        FX.sound(red and "eye" or "koto"); FX.sound("deep")
        local SW, SH = FX.size()
        FX.add({ life = sec, w0 = function(o, k, t)
            local v = min(1, t / 0.9) * min(1, (o.life - t) / 0.7)
            local e = 1 - (1 - min(1, t / 1.4)) ^ 3
            local W2, H2 = FX.size()
            local m = min(W2, H2) * 0.42
            local x, y = W2 * 0.5, H2 * (0.42 - 0.24 * e)
            spr(T.moon, x, y, m, m, 0, mc[1], mc[2], mc[3], 0.90 * v)
        end, w1 = function(o, k, t)
            local v = min(1, t / 0.9) * min(1, (o.life - t) / 0.7)
            local e = 1 - (1 - min(1, t / 1.4)) ^ 3
            local W2, H2 = FX.size()
            local m = min(W2, H2) * 0.42
            local x, y = W2 * 0.5, H2 * (0.42 - 0.24 * e)
            spr(T.glow, x, y, m * 2.6, m * 2.6, 0, mc[1], mc[2] * 0.9, mc[3], 0.24 * v); spr(T.rays, x, y, m * 3.4, m * 3.4, t * 0.05, mc[1], mc[2], mc[3], 0.22 * v, 1)
        end })
        FX.screen(sec, function(P, k, t) local v = min(1, t / 0.8) * min(1, (sec - t) / 0.6); if red then P.ts, P.tr, P.tg, P.tb = 0.55 * v, 0.95, 0.24, 0.22 else P.ts, P.tr, P.tg, P.tb = 0.42 * v, 0.45, 0.60, 0.95 end; P.vig = max(P.vig, 0.6 * v) end)
        if s.stats then ES.addBuff(s.id, sec, s.stats, c.w, s.name) end
        local nd = 0.9
        ES.during(sec - 0.4, function(dt, t)
            if t < nd then return c.p:isDead() end
            nd = t + (s.gap or 0.22)
            local x, y, z = c.p:getX(), c.p:getY(), c.p:getZ()
            local l = Z.near(x, y, z, r)
            if #l == 0 then return end
            local o = l[rint(#l)]
            local L = { c = mc, k = { 1, 1, 1 }, bits = { 56, 10, 11 } }
            FX.pillar(o.x, o.y, z, 70, 1000, 0.45, L); FX.ring(o.x, o.y, z, 0.1, 1.7, 0.4, mc, 0, 0.9); FX.bits(o.x, o.y, z, L, { n = 5, sp = 1.6, vz = 170, up = 10, size = 16, life = 0.7 })
            FX.sound(ZombRand(2) == 0 and "sparkle" or "ice", o.x, o.y, z)
            area(c, o.x, o.y, 1.5, s.dmg, { push = 1.2, down = true })
            if s.heal then ES.healPlayer(c.p, s.heal * c.w, true); FX.drain(o.x, o.y, z, c.p, red and S.blood or S.light, 3) end
        end)
    end,
    txt = function(s, w) return (s.red and _L("\228\184\128\232\188\170\232\161\128\230\156\136", 3221) or _L("\228\184\128\232\188\170\230\152\142\230\156\136", 3222)) .. _L("\229\141\135\228\184\138\229\164\169\231\169\186 ", 3223) .. N(s.sec) .. _L(" \231\167\146\239\188\140", 2952) .. (s.red and _L("\232\161\128\229\133\137", 3224) or _L("\230\156\136\229\133\137", 3225)) .. _L("\228\184\141\229\129\156\232\144\189\229\156\168\229\145\168\229\156\141 ", 3226) .. N(s.r) .. _L(" \230\160\188\231\154\132\230\174\173\229\177\141\232\186\171\228\184\138\239\188\140\230\175\143\233\129\147\229\130\183\229\174\179 ", 3227) .. D(s, w) .. (s.heal and _L("\239\188\140\230\175\143\233\129\147\230\129\162\229\190\169\228\189\160 ", 3228) .. N(s.heal * w) .. _L(" \233\187\158\231\148\159\229\145\189", 2768) or "") .. (s.stats and _L("\239\188\140\230\156\159\233\150\147\228\189\160", 3229) .. ES.statText(s.stats, w) or "") .. stText(s) end,
}

-- =====================================================================
-- \230\163\139\229\177\128\239\188\154\229\156\176\233\157\162\232\174\138\230\136\144\230\163\139\231\155\164\239\188\140\230\163\139\229\173\144\229\190\158\229\164\169\228\184\138\232\144\189\228\184\139
-- =====================================================================
K.chess = {
    cast = function(c)
        local s, sty = c.s, c.S
        local r = s.r * c.rg
        local x, y, z = floor(c.tx) + 0.5, floor(c.ty) + 0.5, c.z
        local life = s.n * 0.2 + 3.2
        FX.sound("chess", x, y, z); W.word(x, y, z, 330, "stop", 170, sty.c, 1)
        local R = floor(r)
        FX.add({ life = life, g0 = function(o, k, t)
            for ix = -R, R do for iy = -R, R do
                local d = max(abs(ix), abs(iy))
                local v = clamp(t * 14 - d * 1.3, 0, 1) * clamp((o.life - t) * 3 - d * 0.2, 0, 1)
                if v > 0 then FX.tile(floor(x) + ix, floor(y) + iy, z, (ix + iy) % 2 == 0 and { 0.90, 0.86, 0.76 } or { 0.10, 0.09, 0.10 }, 0.62 * v) end
            end end
        end, g1 = function(o, k, t) flat(T.circles, x, y, z, r * 1.5, 0.785, sty.c[1], sty.c[2], sty.c[3], 0.35 * fade(o, 0.4, 0.5), 9) end })
        for _, o in ipairs(Z.near(x, y, z, r * 1.3)) do Z.hold(o.z, s.n * 0.2 + 1.4, 0) end
        local function drop(px, py, f, size, rr, dmg, last)
            local white = rint(2) == 1 and not last
            local tint = white and { 1, 0.96, 0.86 } or { 0.36, 0.33, 0.36 }
            if last then tint = { 1, 0.82, 0.36 } end
            FX.add({ life = last and 0.42 or 0.28, w0 = function(o, k) local sx, sy = at(px, py, z, -8 + 1100 * (1 - k * k)); spr(T.chess, sx, sy, size * 0.5, size, 0, tint[1], tint[2], tint[3], 1, f, 0.97) end, g0 = function(o, k) flat(T.dark, px, py, z, rr * 0.8 * k, 0, 0, 0, 0, 0.6 * k, 0) end, done = function()
                FX.sound(last and "slam" or "chess", px, py, z); FX.shake(last and 18 or 5, last and 0.6 or 0.2); FX.wave(px, py, z, rr * (last and 2.4 or 1.5), last and 0.7 or 0.3, 0.9, true); FX.ring(px, py, z, 0.1, rr * 1.4, 0.4, sty.c, 1, 0.9)
                for _ = 1, last and 12 or 3 do FX.mist(px + rnd(-rr, rr) * 0.6, py + rnd(-rr, rr) * 0.6, z, { 0.8, 0.76, 0.68 }, 130 + rr * 20, 0.9, 0.45, 6) end
                area(c, px, py, rr, dmg, { push = last and 5 or 1.6, down = true, up = last }); if last then crash(c, px, py, rr, 7); FX.text(px, py, z, _L("\229\176\135\232\187\141", 3230), { 1, 0.85, 0.35 }, true); FX.flash(sty.k, 0.3, 0.25) end
                FX.add({ life = last and 2.2 or 1.4, w0 = function(o, k) local sx, sy = at(px, py, z, -8); spr(T.chess, sx, sy, size * 0.5, size, 0, tint[1], tint[2], tint[3], 1 - k ^ 4, f, 0.97) end })
            end })
        end
        for i = 1, s.n do ES.after(0.35 + i * 0.2, function()
            local l = Z.near(x, y, z, r)
            local px, py = floor(x + rnd(-r, r) * 0.7) + 0.5, floor(y + rnd(-r, r) * 0.7) + 0.5
            if #l > 0 then local o = l[rint(#l)]; px, py = o.x, o.y end
            drop(px, py, i % 2 == 0 and 1 or 2, 190, 1.5, s.dmg)
        end) end
        ES.after(0.6 + s.n * 0.2, function() drop(x, y, 0, 560, r * 0.85, s.dmg * 2.4, true) end)
    end,
    txt = function(s, w) return _L("\230\138\138\233\188\160\230\168\153\232\153\149\231\154\132\229\156\176\233\157\162\232\174\138\230\136\144\230\163\139\231\155\164\239\188\140\232\163\161\233\157\162\231\154\132\230\174\173\229\177\141\228\184\141\232\168\177\229\139\149\239\188\140", 3231) .. s.n .. _L(" \230\158\154\230\163\139\229\173\144\232\144\189\229\173\144\231\132\161\230\130\148\239\188\140\230\175\143\230\158\154\229\130\183\229\174\179 ", 3232) .. D(s, w) .. _L("\239\188\140\230\156\128\229\190\140\229\183\168\229\164\167\231\154\132\231\142\139\232\144\189\228\184\139\227\128\140\229\176\135\232\187\141\227\128\141\239\188\140\229\130\183\229\174\179 ", 3233) .. ES.txtD({ dmg = s.dmg * 2.4 }, w) end,
}

-- =====================================================================
-- \230\153\130\233\144\152\229\161\148\239\188\154\232\133\179\228\184\139\233\139\170\233\150\139\229\183\168\229\164\167\231\154\132\233\144\152\233\157\162\239\188\140\230\140\135\233\135\157\230\142\131\233\129\142\232\170\176\239\188\140\232\170\176\229\176\177\232\128\129\230\173\187
-- =====================================================================
K.clock = {
    cast = function(c)
        local s, sty = c.s, c.S
        local r, sec = s.r * c.rg, s.sec * c.tm
        local x, y, z = c.x, c.y, c.z
        FX.sound("tower"); W.word(x, y, z, 270, "time", 200, sty.c, 1.1)
        local a0 = rnd(0, TAU)
        local turns = s.turns or 2
        local function ang(t) local n = sec * 4; local q = t * 4; local i = floor(q); local e = min(1, (q - i) * 3); return a0 + (i + e * e * (3 - 2 * e)) / n * TAU * turns end                  -- \228\184\128\230\160\188\228\184\128\230\160\188\232\183\179\232\145\151\232\181\176
        FX.add({ life = sec + 0.5, g0 = function(o, k, t)
            local v, g = fade(o, 0.4, 0.5), 1 - (1 - min(1, t / 0.5)) ^ 3
            flat(T.dark, x, y, z, r * 1.15 * g, 0, 0.12, 0.08, 0.02, 0.55 * v, 0); flat(T.clockface, x, y, z, r * g, a0, sty.c[1], sty.c[2], sty.c[3], 0.85 * v, 0)
        end, g1 = function(o, k, t)
            local v, g = fade(o, 0.4, 0.5), 1 - (1 - min(1, t / 0.5)) ^ 3
            flat(T.clockface, x, y, z, r * g, a0, sty.c[1], sty.c[2], sty.c[3], 0.42 * v, 0); flat(T.clockface, x, y, z, r * 1.14 * g, -t * 0.25, sty.c[1], sty.c[2], sty.c[3], 0.5 * v, 3)
            local m = ang(min(t, sec))
            for i = 1, 6 do flat(T.clockface, x, y, z, r * g, m - i * 0.035, sty.c[1], sty.c[2], sty.c[3], 0.28 * v * (1 - i / 7), 2) end
            flat(T.clockface, x, y, z, r * g, m, sty.k[1], sty.k[2], sty.k[3], v, 2); flat(T.clockface, x, y, z, r * g, a0 + (m - a0) / 12, sty.k[1], sty.k[2], sty.k[3], 0.95 * v, 1)
        end })
        local prev, nt, cd = a0, 0, {}
        ES.during(sec, function(dt, t)
            if t >= nt then nt = nt + 0.25; FX.sound(floor(t * 4 + 0.5) % 2 == 0 and "tick1" or "tock1") end
            local m = ang(t)
            -- \232\178\188\229\156\150\231\154\132\227\128\140\228\184\138\227\128\141\233\139\170\229\136\176\229\156\176\228\184\138\228\187\165\229\190\140\230\140\135\232\145\151\228\184\150\231\149\140\231\154\132 -x \230\150\185\229\144\145\239\188\140\230\137\128\228\187\165\229\183\174\229\141\138\229\156\136
            local w0, w1 = prev + pi, m + pi
            prev = m
            for _, o in ipairs(Z.near(x, y, z, r)) do
                Z.give(o.z, "slow", 0.6, 1.4)
                local a = atan2(o.y - y, o.x - x)
                while a < w0 do a = a + TAU end
                while a >= w0 + TAU do a = a - TAU end
                if a <= w1 + 0.06 and t - (cd[o.z] or -9) > 0.6 then
                    cd[o.z] = t
                    FX.burst(o.x, o.y, z, 60, 150, sty.k, 0.2); FX.bits(o.x, o.y, z, sty, { n = 6, sp = 1.2, vz = 120, up = 60, size = 17, life = 0.8 }); FX.sound("ice", o.x, o.y, z)
                    Z.hurt(o.z, s.dmg * c.w, { src = { x = x, y = y }, push = 1, down = true, st = s.st, sec = s.stSec, pow = c.w, c = sty.k })
                end
            end
        end, function()
            FX.sound("gong"); FX.sound("timego"); FX.flash(sty.k, 0.4, 0.4); FX.shake(14, 0.6); FX.wave(x, y, z, r * 1.6, 0.8, 1, true); for i = 0, 2 do ES.after(i * 0.08, function() FX.ring(x, y, z, 0.3, r * 1.3, 0.7, i == 1 and sty.k or sty.c, i, 1) end) end
            area(c, x, y, r, s.dmg * 1.5, { push = 4, down = true }); crash(c, x, y, r * 0.6, 5)
        end)
    end,
    txt = function(s, w) return _L("\232\133\179\228\184\139\233\139\170\233\150\139 ", 3234) .. N(s.r) .. _L(" \230\160\188\231\154\132\229\183\168\229\164\167\233\144\152\233\157\162\239\188\140\232\163\161\233\157\162\231\154\132\230\174\173\229\177\141\232\174\138\230\133\162\239\188\140\230\140\135\233\135\157 ", 3235) .. N(s.sec) .. _L(" \231\167\146\232\189\137 ", 3236) .. (s.turns or 2) .. _L(" \229\156\136\239\188\140\230\142\131\229\136\176\229\176\177\229\143\151 ", 3237) .. D(s, w) .. _L(" \229\130\183\229\174\179\239\188\140\230\149\178\233\159\191\230\153\130\229\134\141\231\136\134\231\153\188\228\184\128\230\172\161 ", 3238) .. ES.txtD({ dmg = s.dmg * 1.5 }, w) .. stText(s) end,
}

-- =====================================================================
-- \229\164\169\233\190\141\239\188\154\228\184\128\230\162\157\233\149\183\233\190\141\229\190\158\233\155\178\232\163\161\233\137\134\228\184\139\228\190\134\239\188\140\232\178\188\232\145\151\229\156\176\233\157\162\230\142\131\233\129\142\229\142\187
-- =====================================================================
K.skydragon = {
    cast = function(c)
        local s, sty = c.s, c.S
        local dx, dy = cos(c.dir), sin(c.dir)
        local rg = s.range * c.rg
        local x0, y0 = c.x + dx * 1.2, c.y + dy * 1.2
        local sec = 0.55 + rg / 15 + 0.5
        FX.sound("roar"); FX.sound("thunder"); W.word(c.x, c.y, c.z, 260, "dragon", 200, sty.c, 1)
        local down, run = 0.55, rg / 15
        local function pos(t)
            if t < down then local e = t / down; return x0 - dx * 5 * (1 - e), y0 - dy * 5 * (1 - e), 70 + 900 * (1 - e) ^ 1.6 end
            if t < down + run then local e = (t - down) / run; return x0 + dx * rg * e - dy * sin(e * 7) * 0.7, y0 + dy * rg * e + dx * sin(e * 7) * 0.7, 74 + sin(e * 9) * 16 end
            local e = (t - down - run) / 0.5
            return x0 + dx * (rg + e * 3), y0 + dy * (rg + e * 3), 74 + 900 * e * e
        end
        local tr, once, nb = {}, {}, 0
        local size = (s.size or 120) * 0.95
        local function path() local P = {}; for i, q in ipairs(tr) do local sx, sy = at(q[1], q[2], c.z, q[3]); P[i] = { sx, sy } end return P end
        FX.add({ life = sec, step = function(o, dt)
            local px, py, pu = pos(o.t)
            table.insert(tr, 1, { px, py, pu })
            tr[90] = nil
            if pu < 130 then
                for _, q in ipairs(Z.near(px, py, c.z, s.width or 2.2)) do if not once[q.z] then
                    once[q.z] = true
                    Z.hurt(q.z, s.dmg * c.w, { src = { x = px - dx, y = py - dy }, push = 5, down = true, up = ZombRand(2) == 0, st = s.st, sec = s.stSec, pow = c.w, c = sty.k })
                    if sty.elec then FX.arc({ x = px, y = py, z = c.z }, { x = q.x, y = q.y, z = c.z }, sty, 34, 0.25, 90, 62) else FX.burst(q.x, q.y, c.z, 66, 150, sty.k, 0.2) end
                end end
                if o.t > nb then nb = o.t + 0.09; crash(c, px, py, 1.9, 6); FX.decal("scorch", px, py, c.z, 1.2, 8, { 1, 1, 1, 0.7 }, rint(2) - 1); FX.shake(8, 0.2); impact(c, px, py, 1.1) end
            end
        end, w0 = function(o, k, t) FX.dragon(path(), size, sty, min(1, t * 5) * clamp((o.life - t) / 0.25, 0, 1), t) end,
        w1 = function(o, k, t)
            local P = path()
            local v = min(1, t * 5) * clamp((o.life - t) / 0.25, 0, 1)
            FX.dragon(P, size, sty, v, t, true)
            for i = 2, #P, 7 do                                          -- \231\186\143\229\156\168\232\186\171\228\184\138\231\154\132\233\155\187\227\128\129\231\129\171
                local q, p = P[i], P[min(#P, i + 1)]
                if sty.elec and (i + floor(t * 20)) % 3 == 0 then spr(T.arc, q[1], q[2], size * 1.7, size * 0.6, i + t * 9, sty.k[1], sty.k[2], sty.k[3], 0.8 * v, floor(t * 30 + i) % 8) end
                if sty.flame then cycle(T.flame, q[1], q[2], size * 0.6, size * 1.2, atan2(q[2] - p[2], q[1] - p[1]) - pi / 2, sty.c[1], sty.c[2], sty.c[3], 0.42 * v, t * 30 + i * 3, 0.95) end
            end
        end })
    end,
    txt = function(s, w) return _L("\228\184\128\230\162\157\233\149\183\233\190\141\229\190\158\233\155\178\231\171\175\230\146\178\228\184\139\228\190\134\239\188\140\232\178\188\232\145\151\229\156\176\233\157\162\230\156\157\233\188\160\230\168\153\230\150\185\229\144\145\230\169\171\230\142\131 ", 3239) .. N(s.range) .. _L(" \230\160\188\239\188\140\229\134\141\232\161\157\229\155\158\229\164\169\228\184\138\239\188\140\232\183\175\228\184\138\231\154\132\228\184\128\229\136\135\233\131\189\232\162\171\230\146\158\233\163\155\239\188\140\229\130\183\229\174\179 ", 3240) .. D(s, w) .. stText(s) end,
}

-- =====================================================================
-- \232\170\133\228\187\153\229\138\141\233\153\163\239\188\154\229\155\155\230\138\138\229\183\168\229\138\141\233\142\174\228\189\143\229\155\155\232\167\146
-- =====================================================================
K.swordgate = {
    cast = function(c)
        local s, sty = c.s, c.S
        local r, sec = s.r * c.rg, s.sec * c.tm
        local x, y, z = c.tx, c.ty, c.z
        FX.sound("swords"); W.word(x, y, z, 340, "sword", 220, sty.c, 1.1)
        FX.circle(x, y, z, r, sec + 0.8, sty, { spin = 0.25, f = 15 })
        local P = {}
        for i = 0, 3 do local a = i * pi / 2; P[i + 1] = { x = x + cos(a) * r, y = y + sin(a) * r, dl = i * 0.12 } end
        table.sort(P, function(a, b) return a.x + a.y < b.x + b.y end)
        for i, q in ipairs(P) do ES.after(q.dl + 0.24, function()
            FX.sound("slam", q.x, q.y, z); FX.shake(9, 0.3); FX.wave(q.x, q.y, z, 3, 0.4, 0.9, true); FX.ring(q.x, q.y, z, 0.1, 2.6, 0.4, sty.c, 2, 1); FX.decal("crack", q.x, q.y, z, 1.6, sec + 5, { 0.05, 0.04, 0.03, 0.9 }, rint(4) - 1)
            for _ = 1, 4 do FX.mist(q.x + rnd(-0.6, 0.6), q.y + rnd(-0.6, 0.6), z, { 0.74, 0.7, 0.62 }, 150, 1, 0.45, 5) end
            area(c, q.x, q.y, 1.8, s.dps * 2, { push = 2.2, down = true }); crash(c, q.x, q.y, 1.6, 5)
        end) end
        FX.add({ life = sec + 0.9, w0 = function(o, k, t)
            for _, q in ipairs(P) do
                local e = clamp((t - q.dl) / 0.24, 0, 1)
                if e > 0 then local out = clamp((o.life - t) / 0.5, 0, 1); local sx, sy = at(q.x, q.y, z, -26 + 1300 * (1 - e * e)); spr(T.bigsword, sx, sy, 112, 416, 0, 0.55 + sty.c[1] * 0.45, 0.55 + sty.c[2] * 0.45, 0.55 + sty.c[3] * 0.45, out, 0, 0.985) end
            end
        end, w1 = function(o, k, t)
            local v = clamp((t - 0.55) / 0.3, 0, 1) * clamp((o.life - t) / 0.5, 0, 1)
            for i, q in ipairs(P) do
                local sx, sy = at(q.x, q.y, z, 180)
                spr(T.glow, sx, sy, 220, 480, 0, sty.c[1], sty.c[2], sty.c[3], 0.45 * v); spr(T.flare, sx, sy - 150, 200 + 30 * sin(t * 9 + i), 200, t, sty.k[1], sty.k[2], sty.k[3], 0.8 * v)
            end
            if v > 0 then                                                                             -- \229\138\141\232\136\135\229\138\141\228\185\139\233\150\147\231\154\132\229\133\137\229\185\149
                local C = {}
                for i = 0, 3 do local a = i * pi / 2; C[i] = { x + cos(a) * r, y + sin(a) * r } end
                local tx, uv = FX.tex(T.beam), T.beam.uv[1]
                for i = 0, 3 do
                    local a, b = C[i], C[(i + 1) % 4]
                    local ax, ay = at(a[1], a[2], z, 0)
                    local bx, by = at(b[1], b[2], z, 0)
                    local h = 200 + 20 * sin(t * 6 + i)
                    if tx then getRenderer():renderPoly(tx, ax, ay - h, bx, by - h, bx, by, ax, ay, sty.c[1], sty.c[2], sty.c[3], 0.30 * v, uv[1], uv[2], uv[3], uv[2], uv[3], uv[4], uv[1], uv[4]) end
                    band(T.beamcore, ax, ay - h, bx, by - h, 18, sty.k[1], sty.k[2], sty.k[3], 0.8 * v, 0); band(T.beamcore, ax, ay, bx, by, 18, sty.k[1], sty.k[2], sty.k[3], 0.8 * v, 0)
                end
            end
        end })
        local nd, nl = 0.75, 0.7
        ES.during(sec, function(dt, t)
            while nl <= t do                                                                         -- \233\153\163\232\163\161\231\184\177\230\169\171\231\154\132\229\138\141\229\133\137
                nl = nl + 0.05
                local a, d = rnd(0, TAU), r * 0.75 * sqrt(ZombRandFloat(0, 1))
                local px, py, dir = x + cos(a) * d, y + sin(a) * d, rnd(0, TAU)
                local L = rnd(1.2, 2.6)
                FX.add({ life = 0.2, w1 = function(o, k) local ax, ay = at(px - cos(dir) * L * k, py - sin(dir) * L * k, z, 60); local bx, by = at(px + cos(dir) * L, py + sin(dir) * L, z, 60); band(T.beam, ax, ay, bx, by, 54 * (1 - k), sty.c[1], sty.c[2], sty.c[3], 1 - k, 0); band(T.beamcore, ax, ay, bx, by, 24 * (1 - k), 1, 1, 1, 1 - k, 0) end })
            end
            while nd <= t do nd = nd + 0.25; area(c, x, y, r * 0.95, s.dps * 0.25, { dot = true }); if ZombRand(2) == 0 then FX.sound("slash", x, y, z) end; for _, o in ipairs(Z.near(x, y, z, r)) do Z.hold(o.z, 0.5, 0.25) end end
        end, function()
            FX.sound("sever", x, y, z); FX.sound("bigboom", x, y, z); FX.flash(sty.k, 0.35, 0.3); FX.shake(17, 0.6); FX.wave(x, y, z, r * 1.6, 0.7, 1, true); FX.pillar(x, y, z, r * 80, 1500, 0.8, sty)
            area(c, x, y, r, s.dmg, { push = 5, down = true, up = true }); crash(c, x, y, r * 0.8, 7)
        end)
    end,
    txt = function(s, w) return _L("\229\155\155\230\138\138\229\141\129\229\185\190\231\177\179\233\171\152\231\154\132\229\183\168\229\138\141\233\135\152\229\156\168\233\188\160\230\168\153\232\153\149\229\155\155\232\167\146\239\188\140\229\184\131\230\136\144 ", 3241) .. N(s.r) .. _L(" \230\160\188\229\138\141\233\153\163 ", 3242) .. N(s.sec) .. _L(" \231\167\146\239\188\140\232\163\161\233\157\162\229\138\141\229\133\137\231\184\177\230\169\171\239\188\140\230\175\143\231\167\146\229\130\183\229\174\179 ", 3243) .. D(s, w, "dps") .. _L("\239\188\140\230\156\128\229\190\140\229\155\155\229\138\141\233\189\138\231\153\188\239\188\140\229\130\183\229\174\179 ", 3244) .. D(s, w) .. stText(s) end,
}

-- =====================================================================
-- \233\142\174\233\173\130\233\144\152
-- =====================================================================
K.bell = {
    cast = function(c)
        local s, sty = c.s, c.S
        local r = s.r * c.rg
        local x, y, z = c.tx, c.ty, c.z
        local n = s.n or 3
        local size = r * 120
        FX.sound("chains"); W.word(x, y, z, 330 + r * 30, "fix", 190, sty.c, 0.9)
        for _, o in ipairs(Z.near(x, y, z, r * 0.8)) do Z.hold(o.z, 0.5, 0) end
        FX.add({ life = 0.42, g0 = function(o, k) flat(T.dark, x, y, z, r * 0.75 * k, 0, 0, 0, 0, 0.6 * k, 0) end, w0 = function(o, k) local sx, sy = at(x, y, z, -14 + 1250 * (1 - k * k)); spr(T.bell, sx, sy, size, size * 1.167, 0, 1, 1, 1, 1, 0, 0.94) end, done = function()
            FX.sound("slam", x, y, z); FX.shake(15, 0.5); FX.decal("crack", x, y, z, r, 12, { 0.05, 0.04, 0.03, 0.9 }, rint(4) - 1)
            for i = 0, 11 do local a = i * TAU / 12; FX.mist(x + cos(a) * r * 0.6, y + sin(a) * r * 0.6, z, { 0.76, 0.7, 0.6 }, 180, 1.1, 0.5, 6) end
            area(c, x, y, r * 0.8, s.dmg, { push = 1, down = true }); crash(c, x, y, r * 0.8, 6)
            local ring = -9
            FX.add({ life = n * 0.62 + 0.7, w0 = function(o, k, t)
                local e = clamp((o.life - t) / 0.4, 0, 1)
                local q = max(0, 1 - (FX.time() - ring) * 3)
                local sx, sy = at(x, y, z, -14)
                spr(T.bell, sx + sin(t * 70) * 5 * q, sy, size * (1 + 0.03 * q), size * 1.167 * (1 - 0.02 * q), sin(t * 40) * 0.02 * q, 1, 1, 1, 0.94 * e, 0, 0.94)
            end, w1 = function(o, k, t) local q = max(0, 1 - (FX.time() - ring) * 3); local sx, sy = at(x, y, z, size * 0.5); spr(T.glow, sx, sy, size * 1.7, size * 1.7, 0, sty.c[1], sty.c[2], sty.c[3], 0.15 + 0.55 * q) end })
            for i = 1, n do ES.after(0.25 + (i - 1) * 0.62, function()
                ring = FX.time()
                FX.sound("gong", x, y, z); FX.shake(9, 0.35); FX.flash(sty.c, 0.12, 0.2)
                FX.wave(x, y, z, r * 2.3, 0.75, 1, false, 90); FX.wave(x, y, z, r * 2.2, 0.8, 0.9, true); FX.ring(x, y, z, r * 0.5, r * 2, 0.65, sty.c, 1, 1); FX.ring(x, y, z, r * 0.5, r * 2.2, 0.7, sty.k, 0, 0.9)
                for _, o in ipairs(Z.near(x, y, z, r * 1.7)) do ES.after(sqrt(o.d) / (r * 1.7) * 0.25, function() Z.hurt(o.z, s.dmg * 0.6 * c.w, { src = { x = x, y = y }, push = 1.8, down = true, st = s.st or "stun", sec = s.stSec or 3, pow = c.w, c = sty.k }) end) end
            end) end
        end })
    end,
    txt = function(s, w) return _L("\228\184\128\229\143\163\229\183\168\229\164\167\231\154\132\233\135\145\233\144\152\231\189\169\229\156\168\233\188\160\230\168\153\232\153\149\239\188\140\229\163\147\228\189\143\232\163\161\233\157\162\231\154\132\230\174\173\229\177\141\239\188\140\229\130\183\229\174\179 ", 3245) .. D(s, w) .. _L("\239\188\140\229\134\141\230\149\178\233\159\191 ", 3246) .. (s.n or 3) .. _L(" \228\184\139\239\188\140\232\129\178\230\181\170\230\175\143\230\172\161\230\142\131\233\129\142 ", 3247) .. N(s.r * 1.7) .. _L(" \230\160\188\239\188\140\229\130\183\229\174\179 ", 2895) .. ES.txtD({ dmg = s.dmg * 0.6 }, w) .. _L("\239\188\140\233\156\135\230\154\136 ", 3248) .. N(s.stSec or 3) .. _L(" \231\167\146", 2757) end,
}

-- =====================================================================
-- \231\181\178\231\183\154\239\188\154\229\141\129\230\140\135\231\137\189\229\135\186\231\180\176\231\183\154\239\188\140\228\184\128\230\148\182\229\176\177\230\150\183\230\136\144\229\185\190\230\136\170
-- =====================================================================
K.strings = {
    cast = function(c)
        local s, sty = c.s, c.S
        local l = {}
        for _, o in ipairs(Z.cone(c.x, c.y, c.z, c.dir, (s.deg or 100) * pi / 360, s.r * c.rg)) do if #l < s.n then l[#l + 1] = o end end
        if #l == 0 then l = spots(c, c.tx, c.ty, 3, 3) end
        FX.sound("arrow"); FX.sound("koto")
        local cut = 0.75
        for _, o in ipairs(l) do if o.z then Z.hold(o.z, cut + 0.2, 0) end end
        FX.add({ life = cut + 0.25, w1 = function(q, k, t)
            local hx, hy, hu = c.p:getX() + cos(c.dir) * 0.45, c.p:getY() + sin(c.dir) * 0.45, 92
            local ax, ay = at(hx, hy, c.z, hu)
            local e = min(1, t / 0.18)
            local tight = t > cut - 0.12 and 1 or 0
            local a = t > cut and 1 - (t - cut) / 0.25 or 1
            for i, o in ipairs(l) do
                local x, y = o.x, o.y
                if o.z and not o.z:isDead() then x, y = o.z:getX(), o.z:getY() end
                for j = 0, 2 do
                    local bx, by = at(x, y, c.z, 40 + j * 32)
                    bx, by = ax + (bx - ax) * e, ay + (by - ay) * e
                    local mx, my = (ax + bx) / 2, (ay + by) / 2 + (1 - tight) * (26 + 14 * sin(t * 9 + i + j))
                    band(T.glow, ax, ay, mx, my, 5, sty.c[1], sty.c[2], sty.c[3], a); band(T.glow, mx, my, bx, by, 5, sty.c[1], sty.c[2], sty.c[3], a)
                    band(T.glow, ax, ay, mx, my, 2.4, 1, 1, 1, a); band(T.glow, mx, my, bx, by, 2.4, 1, 1, 1, a)
                end
                for j = 0, 3 do local sx, sy = at(x, y, c.z, 30 + j * 26); spr(T.rings, sx, sy, 62 * e, 20 * e, 0, sty.c[1], sty.c[2], sty.c[3], 0.8 * a, 0) end
            end
        end })
        ES.after(cut, function()
            FX.sound("sever"); FX.sound("blood"); FX.shake(7, 0.3)
            for i, o in ipairs(l) do ES.after(i * 0.015, function()
                local x, y = o.x, o.y
                if o.z and not o.z:isDead() then x, y = o.z:getX(), o.z:getY() end
                for j = 0, 2 do local a, u = rnd(-0.5, 0.5), 40 + j * 30; FX.add({ life = 0.22, w1 = function(q, k) local sx, sy = at(x, y, c.z, u); spr(T.bits, sx, sy, 18 * (1 - k), 230, pi / 2 + a, 1, 1, 1, 1 - k, 57); spr(T.bits, sx, sy, 50 * (1 - k), 260, pi / 2 + a, sty.c[1], sty.c[2], sty.c[3], 1 - k, 57) end }) end
                FX.bits(x, y, c.z, S.blood, { n = 9, sp = 3, vz = 160, up = 74, size = 13, life = 0.7 })
                if ES.phys then ES.phys.blood(x, y, c.z, 6) end
                if i <= 10 then ES.dent(c, x, y, 1.2, 0.6) end
                if o.z then Z.hurt(o.z, s.dmg * c.w, { src = { x = x + rnd(-1, 1), y = y + rnd(-1, 1) }, push = 1.2, down = true, st = s.st, sec = s.stSec, pow = c.w, c = sty.k }) end
            end) end
        end)
    end,
    txt = function(s, w) return _L("\229\141\129\230\140\135\231\137\189\229\135\186\231\156\139\228\184\141\232\166\139\231\154\132\231\181\178\231\183\154\239\188\140\231\186\143\228\189\143\233\157\162\229\137\141 ", 3249) .. N(s.r) .. _L(" \230\160\188\229\133\167\230\156\128\229\164\154 ", 2960) .. s.n .. _L(" \233\154\187\230\174\173\229\177\141\239\188\140\230\137\139\228\184\128\230\148\182\229\133\168\233\131\168\229\139\146\230\150\183\239\188\140\229\130\183\229\174\179 ", 3250) .. D(s, w) .. stText(s) end,
}

-- =====================================================================
-- \229\164\169\231\156\188\239\188\154\229\164\169\228\184\138\231\157\156\233\150\139\228\184\128\233\154\187\229\183\168\229\164\167\231\154\132\231\156\188\231\157\155\239\188\140\231\156\139\232\170\176\232\170\176\231\159\179\229\140\150
-- =====================================================================
K.eye = {
    cast = function(c)
        local s, sty = c.s, c.S
        local r, sec = s.r * c.rg, s.sec * c.tm
        local x, y, z = c.tx, c.ty, c.z
        local H = 430
        FX.sound("eye", x, y, z); FX.circle(x, y, z, r, sec + 0.6, sty, { spin = -0.3 })
        FX.screen(sec + 0.6, function(P, k, t) local v = min(1, t / 0.6) * min(1, (sec + 0.6 - t) / 0.5); P.ts, P.tr, P.tg, P.tb, P.vig = 0.35 * v, 0.4 + sty.c[1] * 0.6, 0.35 + sty.c[2] * 0.6, 0.4 + sty.c[3] * 0.6, 0.65 * v end)
        local function open(t, life) local o = clamp(t / 0.55, 0, 1) * clamp((life - t) / 0.4, 0, 1); return o end
        FX.add({ life = sec + 0.8, w0 = function(o, k, t)
            local e = open(t, o.life)
            local f = min(3, floor(e * 3.99))
            local tx, ty = ES.aimNow(c)
            local sx, sy = at(x, y, z, H)
            spr(T.dark, sx, sy, 900, 560, 0, 0, 0, 0, 0.55 * e, 0)
            spr(T.eye, sx + clamp((tx - x) * 3, -14, 14), sy, 620, 310, 0, 0.35 + sty.c[1] * 0.65, 0.30 + sty.c[2] * 0.65, 0.30 + sty.c[3] * 0.65, min(1, t * 6), f)
        end, w1 = function(o, k, t)
            local e = open(t, o.life)
            local sx, sy = at(x, y, z, H)
            spr(T.glow, sx, sy, 1000, 620, 0, sty.c[1], sty.c[2], sty.c[3], 0.35 * e)
            if t > 0.6 then                                                                          -- \231\155\174\229\133\137\239\188\154\228\184\128\233\129\147\229\190\128\228\184\139\233\139\170\233\150\139\231\154\132\229\133\137
                local v = clamp((t - 0.6) / 0.2, 0, 1) * clamp((o.life - t) / 0.4, 0, 1)
                local gx, gy = at(x, y, z, 0)
                local tx, uv = FX.tex(T.beam), T.beam.uv[0]
                local w = r * 90 * (1 + 0.03 * sin(t * 30))
                -- \229\133\137\230\159\177\232\144\189\229\156\176\231\154\132\229\156\176\230\150\185\230\152\175\230\169\162\229\156\147\239\188\154\229\136\135\230\136\144\232\177\142\230\162\157\239\188\140\230\175\143\230\162\157\231\154\132\228\184\139\231\171\175\232\144\189\229\156\168\230\169\162\229\156\147\231\154\132\229\137\141\230\178\191\228\184\138
                if tx then for i = 1, 2 do
                    local q, cc, n = i == 1 and 1 or 0.55, i == 1 and sty.c or sty.k, 14
                    for m = 0, n - 1 do
                        local a, b = -1 + 2 * m / n, -1 + 2 * (m + 1) / n
                        local ya, yb = gy + w * q * 0.5 * sqrt(max(0, 1 - a * a)), gy + w * q * 0.5 * sqrt(max(0, 1 - b * b))
                        local va, vb = uv[2] + (uv[4] - uv[2]) * (a + 1) / 2, uv[2] + (uv[4] - uv[2]) * (b + 1) / 2          -- \232\178\188\229\156\150\231\154\132\230\169\171\230\136\170\233\157\162\233\139\170\229\156\168\229\183\166\229\143\179\230\150\185\229\144\145\228\184\138\239\188\140\229\133\169\233\130\138\232\135\170\231\132\182\230\183\161\229\135\186
                        getRenderer():renderPoly(tx, sx + 26 * q * a, sy, sx + 26 * q * b, sy, gx + w * q * b, yb, gx + w * q * a, ya, cc[1], cc[2], cc[3], 0.40 * v, uv[1], va, uv[1], vb, uv[3], vb, uv[3], va)
                    end
                end end
                spr(T.flare, sx, sy, 330, 330, t, sty.k[1], sty.k[2], sty.k[3], 0.8 * v)
            end
        end, g1 = function(o, k, t) if t > 0.6 then flat(T.glow, x, y, z, r * 1.3, 0, sty.c[1], sty.c[2], sty.c[3], 0.45 * clamp((o.life - t) / 0.4, 0, 1)) end end })
        local stone, nd = {}, 0.7
        FX.add({ life = sec + 0.8, w0 = function(o, k, t)
            for q, st in pairs(stone) do if not q:isDead() then local e = min(1, (t - st) / 0.5); local sx, sy = at(q:getX(), q:getY(), z, -6); spr(T.human, sx, sy, 72, 142, 0, 0.50, 0.49, 0.47, 0.88 * e, 0, 1); spr(T.boulder, sx, sy, 80, 44, 0, 0.5, 0.49, 0.47, 0.8 * e, 1, 0.75) end end
        end })
        ES.during(sec, function(dt, t)
            if t < nd then return end
            nd = t + 0.2
            for _, o in ipairs(Z.near(x, y, z, r)) do
                Z.hold(o.z, sec + 1 - t, 0)
                if not stone[o.z] then stone[o.z] = t; FX.sound("rock", o.x, o.y, z); FX.mist(o.x, o.y, z, { 0.6, 0.6, 0.58 }, 120, 0.8, 0.5, 20) end
                Z.hurt(o.z, s.dps * 0.2 * c.w, { dot = true, quiet = ZombRand(2) == 0, c = sty.k })
            end
        end, function()
            FX.sound("crumble", x, y, z); FX.shake(11, 0.5); FX.wave(x, y, z, r * 1.4, 0.6, 0.9, true)
            for q in pairs(stone) do if not q:isDead() then
                local qx, qy = q:getX(), q:getY()
                for _ = 1, 9 do local a = rnd(0, TAU); FX.p(col({ tex = T.boulder, f = rint(4) - 1, x = qx, y = qy, z = z, up = rnd(10, 110), vx = cos(a) * rnd(0.5, 2.5), vy = sin(a) * rnd(0.5, 2.5), vz = rnd(60, 190), g = 620, bounce = true, life = rnd(0.7, 1.2), s0 = rnd(12, 26), s1 = rnd(9, 18), vr = rnd(-9, 9), add = false }, { 0.52, 0.51, 0.49 })) end
                Z.free(q); Z.hurt(q, s.dmg * c.w, { src = { x = x, y = y }, push = 2, down = true, c = { 0.9, 0.9, 0.85 } })
            end end
        end)
    end,
    txt = function(s, w) return _L("\229\164\169\228\184\138\231\157\156\233\150\139\228\184\128\233\154\187\229\183\168\229\164\167\231\154\132\231\156\188\231\157\155\239\188\140\231\155\174\229\133\137\231\133\167\228\189\143\233\188\160\230\168\153\232\153\149 ", 3251) .. N(s.r) .. _L(" \230\160\188 ", 3252) .. N(s.sec) .. _L(" \231\167\146\239\188\140\232\163\161\233\157\162\231\154\132\230\174\173\229\177\141\232\174\138\230\136\144\231\159\179\229\131\143\239\188\140\230\175\143\231\167\146\229\130\183\229\174\179 ", 3253) .. D(s, w, "dps") .. _L("\239\188\140\233\150\137\231\156\188\230\153\130\231\159\179\229\131\143\231\162\142\230\142\137\239\188\140\229\130\183\229\174\179 ", 3254) .. D(s, w) .. stText(s) end,
}

-- =====================================================================
-- \233\172\188\233\150\128\239\188\154\233\179\165\229\177\133\229\141\135\232\181\183\239\188\140\231\153\190\233\172\188\229\164\156\232\161\140
-- =====================================================================
K.ghostgate = {
    cast = function(c)
        local s, sty = c.s, c.S
        local dx, dy = cos(c.dir), sin(c.dir)
        local x, y, z = c.x - dx * 1.8, c.y - dy * 1.8, c.z
        FX.sound("rock"); FX.sound("ghost"); FX.sound("bell"); W.word(c.x, c.y, z, 330, "demon", 190, sty.c, 1.2)
        local life = s.n * 0.09 + 2.2
        FX.add({ life = life, w0 = function(o, k, t)
            local e = clamp(t / 0.5, 0, 1) * clamp((o.life - t) / 0.4, 0, 1)
            e = ease(e)
            local sx, sy = at(x, y, z, -8)
            local tx, uv = FX.tex(T.gate), T.gate.uv[0]
            local w, h = 440, 440 * e
            spr(T.dark, sx, sy - 160 * e, 260 * e, 300 * e, 0, 0, 0, 0, 0.8 * e, 0)
            if tx then getRenderer():renderPoly(tx, sx - w / 2, sy - h, sx + w / 2, sy - h, sx + w / 2, sy, sx - w / 2, sy, 0.95, 0.30, 0.22, e, uv[1], uv[2], uv[3], uv[2], uv[3], uv[2] + (uv[4] - uv[2]) * e, uv[1], uv[2] + (uv[4] - uv[2]) * e) end
        end, w1 = function(o, k, t)
            local e = clamp((t - 0.3) / 0.3, 0, 1) * clamp((o.life - t) / 0.4, 0, 1)
            local sx, sy = at(x, y, z, 130)
            spr(T.swirl, sx, sy, 230 * e, 270 * e, t * 3, sty.c[1], sty.c[2], sty.c[3], 0.9 * e, 0); spr(T.glow, sx, sy, 430 * e, 470 * e, 0, sty.c[1], sty.c[2], sty.c[3], 0.5 * e)
        end })
        for i = 0, 7 do FX.mist(x + rnd(-1.5, 1.5), y + rnd(-1.5, 1.5), z, sty.mist or { 0.3, 0.3, 0.35 }, 200, 1.6, 0.5, 6) end
        ES.after(0.55, function() ES.every(0.09, s.n, function(i)
            local a = c.dir + rnd(-0.7, 0.7)
            shoot(c, x + rnd(-0.6, 0.6), y + rnd(-0.6, 0.6), a, { look = i % 3 == 0 and "skull" or "ghosthead", spd = rnd(9, 14), range = 22, size = rnd(20, 34), dmg = s.dmg, homing = true, up = rnd(60, 170), ghost = true, pierce = s.pierce or 2, wide = 1 })
            if i % 4 == 1 then FX.sound("ghost", x, y, z) end
        end) end)
    end,
    txt = function(s, w) return _L("\232\186\171\229\190\140\229\141\135\232\181\183\228\184\128\229\186\167\231\180\133\232\137\178\231\154\132\233\172\188\233\150\128\239\188\140", 3255) .. s.n .. _L(" \233\154\187\230\131\161\233\172\188\229\190\158\233\150\128\232\163\161\230\185\167\229\135\186\228\190\134\239\188\140\231\169\191\233\129\142\231\137\134\229\163\129\232\191\189\232\145\151\230\174\173\229\177\141\229\146\172\239\188\140\230\175\143\229\143\170\229\130\183\229\174\179 ", 3256) .. D(s, w) .. _L("\239\188\140\232\131\189\229\146\172 ", 3257) .. (s.pierce or 2) .. _L(" \233\154\187", 515) .. stText(s) end,
}

-- =====================================================================
-- \232\147\174\232\135\186\239\188\154\229\157\144\229\156\168\232\147\174\232\138\177\228\184\138\239\188\140\228\184\141\229\143\151\229\130\183\227\128\129\229\155\158\232\161\128\239\188\140\229\133\137\232\138\146\231\129\188\231\135\146\233\157\160\232\191\145\231\154\132\230\174\173\229\177\141
-- =====================================================================
K.lotus = {
    cast = function(c)
        local s, sty = c.s, c.S
        local sec, r = s.sec * c.tm, s.r * c.rg
        FX.sound("holy"); FX.sound("bell"); FX.light(c.x, c.y, c.z, sty.c, r + 5, min(sec, 5))
        ES.safeFor(sec)
        local P = c.p
        FX.add({ life = sec, g0 = function(o, k, t)
            local v = fade(o, 0.3, 0.4)
            local e = 1 - (1 - min(1, t / 0.5)) ^ 3
            local sx, sy = at(P:getX(), P:getY(), P:getZ(), -10)
            spr(T.lotus, sx, sy, 330 * e, 206 * e, 0, 1, 0.80, 0.42, v, 0, 0.72)
        end, g1 = function(o, k, t) flat(T.circles, P:getX(), P:getY(), P:getZ(), r, t * 0.3, sty.c[1], sty.c[2], sty.c[3], 0.42 * fade(o, 0.3, 0.4), 5) end, w1 = function(o, k, t)
            local v = fade(o, 0.4, 0.4)
            local sx, sy = at(P:getX(), P:getY(), P:getZ(), 120)
            spr(T.rays, sx, sy, 460, 460, t * 0.25, sty.c[1], sty.c[2], sty.c[3], 0.42 * v, 1); spr(T.rays, sx, sy, 380, 380, -t * 0.35, sty.k[1], sty.k[2], sty.k[3], 0.30 * v, 0); spr(T.rings, sx, sy - 6, 96, 96, 0, sty.k[1], sty.k[2], sty.k[3], 0.85 * v, 0)
        end })
        local nd, np = 0, 0
        ES.during(sec, function(dt, t)
            local x, y, z = P:getX(), P:getY(), P:getZ()
            if t >= np then np = t + 0.06; local a = rnd(0, TAU); local d = rnd(0.4, r); FX.p(col({ tex = T.petal, loop = 8, x = x + cos(a) * d, y = y + sin(a) * d, z = z, up = rnd(170, 280), vx = rnd(-0.2, 0.2), vy = rnd(-0.2, 0.2), vz = -60, life = 2.2, s0 = 20, s1 = 14, vr = 2, fin = 0.2, add = false }, { 1, 0.86, 0.5 })) end
            if t < nd then return end
            nd = t + 0.5
            if s.heal then ES.healPlayer(P, s.heal * 0.5 * c.w, true, 3); if s.team then ES.healTeam(P, s.heal * 0.5 * c.w, s.team) end end
            for _, o in ipairs(Z.near(x, y, z, r)) do Z.hurt(o.z, s.dps * 0.5 * c.w, { src = { x = x, y = y }, push = o.d < 4 and 2 or nil, dot = o.d >= 4, down = o.d < 4, c = sty.k }) end
            ES.dent(c, x, y, min(r, 4), 0.35)
            FX.ring(x, y, z, 0.3, r, 0.7, sty.c, 0, 0.6)
        end)
    end,
    txt = function(s, w) return _L("\232\133\179\228\184\139\233\150\139\229\135\186\228\184\128\230\156\181\233\135\145\232\147\174\239\188\140", 3258) .. N(s.sec) .. _L(" \231\167\146\229\133\167\228\184\141\230\156\131\229\143\151\229\130\183", 3259) .. (s.heal and _L("\239\188\140\230\175\143\231\167\146\230\129\162\229\190\169 ", 3260) .. N(s.heal * w) .. _L(" \233\187\158\231\148\159\229\145\189\227\128\129\230\178\187\229\165\189\228\184\128\229\136\135\229\130\183\231\151\133", 3261) or "") .. _L("\239\188\140\228\189\155\229\133\137\231\129\188\231\135\146 ", 3262) .. N(s.r) .. _L(" \230\160\188\229\133\167\231\154\132\230\174\173\229\177\141\239\188\140\230\175\143\231\167\146\229\130\183\229\174\179 ", 3263) .. D(s, w, "dps") end,
}

-- =====================================================================
-- \230\175\143\231\168\174\229\139\149\228\189\156\233\133\141\231\154\132\229\167\191\229\139\162
-- =====================================================================
for k, v in pairs({ bubble = "pray", web = "throw", lob = "throw", ricochet = "kick", fireworks = "raise1", crows = "cross", charm = "seal", petals = "sweep", pack = "roar", hands = "lift", coffins = "lift", shatter = "snap",
    train = "judge", palmfall = "chant", airstrike = "judge", nuke = "judge", treasury = "snap", domain = "seal", inkslash = "paint", inkdragon = "paint", moon = "crush2", chess = "judge", clock = "snap", skydragon = "raise2", swordgate = "conduct",
    bell = "chant", strings = "conduct", eye = "raise1", ghostgate = "tear", lotus = "chant" }) do ES.MOVE[k] = v end
