-- =====================================================================
--  \232\182\133\232\131\189\229\138\155 \194\183 \231\172\172\228\186\140\230\137\185\229\139\149\228\189\156\239\188\136\228\184\138\239\188\137\239\188\154\230\179\161\230\179\161\227\128\129\232\155\155\231\182\178\227\128\129\230\137\139\233\155\183\227\128\129\232\182\179\231\144\131\227\128\129\231\133\153\232\138\177\227\128\129\233\180\137\231\190\164\227\128\129\231\172\166\229\146\146\227\128\129\230\171\187\232\138\177\227\128\129\231\139\188\231\190\164\227\128\129\233\170\183\233\171\143\230\137\139\227\128\129\230\163\186\230\157\144\227\128\129\231\162\142\233\143\161\227\128\129\229\185\189\233\157\136\229\136\151\232\187\138\227\128\129\231\165\158\230\142\140
--  Project Zomboid B42 -- \229\150\174\230\169\159\227\128\129\232\129\175\230\169\159\233\131\189\232\131\189\231\148\168
-- =====================================================================
local ES = Esper
if not ES or not ES.kinds then return end
local FX, Z, K = ES.fx, ES.z, ES.kinds
local T, S = FX.T, FX.S
local floor, sin, cos, sqrt, abs, max, min, atan2, pi = math.floor, math.sin, math.cos, math.sqrt, math.abs, math.max, math.min, math.atan2, math.pi
local TAU = pi * 2
local rnd, rint = FX.rnd, FX.rint
local at, spr, flat, band, col, fade, cycle, film = FX.at, FX.spr, FX.flat, FX.band, FX.col, FX.fade, FX.cycle, FX.film
local N, D = ES.txtN, ES.txtD
local area, crash, impact, shoot = ES.area, ES.crash, ES.impact, ES.shoot
local function src(c) return { x = c.p:getX(), y = c.p:getY() } end
local function stText(s) return s.st and _L("\239\188\140\233\153\132\229\184\182", 2791) .. (Z.StName[s.st] or s.st) .. (s.stSec and " " .. s.stSec .. _L(" \231\167\146", 2757) or "") or "" end
-- \228\184\150\231\149\140\230\150\185\229\144\145 -> \231\149\171\233\157\162\228\184\138\231\154\132\232\167\146\229\186\166
local function sang(dx, dy) return atan2((dx + dy) * 32, (dx - dy) * 64) end
ES.sang = sang
local W = {}
ES.wonder = W
-- \233\188\160\230\168\153\233\153\132\232\191\145\231\154\132\230\174\173\229\177\141\239\188\155\228\184\128\233\154\187\233\131\189\230\178\146\230\156\137\229\176\177\231\181\166\229\185\190\229\128\139\233\154\168\230\169\159\231\154\132\232\144\189\233\187\158\239\188\140\230\139\155\229\188\143\231\133\167\230\168\163\230\148\190\229\190\151\229\135\186\228\190\134
local function spots(c, x, y, r, n)
    local out = {}
    for _, o in ipairs(Z.near(x, y, c.z, r, n)) do out[#out + 1] = { z = o.z, x = o.x, y = o.y } end
    while #out < min(n, 3) do local a, d = rnd(0, TAU), r * rnd(0.2, 0.9); out[#out + 1] = { x = x + cos(a) * d, y = y + sin(a) * d } end
    return out
end
W.spots = spots
-- \229\141\138\231\169\186\230\181\174\231\143\190\228\184\128\229\128\139\230\155\184\230\179\149\229\164\167\229\173\151\239\188\154\230\133\162\230\133\162\229\163\147\228\184\139\228\190\134\239\188\140\229\134\141\229\140\150\230\136\144\229\133\137
function W.word(x, y, z, up, k, size, c, life, o)
    o = o or {}
    local f = type(k) == "number" and k or FX.Kanji[k] or 0
    local ink = o.ink                                 -- \229\162\168\229\173\151\239\188\154\231\180\148\233\187\145\239\188\140\228\184\141\231\153\188\229\133\137
    return FX.add({ life = life or 1.2, w1 = not ink and function(s, q, t)
        local e = min(1, t / 0.16)
        local big = 1 + (1 - e) * 1.3
        local a = fade(s, 0.1, 0.35)
        local sx, sy = at(x, y, z, up)
        spr(T.glow, sx, sy, size * 1.7, size * 1.7, 0, c[1], c[2], c[3], a * 0.28)
        spr(T.kanji, sx, sy, size * big * 1.05, size * big * 1.05, 0, c[1], c[2], c[3], a * 0.55, f)
    end or nil, w0 = function(s, q, t)          -- \229\133\136\231\148\168\229\175\166\232\137\178\231\149\171\228\184\128\233\129\141\239\188\140\228\186\174\231\154\132\229\156\176\233\157\162\228\184\138\229\173\151\228\185\159\230\184\133\230\165\154
        local e = min(1, t / 0.16)
        local big = 1 + (1 - e) * 1.3
        local sx, sy = at(x, y, z, up)
        if ink then spr(T.glow, sx, sy, size * 1.6, size * 1.6, 0, 1, 0.98, 0.92, fade(s, 0.1, 0.35) * 0.55); spr(T.kanji, sx, sy, size * big, size * big, 0, c[1], c[2], c[3], fade(s, 0.1, 0.35), f); return end
        spr(T.kanji, sx + 3, sy + 4, size * big, size * big, 0, 0, 0, 0, fade(s, 0.1, 0.35) * 0.55, f)
        spr(T.kanji, sx, sy, size * big, size * big, 0, 0.35 + c[1] * 0.65, 0.35 + c[2] * 0.65, 0.35 + c[3] * 0.65, fade(s, 0.1, 0.35), f)
    end })
end
-- \229\156\176\228\184\138\233\139\170\228\184\128\229\128\139\229\164\167\229\173\151
function W.floorWord(x, y, z, k, r, c, life)
    local f = FX.Kanji[k] or 0
    return FX.add({ life = life, g1 = function(s, q, t)
        local e = min(1, t / 0.25)
        flat(T.kanji, x, y, z, r * (1.5 - 0.5 * e), 0.7854, c[1], c[2], c[3], fade(s, 0.15, 0.5) * 0.95, f)
    end })
end

-- =====================================================================
-- \230\179\161\230\179\161\231\137\162\231\177\160
-- =====================================================================
K.bubble = {
    cast = function(c)
        local s, sec = c.s, c.s.sec * c.tm
        local l = spots(c, c.tx, c.ty, s.r * c.rg, s.n)
        FX.sound("bubble", c.tx, c.ty, c.z)
        for i, q in ipairs(l) do
            q.h, q.ph, q.v = 0, rnd(0, 6), rnd(0.85, 1.15)
            if q.z then Z.hold(q.z, sec + 0.5, 0) end
        end
        FX.add({ life = sec, w0 = function(o, k, t)
            for i, q in ipairs(l) do
                if not q.gone then
                    local g = min(1, t / 0.35)
                    local wob = 1 + sin(t * 4 + q.ph) * 0.03
                    local sx, sy = at(q.x, q.y, c.z, q.h * 192 + 62)
                    spr(T.bubble, sx, sy, 176 * g * wob, 176 * g / wob, sin(t + q.ph) * 0.2, 1, 1, 1, 0.92)
                end
            end
        end, w1 = function(o, k, t) for i, q in ipairs(l) do if not q.gone then local sx, sy = at(q.x, q.y, c.z, q.h * 192 + 62); spr(T.glow, sx, sy, 190, 190, 0, 0.35, 0.6, 0.9, 0.22) end end end })
        ES.during(sec, function(dt, t)
            for i, q in ipairs(l) do if not q.gone then
                q.h = min(0.62, max(0, t - 0.25) * 0.4) * q.v + sin(t * 1.7 + q.ph) * 0.02
                if q.z and not q.z:isDead() then
                    Z.put(q.z, q.x + sin(t * 0.8 + q.ph) * 0.12, q.y + cos(t * 0.7 + q.ph) * 0.12, floor(c.z) + q.h)
                    q.z:setDirectionAngle((q.ph * 57 + t * 40) % 360)
                end
            end end
        end, function()
            for i, q in ipairs(l) do ES.after(i * 0.07, function()
                q.gone = true
                FX.sound("pop", q.x, q.y, c.z)
                local up = q.h * 192 + 62
                FX.burst(q.x, q.y, c.z, up, 170, { 0.6, 0.85, 1 }, 0.16)
                for _ = 1, 12 do local a = rnd(0, TAU); FX.p(col({ tex = T.glow, x = q.x + cos(a) * 0.4, y = q.y + sin(a) * 0.4, z = c.z, up = up + rnd(-50, 50), vx = cos(a) * 1.4, vy = sin(a) * 1.4, vz = rnd(-20, 90), g = 320, life = 0.6, s0 = 10, s1 = 2 }, { 0.6, 0.9, 1 })) end
                if q.z and not q.z:isDead() then
                    q.z:setZ(floor(c.z)); Z.free(q.z)
                    Z.hurt(q.z, s.dmg * c.w, { src = src(c), down = true, push = 0.6, c = S.water.k })
                    FX.mist(q.x, q.y, c.z, { 0.7, 0.8, 0.9 }, 120, 0.8, 0.4, 6)
                end
            end) end
        end)
    end,
    txt = function(s, w) return _L("\229\144\185\229\135\186\230\179\161\230\179\161\239\188\140\230\138\138\233\188\160\230\168\153\232\153\149\230\156\128\229\164\154 ", 3144) .. s.n .. _L(" \233\154\187\230\174\173\229\177\141\229\140\133\233\128\178\229\142\187\233\163\132\229\156\168\229\141\138\231\169\186 ", 3145) .. N(s.sec) .. _L(" \231\167\146\239\188\140\229\139\149\229\189\136\228\184\141\229\190\151\239\188\140\230\179\161\230\179\161\231\160\180\230\142\137\230\153\130\230\145\148\228\184\139\228\190\134\239\188\140\229\130\183\229\174\179 ", 3146) .. D(s, w) end,
}

-- =====================================================================
-- \232\155\155\231\182\178
-- =====================================================================
K.web = {
    cast = function(c)
        local s, sec, r = c.s, c.s.sec * c.tm, c.s.r * c.rg
        ES.castPose(c)
        local x0, y0, x1, y1 = c.hx or c.x, c.hy or c.y, c.tx, c.ty
        local up0 = c.hup or 74
        FX.sound("web")
        FX.add({ life = 0.24, w0 = function(o, k)          -- \233\163\155\229\135\186\229\142\187\231\154\132\228\184\128\229\156\152\231\181\178
            local sx, sy = at(x0 + (x1 - x0) * k, y0 + (y1 - y0) * k, c.z, up0 * (1 - k) + sin(k * pi) * 70)
            local ax, ay = at(x0, y0, c.z, up0)
            band(T.glow, ax, ay, sx, sy, 7, 0.9, 0.92, 0.95, 0.7); spr(T.web, sx, sy, 60 + 90 * k, 60 + 90 * k, k * 9, 0.95, 0.96, 1, 0.95)
        end, done = function()
            local wrapped = {}
            FX.sound("web", x1, y1, c.z)
            FX.add({ life = sec, g0 = function(o, k, t)
                local g = min(1, t / 0.16)
                flat(T.web, x1, y1, c.z, r * 1.12 * g * (2 - g), 0.4, 0.92, 0.94, 0.98, fade(o, 0.02, 1.2) * 0.88)
            end, w0 = function(o, k, t)
                for z, q in pairs(wrapped) do if not z:isDead() then
                    local g = min(1, (t - q) / 0.3)
                    local sx, sy = at(z:getX(), z:getY(), z:getZ(), -4)
                    spr(T.cocoon, sx, sy, 76, 138 * g, 0, 0.90, 0.92, 0.95, 0.93, 0, 1)
                end end
            end })
            local nd = 0
            ES.during(sec, function(dt, t)
                if t < nd then return end
                nd = t + 0.3
                for _, o in ipairs(Z.near(x1, y1, c.z, r)) do
                    if not wrapped[o.z] then wrapped[o.z] = t; Z.hurt(o.z, s.dmg * c.w, { dot = true, c = { 0.9, 0.95, 1 } }) end
                    if not o.z:isDead() then Z.hold(o.z, 0.7, 0); if s.st then Z.give(o.z, s.st, 1.2, c.w) end end
                end
            end)
        end })
    end,
    txt = function(s, w) return _L("\230\156\157\233\188\160\230\168\153\232\153\149\231\148\169\229\135\186\228\184\128\229\188\181 ", 3147) .. N(s.r * 2) .. _L(" \230\160\188\229\175\172\231\154\132\232\155\155\231\182\178\239\188\140\230\178\190\229\136\176\231\154\132\230\174\173\229\177\141\232\162\171\232\163\185\230\136\144\231\185\173\239\188\140", 3148) .. N(s.sec) .. _L(" \231\167\146\229\139\149\228\184\141\228\186\134\239\188\140\232\181\176\233\128\178\228\190\134\231\154\132\228\185\159\228\184\128\230\168\163\239\188\140\229\130\183\229\174\179 ", 3149) .. D(s, w) .. stText(s) end,
}

-- =====================================================================
-- \230\138\149\230\147\178\239\188\154\230\137\139\233\155\183\227\128\129\231\130\184\232\151\165\227\128\129\231\135\131\231\135\146\231\147\182\227\128\129\231\133\153\232\138\177\229\189\136\227\128\130\231\156\159\231\154\132\230\140\137\230\139\139\231\137\169\231\183\154\233\163\155\239\188\140\232\144\189\229\156\176\233\130\132\230\156\131\229\189\136
-- =====================================================================
local LOB = { bomb = 0, grenade = 1, bottle = 2, dynamite = 3 }
local LOBN = { bomb = _L("\231\130\184\229\189\136", 3150), grenade = _L("\230\137\139\233\155\183", 3151), bottle = _L("\231\135\131\231\135\146\231\147\182", 3152), dynamite = _L("\231\130\184\232\151\165\230\141\134", 3153) }
local function lob(c, x0, y0, up0, x1, y1, o)
    local d = sqrt((x1 - x0) ^ 2 + (y1 - y0) ^ 2)
    local tm = 0.42 + d * 0.035
    local g = 627
    local q = { x = x0, y = y0, up = up0, vx = (x1 - x0) / tm, vy = (y1 - y0) / tm, vz = (0.5 * g * tm * tm - up0) / tm, rot = rnd(0, 6), vr = rnd(6, 12), hop = 0 }
    local fuse = tm + (o.fuse or 0.5)
    local f = LOB[o.look or "grenade"] or 1
    local tint = o.look == "bottle" and { 0.55, 0.85, 0.5 } or o.look == "dynamite" and { 1, 0.42, 0.34 } or { 0.72, 0.80, 0.62 }
    local boom = function() if q.done then return end; q.done = true; o.hit(q.x, q.y) end
    FX.add({ life = fuse + 0.02, step = function(s, dt)
        dt = min(dt, 0.034)
        if q.done then s.dead = true; return end
        q.vz = q.vz - g * dt
        local nx, ny = q.x + q.vx * dt, q.y + q.vy * dt
        if (floor(nx) ~= floor(q.x) or floor(ny) ~= floor(q.y)) and Z.wall(q.x, q.y, nx, ny, c.z) and q.up < 180 then
            if o.look == "bottle" then boom(); s.dead = true; return end
            q.vx, q.vy, q.vr = -q.vx * 0.35, -q.vy * 0.35, -q.vr
        else q.x, q.y = nx, ny end
        q.up, q.rot = q.up + q.vz * dt, q.rot + q.vr * dt
        if q.up <= 5 then
            q.up = 5
            if o.look == "bottle" then boom(); s.dead = true; return end
            q.hop = q.hop + 1
            if q.hop <= 3 then FX.sound("pick", q.x, q.y, c.z) end
            q.vz, q.vx, q.vy, q.vr = -q.vz * 0.38, q.vx * 0.55, q.vy * 0.55, q.vr * 0.55
            if q.vz < 40 then q.vz = 0 end
        end
        if ZombRand(2) == 0 and o.look ~= "grenade" then FX.p(col({ tex = T.glow, x = q.x, y = q.y, z = c.z, up = q.up + 12, vz = 30, life = 0.35, s0 = 11, s1 = 3 }, { 1, 0.65, 0.25 })) end
    end, g0 = function() flat(T.dark, q.x, q.y, c.z, 0.28, 0, 0, 0, 0, 0.4, 0) end, w0 = function()
        local sx, sy = at(q.x, q.y, c.z, q.up)
        spr(T.bombs, sx, sy, o.size or 22, (o.size or 22) * 2, q.rot, tint[1], tint[2], tint[3], 1, f)
    end, done = boom })
end
W.lob = lob
K.lob = {
    cast = function(c)
        local s, sty = c.s, c.S
        FX.sound("whoosh")
        local n = s.n or 1
        for i = 1, n do ES.after((i - 1) * 0.13, function()
            local tx, ty = c.tx, c.ty
            if n > 1 then local a, d = (i - 1) * TAU / n + 0.4, (s.spread or 1.6); tx, ty = tx + cos(a) * d, ty + sin(a) * d end
            lob(c, c.hx or c.x, c.hy or c.y, c.hup or 86, tx, ty, { look = s.look, fuse = s.fuse, size = s.size, hit = function(x, y)
                if s.look == "bottle" then
                    FX.sound("glass", x, y, c.z); FX.sound("fire", x, y, c.z); FX.boom(x, y, c.z, s.r * 0.75, S.fire, { sound = false })
                    local nd, sec = 0, (s.sec or 5) * c.tm
                    area(c, x, y, s.r, s.dmg, { push = 0.6 })
                    ES.during(sec, function(dt, t)
                        if t < nd then return end
                        nd = t + 0.16
                        for _ = 1, 3 do local a, d = rnd(0, TAU), sqrt(ZombRandFloat(0, 1)) * s.r; FX.flame(x + cos(a) * d, y + sin(a) * d, c.z, S.fire, rnd(70, 130), rnd(0.5, 0.9)) end
                        if floor(t / 0.48) ~= floor((t - 0.16) / 0.48) then for _, o in ipairs(Z.near(x, y, c.z, s.r)) do Z.give(o.z, "burn", 3, c.w); Z.hurt(o.z, s.dmg * 0.25 * c.w, { dot = true, c = S.fire.k }) end end
                    end)
                else
                    FX.boom(x, y, c.z, s.r, sty, { decal = true })
                    area(c, x, y, s.r, s.dmg, { push = 1.4 + s.r * 0.6, down = true }); crash(c, x, y, s.r)
                end
            end })
        end) end
    end,
    txt = function(s, w)
        return _L("\230\137\148\229\135\186", 3154) .. ((s.n or 1) > 1 and " " .. s.n .. _L(" \229\128\139", 5883) or _L("\228\184\128\229\128\139", 3155)) .. (s.lookName or LOBN[s.look or "grenade"]) .. _L("\239\188\140\230\140\137\231\156\159\229\175\166\231\154\132\230\139\139\231\137\169\231\183\154\233\163\155\227\128\129\232\144\189\229\156\176\230\156\131\229\189\136\239\188\140", 3156) .. (s.look == "bottle" and _L("\231\162\142\233\150\139\229\190\140\231\135\146 ", 3157) .. N(s.sec or 5) .. _L(" \231\167\146\239\188\140", 2952) or _L("\231\136\134\231\130\184\239\188\140", 3158)) .. N(s.r) .. _L(" \230\160\188\229\133\167\229\130\183\229\174\179 ", 2818) .. D(s, w) .. stText(s)
    end,
}

-- =====================================================================
-- \228\187\187\230\132\143\231\144\131\239\188\154\228\184\128\232\133\179\232\184\162\229\135\186\229\142\187\239\188\140\229\156\168\230\174\173\229\177\141\228\185\139\233\150\147\229\189\136\228\190\134\229\189\136\229\142\187
-- =====================================================================
K.ricochet = {
    cast = function(c)
        local s = c.s
        FX.sound("kick")
        local used = {}
        local x, y, up = c.x + cos(c.dir) * 0.5, c.y + sin(c.dir) * 0.5, 14
        local n = 0
        local go
        local function pick()
            local best = nil
            for _, o in ipairs(Z.near(n == 0 and c.tx or x, n == 0 and c.ty or y, c.z, n == 0 and 3.5 or 6.5, 12)) do
                if not used[o.z] and not Z.wall(x, y, o.x, o.y, c.z) then best = o; break end
            end
            return best
        end
        go = function()
            local o = n < s.n and pick() or nil
            local tx, ty, tu
            if o then used[o.z] = true; tx, ty, tu = o.x, o.y, 78 elseif n == 0 then tx, ty, tu = c.tx, c.ty, 20 else tx, ty, tu = x + rnd(-2.5, 2.5), y + rnd(-2.5, 2.5), 8 end
            local d = sqrt((tx - x) ^ 2 + (ty - y) ^ 2)
            local sec, x0, y0, u0 = max(0.10, d / (o and 24 or 9)), x, y, up
            local arc = o and 26 + d * 5 or 60
            FX.add({ life = sec, tr = {}, w0 = function(q, k, t)
                local bx, by, bu = x0 + (tx - x0) * k, y0 + (ty - y0) * k, u0 + (tu - u0) * k + sin(k * pi) * arc
                local sx, sy = at(bx, by, c.z, bu)
                spr(T.ball, sx, sy, 30, 30, FX.time() * 16, 1, 1, 1, 1)
            end, w1 = function(q, k)
                local bx, by, bu = x0 + (tx - x0) * k, y0 + (ty - y0) * k, u0 + (tu - u0) * k + sin(k * pi) * arc
                table.insert(q.tr, 1, { bx, by, bu }); q.tr[9] = nil
                local px, py = at(bx, by, c.z, bu)
                spr(T.glow, px, py, 70, 70, 0, 1, 0.8, 0.4, 0.5)
                for i = 2, #q.tr do local ax, ay = at(q.tr[i][1], q.tr[i][2], c.z, q.tr[i][3]); band(T.glow, px, py, ax, ay, 26 - i * 2.4, 1, 0.75, 0.35, 0.7 - i * 0.07); px, py = ax, ay end
            end, done = function()
                x, y, up, n = tx, ty, tu, n + 1
                if o then
                    FX.sound("kick", x, y, c.z); FX.burst(x, y, c.z, 78, 130, { 1, 0.9, 0.6 }, 0.16); FX.wave(x, y, c.z, 1.2, 0.2, 0.6, false, 70)
                    Z.hurt(o.z, s.dmg * c.w, { src = { x = x0, y = y0 }, push = 2.6, down = true, st = s.st, sec = s.stSec, pow = c.w })
                    go()
                elseif n <= s.n and n > 1 then FX.mist(x, y, c.z, { 0.7, 0.66, 0.6 }, 90, 0.7, 0.4, 5) end
            end })
        end
        go()
    end,
    txt = function(s, w) return _L("\228\184\128\232\133\179\232\184\162\229\135\186\232\182\179\231\144\131\239\188\140\229\156\168\230\174\173\229\177\141\228\185\139\233\150\147\229\143\141\229\189\136\230\156\128\229\164\154 ", 3159) .. s.n .. _L(" \230\172\161\239\188\140\230\175\143\230\172\161\230\138\138\230\140\168\232\184\162\231\154\132\233\130\163\229\143\170\232\184\162\233\163\155\239\188\140\229\130\183\229\174\179 ", 3160) .. D(s, w) .. stText(s) end,
}

-- =====================================================================
-- \231\133\153\232\138\177
-- =====================================================================
local SKY = { { 1, 0.35, 0.30 }, { 1, 0.80, 0.30 }, { 0.40, 0.75, 1 }, { 0.50, 1, 0.55 }, { 1, 0.45, 0.95 }, { 0.75, 0.60, 1 } }
K.fireworks = {
    cast = function(c)
        local s = c.s
        local r = s.r * c.rg
        ES.every(0.22, s.n, function(i)
            local a, d = rnd(0, TAU), r * sqrt(ZombRandFloat(0, 1)) * (i == 1 and 0 or 0.8)
            local tx, ty, H = c.tx + cos(a) * d, c.ty + sin(a) * d, rnd(330, 440)
            local x0, y0 = c.x + rnd(-0.3, 0.3), c.y + rnd(-0.3, 0.3)
            local cc = SKY[rint(#SKY)]
            local c2 = SKY[rint(#SKY)]
            FX.sound("firework", tx, ty, c.z)
            FX.add({ life = 0.62, step = function(o, dt) local k = o.t / 0.62; FX.p(col({ tex = T.bits, f = 57, x = x0 + (tx - x0) * k, y = y0 + (ty - y0) * k, z = c.z, up = 60 + (H - 60) * (1 - (1 - k) ^ 2), vz = -60, life = 0.45, s0 = 13, s1 = 3, w = 0.5, h = 1.5 }, { 1, 0.75, 0.4 })) end,
                done = function()
                    FX.light(tx, ty, c.z, cc, 11, 0.45); FX.shake(3, 0.2); FX.flash(cc, 0.12, 0.2)
                    FX.burst(tx, ty, c.z, H, 420, cc, 0.3)
                    -- \228\184\128\229\164\167\228\184\128\229\176\143\229\133\169\229\177\164\231\144\131\229\189\162\231\129\171\232\138\177\239\188\140\229\190\128\229\164\150\231\136\134\233\150\139\229\134\141\229\158\130\228\184\139\228\190\134
                    local m = floor(54 * (FX.quality or 1))
                    for j = 1, m do
                        local th, ph = rnd(0, TAU), math.acos(rnd(-1, 1))
                        local v = (j % 3 == 0 and 1.6 or 2.9) * rnd(0.92, 1.05)
                        FX.p(col({ tex = T.glow, x = tx, y = ty, z = c.z, up = H, vx = sin(ph) * cos(th) * v, vy = sin(ph) * sin(th) * v, vz = cos(ph) * v * 74, g = 78, drag = 0.9, life = rnd(0.95, 1.45), s0 = 17, s1 = 5, a = 1 }, j % 3 == 0 and c2 or cc))
                    end
                    ES.after(0.35, function()
                        for _ = 1, 14 do FX.bits(tx + rnd(-2, 2), ty + rnd(-2, 2), c.z, S.light, { n = 1, sp = 0.3, vz = -160, g = 60, up = rnd(150, 300), size = 13, life = 0.7 }) end
                        area(c, tx, ty, 2.9, s.dmg, { push = 1.3, down = true })
                        for _, o in ipairs(Z.near(tx, ty, c.z, 3.4)) do Z.give(o.z, "stun", s.stSec or 2, c.w) end
                    end)
                end })
        end)
    end,
    txt = function(s, w) return _L("\230\156\157\233\188\160\230\168\153\232\153\149\233\128\163\230\148\190 ", 3161) .. s.n .. _L(" \231\153\188\229\164\167\231\133\153\232\138\177\239\188\140\231\130\184\233\150\139\231\154\132\231\129\171\233\155\168\232\144\189\228\184\139\228\190\134\239\188\140\230\175\143\231\153\188 3 \230\160\188\229\133\167\229\130\183\229\174\179 ", 3162) .. D(s, w) .. _L("\239\188\140\230\174\173\229\177\141\231\156\139\229\145\134 ", 3163) .. N(s.stSec or 2) .. _L(" \231\167\146", 2757) end,
}

-- =====================================================================
-- \233\180\137\231\190\164
-- =====================================================================
K.crows = {
    cast = function(c)
        local s, sec, r = c.s, c.s.sec * c.tm, c.s.r * c.rg
        FX.sound("caw"); FX.sound("wings")
        local L = {}
        for i = 1, s.n do L[i] = { x = c.x + rnd(-0.6, 0.6), y = c.y + rnd(-0.6, 0.6), up = rnd(40, 120), a = rnd(0, TAU), v = rnd(5, 7.5), f = rnd(0, 8), hi = rnd(130, 260), wait = 0.35 + i * 0.05 } end
        local snd = 1.2
        FX.add({ life = sec + 1.3, step = function(o, dt)
            local t = o.t
            local out = t > sec
            if t > snd and not out then snd = t + rnd(1.0, 1.8); FX.sound("caw", c.tx, c.ty, c.z) end
            for i, q in ipairs(L) do
                q.f = q.f + dt * (q.dive and 22 or 13)
                local gx, gy, gu, sp
                if out then gx, gy, gu, sp = q.x + cos(q.a) * 9, q.y + sin(q.a) * 9, 900, 10
                elseif q.dive then
                    local z = q.dive
                    if z:isDead() then q.dive = nil; gx, gy, gu, sp = q.x, q.y, q.hi, 6
                    else
                        gx, gy, gu, sp = z:getX(), z:getY(), 84, 14
                        if (gx - q.x) ^ 2 + (gy - q.y) ^ 2 < 0.35 and abs(q.up - 84) < 50 then
                            q.dive = nil; q.wait = t + rnd(0.35, 0.8)
                            Z.hurt(z, s.dmg * c.w, { src = { x = q.x - cos(q.a), y = q.y - sin(q.a) }, st = s.st, sec = s.stSec, pow = c.w, c = { 0.85, 0.8, 1 } })
                            FX.bits(gx, gy, c.z, S.blood, { n = 3, sp = 2.2, up = 84, size = 10, life = 0.4 })
                            for _ = 1, 2 do FX.p(col({ tex = T.bits, f = 9, x = gx, y = gy, z = c.z, up = 90, vx = rnd(-1, 1), vy = rnd(-1, 1), vz = 40, g = 60, life = 1, s0 = 16, s1 = 10, vr = 4, add = false }, { 0.08, 0.08, 0.1 })) end
                        end
                    end
                else
                    local w = t * 1.9 + i * TAU / #L
                    gx, gy, gu, sp = c.tx + cos(w) * r * 0.75, c.ty + sin(w) * r * 0.75, q.hi + sin(t * 3 + i) * 18, q.v + 3
                    if t > q.wait then local l = Z.near(c.tx, c.ty, c.z, r); if #l > 0 then q.dive = l[rint(#l)].z end; q.wait = t + 0.4 end
                end
                local dx, dy = gx - q.x, gy - q.y
                local d = max(0.01, sqrt(dx * dx + dy * dy))
                q.a = atan2(dy, dx)
                local m = min(d, sp * dt)
                q.x, q.y = q.x + dx / d * m, q.y + dy / d * m
                q.up = q.up + ES.clamp(gu - q.up, -520 * dt, (out and 420 or 260) * dt)
            end
        end, g0 = function(o) for i = 1, #L, 2 do flat(T.dark, L[i].x, L[i].y, c.z, 0.4, 0, 0, 0, 0, 0.25, 0) end end, w0 = function(o, k, t)
            local a = min(1, (o.life - t) / 0.5)
            for i, q in ipairs(L) do
                local sx, sy = at(q.x, q.y, c.z, q.up)
                local right = cos(q.a) - sin(q.a) > 0                       -- \232\178\188\229\156\150\232\163\161\231\154\132\231\131\143\233\180\137\232\135\137\230\156\157\229\183\166
                cycle(T.crow, sx, sy, right and -104 or 104, 104, q.dive and (right and 0.5 or -0.5) or 0, 0.72, 0.72, 0.78, a, q.f)
            end
        end })
    end,
    txt = function(s, w) return _L("\229\150\154\228\190\134 ", 3164) .. s.n .. _L(" \233\154\187\231\131\143\233\180\137\229\156\168\233\188\160\230\168\153\232\153\149\231\155\164\230\151\139 ", 3165) .. N(s.sec) .. _L(" \231\167\146\239\188\140\232\188\170\230\181\129\228\191\175\232\161\157\229\149\132\229\146\172 ", 3166) .. N(s.r) .. _L(" \230\160\188\229\133\167\231\154\132\230\174\173\229\177\141\239\188\140\230\175\143\229\143\163\229\130\183\229\174\179 ", 3167) .. D(s, w) .. stText(s) end,
}

-- =====================================================================
-- \231\172\166\229\146\146\239\188\154\232\178\188\229\156\168\233\161\141\233\160\173\228\184\138\239\188\140\231\132\182\229\190\140\228\184\128\232\181\183\229\188\149\231\136\134
-- =====================================================================
K.charm = {
    cast = function(c)
        local s, sty = c.s, c.S
        local l = spots(c, c.tx, c.ty, s.r * c.rg, s.n)
        FX.sound("paper")
        local pf = s.paper or 0
        W.word(c.x, c.y, c.z, 210, "order", 120, sty.c, 0.9)
        for i, q in ipairs(l) do
            local x0, y0, u0 = c.hx or c.x, c.hy or c.y, c.hup or 90
            local dl = i * 0.05
            ES.after(dl, function()
                if i % 3 == 1 then FX.sound("paper", q.x, q.y, c.z) end
                if q.z then Z.hold(q.z, 1.9, 0) end
                FX.add({ life = 1.45 - dl, w0 = function(o, k, t)
                    local gx, gy = q.x, q.y
                    if q.z and not q.z:isDead() then gx, gy = q.z:getX(), q.z:getY() end
                    if t < 0.28 then                                                              -- \230\137\147\232\145\151\230\151\139\233\163\155\233\129\142\229\142\187
                        local e = t / 0.28
                        local sx, sy = at(x0 + (gx - x0) * e, y0 + (gy - y0) * e, c.z, u0 + (112 - u0) * e + sin(e * pi) * 40)
                        spr(T.paper, sx, sy, 24 * cos(t * 40), 60, sang(gx - x0, gy - y0) + pi / 2, 1, 1, 1, 1, pf)
                    else
                        local sx, sy = at(gx, gy, c.z, q.z and 106 or 30)
                        spr(T.paper, sx, sy, 25, 62, sin(t * 26) * 0.05, 1, 1, 1, 1, pf)
                    end
                end, w1 = function(o, k, t)
                    if t < 0.5 then return end
                    local gx, gy = q.x, q.y
                    if q.z and not q.z:isDead() then gx, gy = q.z:getX(), q.z:getY() end
                    local sx, sy = at(gx, gy, c.z, q.z and 106 or 30)
                    local v = (t - 0.5) / 0.9
                    spr(T.paper, sx, sy, 27, 66, 0, sty.c[1], sty.c[2], sty.c[3], v * (0.6 + 0.4 * sin(t * 40)), pf); spr(T.glow, sx, sy, 110 * v + 40, 110 * v + 40, 0, sty.c[1], sty.c[2], sty.c[3], v * 0.8)
                end })
            end)
            ES.after(1.45 + i * 0.045, function()
                local gx, gy = q.x, q.y
                if q.z and not q.z:isDead() then gx, gy = q.z:getX(), q.z:getY() end
                if sty.elec then FX.strike(gx, gy, c.z, sty, 0.85, i % 3 ~= 1) else FX.boom(gx, gy, c.z, s.area or 1.7, sty, { sound = i % 3 == 1 }) end
                area(c, gx, gy, s.area or 1.7, s.dmg, { push = 1.9, down = true }); if i <= 8 then crash(c, gx, gy, (s.area or 1.7) * 0.9) end
            end)
        end
        ES.after(1.3, function() FX.sound("charge", c.tx, c.ty, c.z) end)
    end,
    txt = function(s, w) return _L("\231\148\169\229\135\186\230\156\128\229\164\154 ", 3168) .. s.n .. _L(" \229\188\181\231\172\166\232\178\188\229\156\168\230\174\173\229\177\141\233\161\141\233\160\173\228\184\138\239\188\140\229\174\154\228\189\143\229\174\131\229\128\145\239\188\140\228\184\128\231\167\146\229\190\140\229\144\140\230\153\130\229\188\149\231\136\134", 3169) .. (S[s.sty].elec and _L("\229\164\169\233\155\183", 3170) or "") .. _L("\239\188\140\230\175\143\229\188\181 ", 3171) .. N(s.area or 1.7) .. _L(" \230\160\188\229\133\167\229\130\183\229\174\179 ", 2818) .. D(s, w) .. stText(s) end,
}

-- =====================================================================
-- \232\138\177\231\147\163\233\162\168\230\154\180
-- =====================================================================
K.petals = {
    cast = function(c)
        local s, sty, sec, r = c.s, c.S, c.s.sec * c.tm, c.s.r * c.rg
        local x, y = c.tx, c.ty
        if s.follow then x, y = c.x, c.y end
        local pk = s.tint or { 1, 0.62, 0.78 }
        FX.sound("koto"); FX.sound("wind", x, y, c.z)
        local L, n = {}, floor((s.count or 170) * (FX.quality or 1))
        for i = 1, n do L[i] = { a = rnd(0, TAU), d = r * sqrt(ZombRandFloat(0, 1)), up = rnd(4, 240), w = rnd(1.6, 3.4), v = rnd(-24, 24), f = rnd(0, 8), s = rnd(18, 36), c = rnd(0.82, 1), rot = rnd(0, 6) } end
        FX.add({ life = sec, w0 = function(o, k, t)
            if s.follow then x, y = c.p:getX(), c.p:getY() end
            local g, a = min(1, t / 0.5), fade(o, 0.25, 0.6)
            for i = 1, n do
                local q = L[i]
                q.a = q.a + FX.dt * q.w * (0.7 + 1.2 / (0.6 + q.d))
                q.up = q.up + q.v * FX.dt + sin(t * 2 + i) * 0.4
                if q.up < 2 or q.up > 260 then q.v = -q.v; q.up = ES.clamp(q.up, 2, 260) end
                local d = q.d * g
                local sx, sy = at(x + cos(q.a) * d, y + sin(q.a) * d, c.z, q.up)
                spr(T.petal, sx, sy, q.s, q.s, q.rot + t * 2, pk[1] * q.c, pk[2] * q.c, pk[3] * q.c, a, floor(q.f + t * 11) % 8)
            end
        end, g1 = function(o, k, t) flat(T.swirl, x, y, c.z, r * 1.1, -t * 2.6, pk[1], pk[2] * 0.7, pk[3], 0.40 * fade(o, 0.3, 0.5), 0) end })
        local nd, ns = 0.3, 0
        ES.during(sec, function(dt, t)
            if t >= nd then nd = t + 0.3; area(c, x, y, r, s.dps * 0.3, { dot = not s.push, push = s.push, src = src(c) }); if ZombRand(3) == 0 then FX.sound("slash", x, y, c.z) end end
            if t >= ns then                                             -- \232\138\177\231\147\163\232\163\161\232\151\143\232\145\151\231\154\132\229\136\128\229\133\137
                ns = t + 0.07
                local l = Z.near(x, y, c.z, r)
                local px, py = x + rnd(-r, r) * 0.7, y + rnd(-r, r) * 0.7
                if #l > 0 and ZombRand(3) > 0 then local o = l[rint(#l)]; px, py = o.x, o.y; FX.bits(px, py, c.z, S.blood, { n = 2, sp = 2, up = 70, size = 9, life = 0.4 }) end
                local a, len, u = rnd(0, TAU), rnd(130, 260), rnd(40, 100)
                FX.add({ life = 0.16, w1 = function(o, k2) local sx, sy = at(px, py, c.z, u); local e = 1 - k2; spr(T.bits, sx, sy, 26 * e, len, a, 1, 0.85, 0.92, e, 57); spr(T.bits, sx, sy, 60 * e, len * 1.2, a, pk[1], pk[2] * 0.6, pk[3], e * 0.7, 57) end })
            end
        end, function() if s.dmg then
            for i = 0, 2 do ES.after(i * 0.06, function() FX.slash(x, y, c.z, rnd(0, TAU), 460 + r * 40, { c = pk, k = { 1, 1, 1 } }, { life = 0.35, up = 80 }) end) end
            FX.sound("sever", x, y, c.z); FX.shake(8, 0.35); FX.flash(pk, 0.2, 0.25); FX.wave(x, y, c.z, r * 1.3, 0.5, 0.8, true)
            area(c, x, y, r, s.dmg, { push = 3, down = true }); crash(c, x, y, r * 0.6, 4)
        end end)
    end,
    txt = function(s, w) return (s.follow and _L("\228\187\165\232\135\170\229\183\177\231\130\186\228\184\173\229\191\131", 3172) or _L("\229\156\168\233\188\160\230\168\153\232\153\149", 3173)) .. _L("\230\141\178\232\181\183 ", 3174) .. N(s.r) .. _L(" \230\160\188\231\154\132", 3175) .. (s.lookName or _L("\230\171\187\232\138\177", 3176)) .. _L("\233\162\168\230\154\180 ", 3177) .. N(s.sec) .. _L(" \231\167\146\239\188\140\232\138\177\231\147\163\232\163\161\229\133\168\230\152\175\229\136\128\239\188\140\230\175\143\231\167\146\229\130\183\229\174\179 ", 3178) .. D(s, w, "dps") .. (s.dmg and _L("\239\188\140\230\156\128\229\190\140\228\184\128\233\189\138\230\150\172\228\184\139\239\188\140\229\130\183\229\174\179 ", 3179) .. D(s, w) or "") .. stText(s) end,
}

-- =====================================================================
-- \231\139\188\231\190\164\239\188\136\228\185\159\229\143\175\228\187\165\230\152\175\229\136\165\231\154\132\231\140\155\231\141\184\239\188\137
-- =====================================================================
K.pack = {
    cast = function(c)
        local s, sty = c.s, c.S
        FX.sound("howl"); FX.sound("roar")
        local dx, dy = cos(c.dir), sin(c.dir)
        local nx, ny = -dy, dx
        local right = dx - dy > 0
        for i = 1, s.n do
            local off = (i - (s.n + 1) / 2) * (s.gap or 1.05) + rnd(-0.2, 0.2)
            ES.after(rnd(0, 0.35) + abs(off) * 0.05, function()
                local x, y = c.x - dx * 1.6 + nx * off, c.y - dy * 1.6 + ny * off
                local hit, spd, rg = {}, rnd(8.5, 10.5), s.range * c.rg + 1.6
                local tilt = sang(dx, dy)
                if not right then tilt = tilt > 0 and tilt - pi or tilt + pi end
                FX.portal(x, y, c.z, 100, 0.35, sty, 40)
                FX.add({ life = rg / spd, f = rnd(0, 8), step = function(o, dt)
                    x, y = x + dx * spd * dt, y + dy * spd * dt
                    o.f = o.f + dt * 15
                    if ZombRand(2) == 0 then FX.p(col({ tex = T.glow, x = x - dx * 0.5, y = y - dy * 0.5, z = c.z, up = rnd(10, 60), life = 0.4, s0 = 34, s1 = 6, a = 0.5 }, sty.c)) end
                    for _, q in ipairs(Z.near(x, y, c.z, 0.95, 3)) do if not hit[q.z] then
                        hit[q.z] = true
                        FX.slash(q.x, q.y, c.z, c.dir + rnd(-0.6, 0.6), 170, sty, { life = 0.2 }); FX.bits(q.x, q.y, c.z, S.blood, { n = 4, sp = 2.5, up = 66, size = 11, life = 0.5 })
                        Z.hurt(q.z, s.dmg * c.w, { src = { x = x - dx, y = y - dy }, push = 1.8, down = true, st = s.st, sec = s.stSec, pow = c.w, c = sty.k })
                        if ZombRand(3) == 0 then FX.sound("slash", q.x, q.y, c.z) end
                    end end
                end, w0 = function(o, k, t) local a = fade(o, 0.12, 0.3); local sx, sy = at(x, y, c.z, -6); cycle(T.wolf, sx, sy, right and -168 or 168, 120, tilt * 0.6, sty.c[1] * 0.45, sty.c[2] * 0.45, sty.c[3] * 0.5, 0.75 * a, o.f, 0.98) end,
                w1 = function(o, k, t)
                    local a = fade(o, 0.12, 0.3)
                    local sx, sy = at(x, y, c.z, -6)
                    cycle(T.wolf, sx, sy, right and -168 or 168, 120, tilt * 0.6, sty.c[1], sty.c[2], sty.c[3], 0.85 * a, o.f, 0.98); spr(T.glow, sx, sy - 50, 210, 130, 0, sty.c[1], sty.c[2], sty.c[3], 0.42 * a)
                end })
            end)
        end
    end,
    txt = function(s, w) return _L("\228\184\128\232\129\178\231\139\188\229\154\142\239\188\140", 3180) .. s.n .. _L(" \233\154\187", 5889) .. (s.lookName or _L("\233\157\136\231\139\188", 3181)) .. _L("\229\190\158\232\186\171\229\190\140\232\161\157\229\135\186\239\188\140\230\156\157\233\188\160\230\168\153\230\150\185\229\144\145\230\146\178\233\129\142 ", 3182) .. N(s.range) .. _L(" \230\160\188\239\188\140\229\146\172\231\191\187\232\183\175\228\184\138\231\154\132\228\184\128\229\136\135\239\188\140\229\130\183\229\174\179 ", 3183) .. D(s, w) .. stText(s) end,
}

-- =====================================================================
-- \233\170\183\233\171\143\230\137\139 / \230\163\186\230\157\144
-- =====================================================================
K.hands = {
    cast = function(c)
        local s, sec, r = c.s, c.s.sec * c.tm, c.s.r * c.rg
        ES.castPose(c, true)
        local x, y = c.tx, c.ty
        FX.circle(x, y, c.z, r, 1.5, c.S, { spin = -1.2 }); FX.sound("dark", x, y, c.z); FX.sound("rock", x, y, c.z)
        local L = {}
        for i = 1, floor(6 + r * 5) do local a, d = rnd(0, TAU), r * sqrt(ZombRandFloat(0, 1)); L[#L + 1] = { x = x + cos(a) * d, y = y + sin(a) * d, dl = rnd(0, 0.35), f = rint(4) - 1, h = rnd(70, 125), fl = rint(2) == 1 and -1 or 1 } end
        for _, o in ipairs(Z.near(x, y, c.z, r, 30)) do for i = 0, 2 do L[#L + 1] = { x = o.x + cos(i * 2.1) * 0.3, y = o.y + sin(i * 2.1) * 0.3, dl = 0.08 + i * 0.05, f = rint(4) - 1, h = rnd(95, 135), fl = i % 2 == 0 and -1 or 1 } end end
        table.sort(L, function(a, b) return a.x + a.y < b.x + b.y end)
        for i, q in ipairs(L) do if i % 4 == 0 then FX.mist(q.x, q.y, c.z, { 0.45, 0.38, 0.30 }, 90, 0.8, 0.4, 4) end end
        FX.add({ life = sec + 0.4, w0 = function(o, k, t)
            for i, q in ipairs(L) do
                local g = ES.clamp((t - q.dl) / 0.22, 0, 1) * ES.clamp((o.life - t - q.dl * 0.5) / 0.3, 0, 1)
                if g > 0 then
                    local sx, sy = at(q.x, q.y, c.z, -5)
                    -- \229\190\158\229\156\159\232\163\161\233\137\134\229\135\186\228\190\134\239\188\154\229\143\170\231\149\171\233\156\178\229\135\186\229\156\176\233\157\162\231\154\132\233\130\163\228\184\128\230\136\170
                    local tx, uv = FX.tex(T.skhand), T.skhand.uv[q.f]
                    local sway, h, w = sin(t * 5 + i) * 6, q.h * g, q.h * 0.31 * q.fl
                    local v2 = uv[2] + (uv[4] - uv[2]) * g
                    if tx then getRenderer():renderPoly(tx, sx - w + sway, sy - h, sx + w + sway, sy - h, sx + w, sy, sx - w, sy, 0.92, 0.9, 0.86, 1, uv[1], uv[2], uv[3], uv[2], uv[3], v2, uv[1], v2) end
                end
            end
        end, g0 = function(o, k, t) for i, q in ipairs(L) do if i % 2 == 0 then flat(T.dark, q.x, q.y, c.z, 0.34, 0, 0.05, 0.03, 0.02, 0.7 * min(1, t * 4) * min(1, (o.life - t) * 2), 0) end end end })
        local nd = 0.3
        ES.during(sec, function(dt, t)
            if t < nd then return end
            nd = t + 0.4
            for _, o in ipairs(Z.near(x, y, c.z, r)) do Z.hold(o.z, 0.8, 0); Z.hurt(o.z, s.dps * 0.4 * c.w, { dot = true, st = s.st, sec = s.stSec, pow = c.w, c = c.S.k }) end
        end)
    end,
    txt = function(s, w) return _L("\233\188\160\230\168\153\232\153\149 ", 2910) .. N(s.r) .. _L(" \230\160\188\231\154\132\229\156\176\232\163\161\228\188\184\229\135\186\231\132\161\230\149\184\233\170\183\233\171\143\230\137\139\239\188\140\230\138\147\228\189\143\230\174\173\229\177\141 ", 3184) .. N(s.sec) .. _L(" \231\167\146\228\184\141\230\148\190\239\188\140\230\175\143\231\167\146\229\130\183\229\174\179 ", 3185) .. D(s, w, "dps") .. stText(s) end,
}
K.coffins = {
    cast = function(c)
        local s = c.s
        local l = spots(c, c.tx, c.ty, s.r * c.rg, s.n)
        FX.sound("bell")
        for i, q in ipairs(l) do ES.after(0.1 + i * 0.11, function()
            if q.z and not q.z:isDead() then q.x, q.y = q.z:getX(), q.z:getY(); Z.hold(q.z, 1.6, 0) end
            FX.sound("whistle", q.x, q.y, c.z)
            FX.add({ life = 0.26, w0 = function(o, k) local sx, sy = at(q.x, q.y, c.z, -8 + 900 * (1 - k * k)); spr(T.coffin, sx, sy, 98, 154, 0, 0.66, 0.50, 0.40, 1, 0, 1) end, g0 = function(o, k) flat(T.dark, q.x, q.y, c.z, 0.9 * k, 0, 0, 0, 0, 0.6 * k, 0) end,
                done = function()
                    FX.sound("slam", q.x, q.y, c.z); FX.shake(6, 0.25); FX.wave(q.x, q.y, c.z, 2.2, 0.32, 0.8, true); FX.ring(q.x, q.y, c.z, 0.1, 1.9, 0.35, c.S.c, 2, 0.9)
                    FX.decal("crack", q.x, q.y, c.z, 1.1, 8, { 0.05, 0.04, 0.03, 0.9 }, rint(4) - 1)
                    for _ = 1, 4 do FX.mist(q.x + rnd(-0.5, 0.5), q.y + rnd(-0.5, 0.5), c.z, { 0.66, 0.60, 0.52 }, 130, 0.9, 0.5, 5) end
                    ES.dent(c, q.x, q.y, 1.6, 0.8)
                for _, o in ipairs(Z.near(q.x, q.y, c.z, 1.7)) do if o.z ~= q.z then Z.hurt(o.z, s.dmg * 0.4 * c.w, { src = q, push = 1.8, down = true, c = c.S.k }) end end
                    -- \230\163\186\230\157\144\230\153\131\229\185\190\228\184\139\239\188\140\230\178\137\233\128\178\229\156\176\232\163\161
                    FX.add({ life = 1.25, w0 = function(o, k, t)
                        local e = ES.clamp((t - 0.55) / 0.65, 0, 1)
                        local sx, sy = at(q.x, q.y, c.z, -8)
                        local tx, uv, h = FX.tex(T.coffin), T.coffin.uv[0], 154 * (1 - e)
                        local sh = t < 0.55 and sin(t * 60) * 3 or 0
                        if tx and h > 2 then getRenderer():renderPoly(tx, sx - 49 + sh, sy - h, sx + 49 + sh, sy - h, sx + 49 + sh, sy, sx - 49 + sh, sy, 0.66, 0.50, 0.40, 1, uv[1], uv[2], uv[3], uv[2], uv[3], uv[2] + (uv[4] - uv[2]) * (1 - e), uv[1], uv[2] + (uv[4] - uv[2]) * (1 - e)) end
                    end })
                    if q.z then q.z:setAlphaAndTarget(0, 0) end
                    ES.after(0.6, function() if q.z and not q.z:isDead() then
                        if q.z:getHealth() <= s.dmg * c.w * ES.skillDmg * ES.conf().dmg or ES.bug == nil then ES.bug.erase(q.z, true) else q.z:setAlphaAndTarget(0, 1); Z.hurt(q.z, s.dmg * c.w, { src = q, down = true, c = c.S.k }) end
                    end end)
                end })
        end) end
    end,
    txt = function(s, w) return _L("\229\190\158\229\164\169\228\184\138\231\160\184\228\184\139\230\156\128\229\164\154 ", 3186) .. s.n .. _L(" \229\143\163\230\163\186\230\157\144\239\188\140\230\138\138\230\174\173\229\177\141\233\151\156\233\128\178\229\142\187\230\178\137\229\136\176\229\156\176\228\184\139\239\188\140\229\130\183\229\174\179 ", 3187) .. D(s, w) .. _L("\239\188\140\230\173\187\230\142\137\231\154\132\233\128\163\229\177\141\233\171\148\233\131\189\228\184\141\229\137\169", 3188) end,
}

-- =====================================================================
-- \231\162\142\233\143\161\239\188\154\230\149\180\229\128\139\231\149\171\233\157\162\229\131\143\231\142\187\231\146\131\228\184\128\230\168\163\231\162\142\230\142\137
-- =====================================================================
K.shatter = {
    cast = function(c)
        local s, sty = c.s, c.S
        local r = s.r * c.rg
        local x, y = c.x, c.y
        FX.sound("ice"); FX.circle(x, y, c.z, min(8, r * 0.7), 1.5, sty, { spin = 0.4 })
        for _, o in ipairs(Z.near(x, y, c.z, r)) do Z.hold(o.z, 0.9, 0) end
        ES.during(0.55, function(dt, t) FX.bend(6, x, y, c.z, 60, r, min(1, t / 0.5), 0.8) end, function()
            FX.sound("glass"); FX.sound("sever"); FX.flash({ 0.85, 0.95, 1 }, 0.45, 0.25); FX.shake(13, 0.5)
            FX.add({ life = 0.55, step = function(o) FX.bend(6, x, y, c.z, 60, r * (1 + o.t), 1 - o.t / 0.55, 0.8) end })
            -- \229\177\143\229\185\149\228\184\138\231\154\132\231\142\187\231\146\131\231\137\135\229\190\128\228\184\139\230\142\137
            local SW, SH = FX.size()
            local px, py = at(x, y, c.z, 60)
            local G = {}
            for i = 1, 46 do
                local a, d = rnd(0, TAU), rnd(40, 760)
                local q = { x = px + cos(a) * d, y = py + sin(a) * d * 0.7, vx = cos(a) * rnd(60, 260), vy = rnd(-260, 60), r = rnd(0, 6), vr = rnd(-7, 7), p = {}, b = rnd(0.5, 1), s = rnd(-3, 3) }
                local n = rnd(16, 58)
                for k = 0, 3 do local e = k * pi / 2 + rnd(-0.5, 0.5); q.p[k * 2 + 1], q.p[k * 2 + 2] = cos(e) * n * rnd(0.5, 1.2), sin(e) * n * rnd(0.5, 1.2) end
                G[i] = q
            end
            FX.add({ life = 1.5, w1 = function(o, k, t)
                local R, tx = getRenderer(), FX.tex(T.px)
                if not tx then return end
                local dt = FX.dt
                for i = 1, #G do
                    local q = G[i]
                    q.vy = q.vy + 900 * dt; q.x, q.y, q.r = q.x + q.vx * dt, q.y + q.vy * dt, q.r + q.vr * dt
                    local co, si, sq = cos(q.r), sin(q.r), cos(t * q.s * 2)
                    local p = q.p
                    local a = (0.10 + 0.34 * abs(sin(t * 6 + i))) * (1 - k) * q.b
                    R:renderPoly(tx, q.x + p[1] * co * sq - p[2] * si, q.y + p[1] * si * sq + p[2] * co, q.x + p[3] * co * sq - p[4] * si, q.y + p[3] * si * sq + p[4] * co, q.x + p[5] * co * sq - p[6] * si, q.y + p[5] * si * sq + p[6] * co, q.x + p[7] * co * sq - p[8] * si, q.y + p[7] * si * sq + p[8] * co,
                        0.7 * sty.k[1], 0.85 * sty.k[2], sty.k[3], a, 0.25, 0.25, 0.75, 0.25, 0.75, 0.75, 0.25, 0.75)
                end
            end })
            for i, o in ipairs(Z.near(x, y, c.z, r)) do ES.after(rnd(0, 0.3), function()
                if o.z:isDead() then return end
                for j = 0, 1 do FX.slash(o.z:getX(), o.z:getY(), c.z, rnd(0, TAU), 210, sty, { life = 0.24, up = 66 + j * 16 }) end
                FX.bits(o.z:getX(), o.z:getY(), c.z, S.ice, { n = 5, sp = 3, up = 70, size = 13, life = 0.6 })
                Z.hurt(o.z, s.dmg * c.w, { src = { x = x, y = y }, push = 2.2, down = true, st = s.st, sec = s.stSec, pow = c.w, c = sty.k })
            end) end
            crash(c, x, y, r * 0.5, 4)
        end)
    end,
    txt = function(s, w) return _L("\231\156\188\229\137\141\231\154\132\228\184\150\231\149\140\229\131\143\233\143\161\229\173\144\228\184\128\230\168\163\232\163\130\233\150\139\227\128\129\231\162\142\230\142\137\239\188\140\232\135\170\229\183\177\229\145\168\229\156\141 ", 3189) .. N(s.r) .. _L(" \230\160\188\229\133\167\231\154\132\228\184\128\229\136\135\232\183\159\232\145\151\232\162\171\229\137\178\231\162\142\239\188\140\229\130\183\229\174\179 ", 3190) .. D(s, w) .. stText(s) end,
}

-- =====================================================================
-- \229\185\189\233\157\136\229\136\151\232\187\138
-- =====================================================================
K.train = {
    cast = function(c)
        local s, sty = c.s, c.S
        -- \229\143\170\232\131\189\230\178\191\232\145\151\230\160\188\229\173\144\231\154\132\229\155\155\229\128\139\230\150\185\229\144\145\233\150\139
        local ax, ay = cos(c.dir), sin(c.dir)
        local dx, dy = 0, 0
        if abs(ax) > abs(ay) then dx = ax > 0 and 1 or -1 else dy = ay > 0 and 1 or -1 end
        local cx, cy = c.tx, c.ty
        if dx ~= 0 then cx = c.x else cy = c.y end
        local cars, gap, spd, back = s.cars or 4, 4.6, 23, 13
        local x0, y0 = cx - dx * back, cy - dy * back
        local len = back * 2 + 6 + cars * gap
        local far = dx + dy < 0                                         -- \230\156\157\231\149\171\233\157\162\232\163\161\233\157\162\233\150\139\239\188\154\231\156\139\229\136\176\231\154\132\230\152\175\232\187\138\229\176\190
        local flip = dx ~= 0 and -1 or 1
        FX.sound("train"); FX.sound("ghost")
        FX.text(c.x, c.y, c.z, _L("\230\156\171\231\143\173\232\187\138\233\128\178\231\171\153", 3191), sty.c, true)
        ES.during(0.6, function(dt, t) FX.shake(1 + t * 5, 0.15) end)
        -- \233\144\181\232\187\140\229\133\136\228\186\174\232\181\183\228\190\134
        FX.add({ life = len / spd + 1.2, g1 = function(o, k, t)
            local v = fade(o, 0.4, 0.8)
            for _, e in ipairs({ -0.62, 0.62 }) do local x1, y1 = at(x0 - dy * e, y0 + dx * e, c.z); local x2, y2 = at(x0 + dx * back * 2.6 - dy * e, y0 + dy * back * 2.6 + dx * e, c.z); band(T.glow, x1, y1, x2, y2, 12, sty.c[1], sty.c[2], sty.c[3], 0.85 * v) end
            for i = 0, floor(back * 2.6) do local x, y = x0 + dx * i, y0 + dy * i; local x1, y1 = at(x - dy * 0.85, y + dx * 0.85, c.z); local x2, y2 = at(x + dy * 0.85, y - dx * 0.85, c.z); band(T.glow, x1, y1, x2, y2, 9, sty.c[1], sty.c[2], sty.c[3], 0.42 * v) end
        end })
        ES.after(0.35, function()
            local pos, hit, nb, ns = 0, {}, 0, 0
            local function car(i, f, a)
                local p = pos - i * gap
                if p < 0 then return end
                local x, y = x0 + dx * p, y0 + dy * p
                local sx, sy = at(x, y, c.z, 0)
                local e = min(1, p / 3) * min(1, (len - pos) / 6) * a * 0.9
                spr(T.train, sx, sy + sin(pos * 2 + i) * 1.5, 500 * flip, 389, 0, 1, 1, 1, e, f, 0.755)
            end
            FX.add({ life = len / spd, step = function(o, dt)
                pos = pos + spd * dt
                local hx, hy = x0 + dx * (pos + 1.8), y0 + dy * (pos + 1.8)
                if o.t > nb and pos < back * 2 + 3 then nb = o.t + 0.07; crash(c, hx, hy, 1.9, 7); FX.shake(9, 0.2) end
                if o.t > ns then ns = o.t + 0.05; FX.smoke(x0 + dx * (pos + 0.9), y0 + dy * (pos + 0.9), c.z, { 0.35, 0.75, 0.75 }, 190, 1.1, 0.5, 190); FX.bits(hx, hy, c.z, sty, { n = 2, r = 1, sp = 4, vz = 150, up = 20, size = 17, life = 0.6 }) end
                local bx, by = x0 + dx * (pos - cars * gap - 2.2), y0 + dy * (pos - cars * gap - 2.2)
                for _, q in ipairs(Z.line(bx, by, hx, hy, c.z, 1.35)) do if not hit[q.z] then
                    hit[q.z] = true
                    Z.hurt(q.z, s.dmg * c.w, { src = { x = q.x - dx * 2 + dy * rnd(-1, 1), y = q.y - dy * 2 + dx * rnd(-1, 1) }, push = 8, down = true, up = ZombRand(3) == 0, st = s.st, sec = s.stSec, pow = c.w, c = sty.k })
                    FX.burst(q.x, q.y, c.z, 66, 190, sty.k, 0.2); FX.sound("impact", q.x, q.y, c.z)
                    if ES.phys then ES.phys.blood(q.x, q.y, c.z, 6) end
                end end
            end, w0 = function()
                if far then car(0, 1, 1); for i = 1, cars do car(i, 2, 1) end else for i = cars, 1, -1 do car(i, 2, 1) end; car(0, 0, 1) end
            end, w1 = function()
                local hx, hy = x0 + dx * (pos + 1.9), y0 + dy * (pos + 1.9)
                if not far then                                          -- \232\187\138\233\160\173\231\135\136
                    local ax2, ay2 = at(hx, hy, c.z, 78)
                    local bx, by = at(hx + dx * 7, hy + dy * 7, c.z, 10)
                    band(T.glow, ax2, ay2, bx, by, 210, sty.k[1], sty.k[2], sty.k[3], 0.40); spr(T.flare, ax2, ay2, 300, 300, 0, 0.8, 1, 0.95, 0.95); spr(T.glow, ax2, ay2, 240, 240, 0, sty.c[1], sty.c[2], sty.c[3], 0.8)
                end
                for i = 0, cars do local p = pos - i * gap; if p > 0 then local sx, sy = at(x0 + dx * p, y0 + dy * p, c.z, 60); spr(T.glow, sx, sy, 560, 380, 0, sty.c[1], sty.c[2], sty.c[3], 0.17) end end
            end })
        end)
    end,
    txt = function(s, w) return _L("\228\184\128\229\136\151\230\142\155\232\145\151 ", 3192) .. (s.cars or 4) .. _L(" \231\175\128\232\187\138\229\187\130\231\154\132\229\185\189\233\157\136\229\136\151\232\187\138\233\179\180\232\145\151\230\177\189\231\172\155\229\190\158\228\189\160\232\186\171\233\130\138\232\161\157\233\129\142\239\188\140\230\146\158\231\169\191\232\183\175\228\184\138\231\154\132\231\137\134\239\188\140\230\138\138\228\184\128\230\149\180\230\162\157\231\183\154\228\184\138\231\154\132\230\174\173\229\177\141\229\133\168\233\131\168\230\146\158\233\163\155\239\188\140\229\130\183\229\174\179 ", 3193) .. D(s, w) .. stText(s) end,
}

-- =====================================================================
-- \231\165\158\230\142\140\239\188\154\229\183\168\229\164\167\231\154\132\233\135\145\232\137\178\230\137\139\230\142\140\229\190\158\229\164\169\232\128\140\233\153\141
-- =====================================================================
local GOLD = { c = { 1, 0.72, 0.22 }, k = { 1, 0.96, 0.72 } }
function W.palm(c, x, y, r, dmg, o)
    o = o or {}
    local sty = c.S
    local size, H = r * 150, 1250
    if o.word ~= false then W.word(x, y, c.z, 330 + r * 30, "buddha", 210 + r * 14, sty.c, 1.15) end
    FX.add({ life = 0.62, g1 = function(s, k) flat(T.palm, x, y, c.z, r * (0.5 + 0.5 * k), 0.785, sty.c[1], sty.c[2], sty.c[3], 0.7 * k); flat(T.rings, x, y, c.z, r * (1.5 - 0.5 * k), 0, sty.c[1], sty.c[2], sty.c[3], k, 0) end,
        w0 = function(s, k, t)
            local q = k * k
            local sx, sy = at(x, y, c.z, H * (1 - q) + 6)
            spr(T.palm, sx, sy, size * (0.75 + 0.25 * q), size * (0.75 + 0.25 * q) * (1 - 0.30 * q), 0, 1, 1, 1, min(1, t / 0.12), 0, 0.80)
        end, w1 = function(s, k, t)
            local q = k * k
            local sx, sy = at(x, y, c.z, H * (1 - q) + 6)
            for i = -2, 2 do spr(T.bits, sx + i * size * 0.16, sy - size * 0.9, size * 0.13, size * 1.5, 0, sty.c[1], sty.c[2], sty.c[3], 0.75 * k, 57) end
            spr(T.glow, sx, sy - size * 0.35, size * 1.5, size * 1.3, 0, sty.c[1], sty.c[2], sty.c[3], 0.38)
        end, done = function()
            FX.sound("slam", x, y, c.z); FX.sound("gong", x, y, c.z); FX.sound("bigboom", x, y, c.z)
            FX.shake(12 + r * 1.6, 0.8); FX.flash(sty.k, 0.24, 0.25)
            FX.wave(x, y, c.z, r * 2.1, 0.75, 1, true); FX.ring(x, y, c.z, r * 0.4, r * 1.9, 0.6, sty.c, 1, 1); FX.ring(x, y, c.z, r * 0.4, r * 1.6, 0.5, sty.k, 0, 0.9)
            FX.decal("crack", x, y, c.z, r * 1.25, 18, { 0.05, 0.04, 0.03, 0.95 }, rint(4) - 1); FX.decal("crack", x, y, c.z, r * 1.2, 5, sty.c, rint(4) - 1, true)
            -- \230\142\140\229\141\176\239\188\154\229\133\136\229\135\185\228\184\139\229\142\187\231\153\188\229\133\137\239\188\140\229\134\141\230\133\162\230\133\162\229\134\183\230\142\137
            FX.add({ life = 18, g0 = function(s, k, t) flat(T.palm, x, y, c.z, r * 0.98, 0.785, 0.09, 0.07, 0.05, 0.85 * min(1, (s.life - t) / 3)) end, g1 = function(s, k, t) if t < 3 then flat(T.palm, x, y, c.z, r * 0.98, 0.785, sty.c[1], sty.c[2] * 0.7, sty.c[3] * 0.4, 0.9 * (1 - t / 3)) end end })
            for i = 0, 15 do local a = i * TAU / 16; FX.mist(x + cos(a) * r * 0.8, y + sin(a) * r * 0.8, c.z, { 0.74, 0.66, 0.54 }, 200 + r * 16, 1.3, 0.55, 10) end
            FX.sparks(x, y, c.z, GOLD, 10 + r * 2, r * 0.8); FX.light(x, y, c.z, sty.c, r + 8, 0.6)
            area(c, x, y, r, dmg, { push = 3.4, down = true, up = true }); crash(c, x, y, r, 6)
            if o.after then o.after() end
        end })
end
K.palmfall = {
    cast = function(c)
        local s = c.s
        ES.castPose(c, true)
        FX.sound("holy"); FX.circle(c.tx, c.ty, c.z, s.r * 1.1, 1.6, c.S, { spin = 0.5 })
        local n = s.n or 1
        for i = 1, n do ES.after((i - 1) * (s.gap or 0.42), function()
            local x, y = c.tx, c.ty
            if n > 1 then x, y = ES.aimNow(c); if i > 1 then x, y = x + rnd(-1.4, 1.4), y + rnd(-1.4, 1.4) end end
            W.palm(c, x, y, s.r * c.rg ^ 0.5, s.dmg, { word = i == 1 })
        end) end
    end,
    txt = function(s, w) return ((s.n or 1) > 1 and _L("\233\128\163\231\186\140\230\139\141\228\184\139 ", 3194) .. s.n .. _L(" \233\154\187", 5889) or _L("\228\184\128\233\154\187", 3195)) .. _L("\229\183\168\229\164\167\231\154\132\233\135\145\232\137\178\230\137\139\230\142\140\229\190\158\229\164\169\232\128\140\233\153\141\239\188\140\230\139\141\229\156\168\233\188\160\230\168\153\232\153\149\239\188\140", 3196) .. N(s.r) .. _L(" \230\160\188\229\133\167\229\130\183\229\174\179 ", 2818) .. D(s, w) .. _L("\239\188\140\229\156\176\228\184\138\231\149\153\228\184\139\230\142\140\229\141\176", 3197) .. stText(s) end,
}
