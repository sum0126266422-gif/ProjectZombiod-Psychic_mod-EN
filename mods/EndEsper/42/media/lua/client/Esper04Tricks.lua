-- =====================================================================
--  \232\182\133\232\131\189\229\138\155 \194\183 \231\179\187\231\181\177\231\180\154\231\154\132 BUG \230\138\128\232\131\189\239\188\154\231\132\161\233\153\144\230\154\171\229\129\156\227\128\129\229\133\168\233\129\184\229\136\170\233\153\164\227\128\129\232\151\141\229\177\143\227\128\129\233\135\141\229\138\155\230\173\184\233\155\182\227\128\129\231\169\191\230\168\161\227\128\129\230\149\184\229\128\188\230\186\162\229\135\186......
--  \233\128\153\228\186\155\228\184\141\232\172\155\229\130\183\229\174\179\227\128\129\228\184\141\232\172\155\233\129\147\231\144\134\239\188\140\229\143\170\230\156\137\231\179\187\231\181\177\231\180\154\232\131\189\231\148\168
--  Project Zomboid B42 -- \229\150\174\230\169\159\227\128\129\232\129\175\230\169\159\233\131\189\232\131\189\231\148\168
-- =====================================================================
local ES = Esper
if not ES or not ES.kinds then return end
local FX, Z, K = ES.fx, ES.z, ES.kinds
local T, S = FX.T, FX.S
local floor, sin, cos, sqrt, abs, max, min, atan2, pi = math.floor, math.sin, math.cos, math.sqrt, math.abs, math.max, math.min, math.atan2, math.pi
local TAU = pi * 2
local rnd, rint = FX.rnd, FX.rint
local at, spr, flat, band, col, fade = FX.at, FX.spr, FX.flat, FX.band, FX.col, FX.fade
local N = ES.txtN
local BUG = {}
ES.bug = BUG
local CY, WH, MG = { 0.15, 0.96, 1 }, { 1, 1, 1 }, { 1, 0.15, 0.85 }
local BITS = { CY, WH, MG, { 0.30, 1, 0.45 }, CY }
local INF = 1000000

-- =====================================================================
-- \229\176\143\229\183\165\229\133\183
-- =====================================================================
-- \231\149\171\233\157\162\230\149\133\233\154\156\228\184\128\228\184\139
function BUG.glitch(life, power)
    FX.screen(life, function(P, k)
        local q = (1 - k) * power
        P.glitch, P.split, P.scan = max(P.glitch, q), max(P.split, q * 0.7), max(P.scan, q * 0.6)
    end)
end
-- \232\186\171\233\171\148\231\162\142\230\136\144\228\184\128\229\160\134\229\176\143\230\150\185\229\161\138\230\149\163\230\142\137
function BUG.dissolve(x, y, z, n, up)
    for _ = 1, floor(n * (FX.quality or 1) + 0.5) do
        FX.p(col({ tex = T.px, x = x + rnd(-0.24, 0.24), y = y + rnd(-0.24, 0.24), z = z, up = rnd(6, up or 125), vx = rnd(-0.5, 0.5), vy = rnd(-0.5, 0.5), vz = rnd(10, 190), life = rnd(0.35, 0.95), s0 = rnd(5, 16), s1 = 1, a = 1 }, BITS[rint(#BITS)]))
    end
end
-- \229\190\158\228\184\150\231\149\140\232\163\161\230\138\185\230\142\137\228\184\128\233\154\187\239\188\140\228\184\141\231\149\153\229\177\141\233\171\148
function BUG.erase(z, light)
    if z:isDead() then return end
    local p = ES.me()
    local x, y, lv = z:getX(), z:getY(), z:getZ()
    BUG.dissolve(x, y, lv, light and 5 or 16)
    if z:getZ() ~= floor(lv) then z:setZ(floor(lv)) end
    Z.free(z)
    z:removeFromWorld(); z:removeFromSquare()
    if not z.man then p:setZombieKills(p:getZombieKills() + 1); if ES.onKill then ES.onKill(z, { banish = true }) end end
end
-- \232\188\137\229\133\165\231\154\132\229\133\168\233\131\168\230\174\173\229\177\141\239\188\136\228\184\141\229\143\170\233\153\132\232\191\145 45 \230\160\188\239\188\137\239\188\155r \231\181\166\228\186\134\229\176\177\229\143\170\232\166\129\233\128\153\233\186\188\233\129\160\228\187\165\229\133\167\231\154\132
local function everyone(r)
    local p, out = ES.me(), {}
    local x, y = p:getX(), p:getY()
    if r then for _, o in ipairs(Z.near(x, y, p:getZ(), r)) do out[#out + 1] = { z = o.z, x = o.x, y = o.y, lv = p:getZ(), d = o.d } end
    else
        for _, o in ipairs(Z.all()) do if not o.pal then out[#out + 1] = { z = o.z, x = o.x, y = o.y, lv = o.lv, d = (o.x - x) ^ 2 + (o.y - y) ^ 2 } end end          -- \229\133\168\229\156\150\231\154\132\230\139\155\229\188\143\229\143\170\229\176\141\230\174\173\229\177\141
        local seen = {}
        for _, o in ipairs(out) do seen[o.z] = true end
        local l = getCell():getZombieList()
        for i = 0, l:size() - 1 do local z = l:get(i); if not seen[z] and not z:isDead() then out[#out + 1] = { z = z, x = z:getX(), y = z:getY(), lv = z:getZ(), d = (z:getX() - x) ^ 2 + (z:getY() - y) ^ 2 } end end
    end
    table.sort(out, function(a, b) return a.d < b.d end)
    return out
end
BUG.everyone = everyone
-- \228\184\150\231\149\140\232\163\161\229\189\136\229\135\186\228\184\128\229\128\139\229\160\177\233\140\175\231\170\151\229\143\163\239\188\154f \231\172\172\229\185\190\229\128\139\239\188\140size \229\164\167\229\176\143\239\188\140life \229\129\156\229\164\154\228\185\133
function BUG.window(x, y, z, up, f, size, life, trail)
    local w, h = 336 * size, 144 * size
    return FX.add({ life = life, w0 = function(s, k, t)
        local q = min(1, t / 0.09)
        q = q * (2 - q)
        local a = s.life - t < 0.12 and (s.life - t) / 0.12 or 1
        local sx, sy = at(x, y, z, up)
        for i = trail or 0, 1, -1 do spr(T.windows, sx - i * 11, sy - i * 11, w, h, 0, 1, 1, 1, a, f) end                -- \230\139\150\229\189\177\239\188\154\229\141\161\230\173\187\231\154\132\231\170\151\229\143\163
        spr(T.windows, sx, sy, w * q, h * q, 0, 1, 1, 1, a, f)
    end })
end
-- \228\184\128\233\129\147\228\187\163\231\162\188\233\155\168
local function codeRain(x, y, z, c, life, h)
    local f, w = rint(8) - 1, rnd(20, 30)
    FX.add({ life = life, w1 = function(s, k, t)
        local sx, sy = at(x, y, z, 0)
        spr(T.code, sx, sy + 10, w, h * min(1, t / 0.25), 0, c[1], c[2], c[3], fade(s, 0.1, 0.35), f, 1)
    end })
end
BUG.codeRain = codeRain

-- =====================================================================
-- 1 \231\132\161\233\153\144\230\154\171\229\129\156\239\188\154\230\140\137\228\184\128\228\184\139\229\129\156\239\188\140\229\134\141\230\140\137\228\184\128\228\184\139\230\137\141\231\185\188\231\186\140
-- =====================================================================
function BUG.play()
    local o = ES.paused
    if not o then return end
    ES.paused = nil
    o.out = o.t or 0
    FX.sound("play"); FX.sound("timego")
    FX.log(_L("> \228\184\150\231\149\140.\230\153\130\233\150\147 = 1x   \231\185\188\231\186\140\230\146\173\230\148\190", 3074), WH)
    ES.onTimeGo = nil
    Z.goWorld()
    local p = ES.me()
    FX.flash({ 0.8, 1, 1 }, 0.35, 0.3); FX.shake(8, 0.4)
    for i = 0, 2 do ES.after(i * 0.07, function() FX.ring(p:getX(), p:getY(), p:getZ(), 0.2, 18, 0.7, i == 1 and WH or CY, i % 2, 0.9) end) end
    FX.wave(p:getX(), p:getY(), p:getZ(), 12, 0.7, 0.9, true)
end
K.pause = {
    cast = function(c)
        if ES.paused then BUG.play(); return end
        if Z.worldStopped() then Z.goWorld() end
        local gt = getGameTime()
        local o = { tod = min(23.95, gt:getTimeOfDay()), t = 0 }          -- \229\129\156\229\156\168\233\155\182\233\187\158\229\137\141\228\184\128\231\158\172\233\150\147\231\154\132\232\169\177\239\188\140\230\175\143\228\184\128\229\185\128\233\131\189\230\156\131\232\183\168\233\129\142\233\155\182\233\187\158\239\188\140\230\151\165\230\156\159\228\184\128\231\155\180\229\190\128\229\190\140\232\183\179
        ES.paused = o
        ES.onTimeGo = nil
        Z.stopWorld(INF)
        ES.clockwork({ sty = S.system, stop = function() return ES.paused ~= o end })          -- \230\178\146\230\156\137\230\156\159\233\153\144\231\154\132\230\154\171\229\129\156\239\188\154\233\144\152\228\184\128\231\155\180\230\187\180\231\173\148\229\136\176\228\189\160\230\140\137\231\185\188\231\186\140
        FX.sound("pause"); FX.log(_L("> \228\184\150\231\149\140.\230\153\130\233\150\147 = 0", 3075)); FX.log(_L("\229\183\178\230\154\171\229\129\156\227\128\130\229\134\141\230\140\137\228\184\128\230\172\161\231\185\188\231\186\140\239\188\140\230\178\146\230\156\137\230\153\130\233\150\147\233\153\144\229\136\182\227\128\130", 3076), WH)
        FX.shake(5, 0.3)
        -- \231\149\171\233\157\162\239\188\154\228\184\128\229\156\136\229\143\141\232\137\178\229\190\158\228\189\160\232\186\171\228\184\138\230\142\131\233\129\142\229\142\187\239\188\140\229\190\140\233\157\162\231\149\153\228\184\139\231\129\176\231\153\189\231\154\132\233\140\132\229\131\143\229\184\182\231\149\171\233\157\162
        FX.screen(INF, function(P, _, t, scr)
            o.t = t
            local q = min(1, t / 0.55)
            q = q * (2 - q)
            local v = 1
            if o.out then v = max(0, 1 - (t - o.out) / 0.45); if v <= 0 then scr.dead = true; return end end          -- \230\148\182\230\142\137\233\128\153\228\184\128\229\177\164\239\188\140\228\184\141\231\132\182\230\129\162\229\190\169\228\187\165\229\190\140\233\130\132\230\156\131\229\129\182\231\136\190\232\138\177\229\177\143
            P.gray, P.keep, P.gr, P.soft = v, 0, 0.05 + q * 2.4, 0.12          -- \229\129\156\232\145\151\231\154\132\230\153\130\229\128\153\230\149\180\229\128\139\231\149\171\233\157\162\228\184\128\231\155\180\230\152\175\233\187\145\231\153\189\231\154\132
            if t < 0.6 then P.inv, P.r1, P.r2 = 1 - t / 0.6, 0.02 + q * 1.9, max(0, q * 1.9 - 0.30) end
            local mx, my = FX.frac(ES.me():getX(), ES.me():getY(), ES.me():getZ(), 60)
            P.cx, P.cy = mx, my
            P.scan, P.vig = 0.42 * v, 0.40 * v
            if not o.out and ZombRand(90) == 0 then o.jit = 0.12 end
            if o.jit and o.jit > 0 then P.glitch = o.jit; o.jit = o.jit - 0.01 end
        end)
        -- \229\133\169\230\162\157\232\177\142\230\157\160\239\188\154\229\133\136\229\156\168\230\173\163\228\184\173\233\150\147\233\150\131\228\184\128\228\184\139\239\188\140\229\134\141\231\184\174\229\136\176\229\143\179\228\184\138\232\167\146
        FX.over(INF, function(_, t, tm, W, H, me)
            if o.out then me.dead = true; return end
            local R = getRenderer()
            local k = min(1, max(0, (t - 0.55) / 0.35))
            k = k * k * (3 - 2 * k)
            local s = 78 + (17 - 78) * k
            local x, y = W * 0.5 + (W - 210 - W * 0.5) * k, H * 0.42 + (108 - H * 0.42) * k
            local a = t < 0.12 and t / 0.12 or k >= 1 and (floor(t * 1.4) % 2 == 0 and 0.95 or 0.45) or 0.92
            local px = FX.tex(T.px)
            if px then for _, d in ipairs({ -1, 1 }) do local cx = x + d * s * 0.42; R:renderPoly(px, cx - s * 0.22, y - s * 0.72, cx + s * 0.22, y - s * 0.72, cx + s * 0.22, y + s * 0.72, cx - s * 0.22, y + s * 0.72, 1, 1, 1, a, 0.25, 0.25, 0.75, 0.25, 0.75, 0.75, 0.25, 0.75) end end
            if k >= 1 then tm:DrawString(UIFont.Large, x + 25, y - 15, _L("\229\183\178\230\154\171\229\129\156", 3077), 0, 0, 0, 0.8); tm:DrawString(UIFont.Large, x + 24, y - 16, _L("\229\183\178\230\154\171\229\129\156", 3077), 1, 1, 1, 0.92) end
        end)
        -- \230\153\130\233\144\152\228\185\159\229\129\156\239\188\154\228\184\128\231\155\180\230\139\137\229\155\158\230\140\137\228\184\139\231\154\132\233\130\163\228\184\128\229\136\187
        ES.during(INF, function() if ES.paused ~= o then return true end; gt:setTimeOfDay(o.tod) end)
    end,
    txt = function() return _L("\230\149\180\229\128\139\228\184\150\231\149\140\229\129\156\228\184\139\228\190\134\239\188\140\230\178\146\230\156\137\230\153\130\233\150\147\233\153\144\229\136\182\239\188\140\233\128\163\230\153\130\233\144\152\233\131\189\228\184\141\232\181\176\239\188\140\229\143\170\230\156\137\228\189\160\232\131\189\229\139\149\227\128\130\229\134\141\230\140\137\228\184\128\230\172\161\230\137\141\231\185\188\231\186\140\239\188\154\229\129\156\228\189\143\230\156\159\233\150\147\228\189\160\230\137\147\229\135\186\231\154\132\229\130\183\229\174\179\229\156\168\233\130\163\228\184\128\229\136\187\228\184\128\232\181\183\231\148\159\230\149\136", 3078) end,
}

-- =====================================================================
-- 2 \229\133\168\233\129\184\227\128\129\229\136\170\233\153\164
-- =====================================================================
K.delall = {
    cast = function(c)
        local l = everyone()
        if #l == 0 then ES.say(c.p, _L("\230\178\146\230\156\137\229\143\175\228\187\165\229\136\170\233\153\164\231\154\132\230\157\177\232\165\191", 3079), false); return false end
        FX.log(_L("> \233\129\184\229\143\150.\229\133\168\233\131\168( \230\174\173\229\177\141 )", 3080)); FX.sound("type")
        for i, o in ipairs(l) do Z.hold(o.z, 2.2, 0) end
        -- \229\131\143\230\161\140\233\157\162\228\184\138\228\184\128\230\168\163\230\139\137\228\184\128\229\128\139\233\129\184\230\161\134\239\188\140\231\189\169\228\189\143\231\154\132\233\131\189\230\137\147\228\184\138\230\161\134
        FX.add({ life = 1.42, w1 = function(s, k, t)
            local W, H = FX.size()
            local px, py = at(c.p:getX(), c.p:getY(), c.p:getZ(), 60)
            local q = min(1, t / 0.55)
            q = q * (2 - q)
            local x0, y0, x1, y1 = px + (14 - px) * q, py + (14 - py) * q, px + (W - 14 - px) * q, py + (H - 14 - py) * q
            local a = t > 1.25 and (1.42 - t) / 0.17 or 1
            FX.rect(x0, y0, x1 - x0, y1 - y0, { 0.10, 0.42, 0.85 }, 0.10 * a); FX.frame(x0, y0, x1 - x0, y1 - y0, 3, { 0.35, 0.75, 1 }, 0.85 * a)
            for i = 1, min(#l, 70) do
                local o = l[i]
                if not o.z:isDead() then
                    local sx, sy = at(o.z:getX(), o.z:getY(), o.lv, 0)
                    if sx > x0 and sx < x1 and sy > y0 and sy < y1 then FX.rect(sx - 27, sy - 128, 54, 134, { 0.15, 0.50, 1 }, 0.22 * a); FX.frame(sx - 27, sy - 128, 54, 134, 2, { 0.6, 0.9, 1 }, 0.9 * a) end
                end
            end
        end })
        -- \231\162\186\232\170\141\231\170\151\229\143\163\239\188\140\231\132\182\229\190\140\233\188\160\230\168\153\232\135\170\229\183\177\233\187\158\227\128\140\230\152\175\227\128\141
        ES.after(0.6, function()
            FX.sound("ding")
            BUG.window(c.p:getX() + 0.4, c.p:getY() + 0.4, c.p:getZ(), 210, 1, 1.05, 0.85)
            FX.add({ life = 0.85, w0 = function(s, k, t)
                local sx, sy = at(c.p:getX() + 0.4, c.p:getY() + 0.4, c.p:getZ(), 210)
                local q = min(1, t / 0.5)
                q = q * q * (3 - 2 * q)
                local d = t > 0.55 and t < 0.68 and 26 or 32
                spr(T.glyph32, sx + 190 - 236 * q + 10, sy + 170 - 118 * q + 12, d, d, 0, 1, 1, 1, 1, FX.Glyph.cursor)
            end })
        end)
        ES.after(1.24, function() FX.sound("pick") end)
        ES.after(1.42, function()
            FX.sound("trash"); BUG.glitch(0.45, 0.9); FX.shake(5, 0.3)
            local n = 0
            for i, o in ipairs(l) do ES.after(min(0.5, i * 0.012), function() if not o.z:isDead() then n = n + 1; BUG.erase(o.z, i > 45) end end) end
            ES.after(0.62, function() FX.log(_L("\229\183\178\229\136\170\233\153\164 ", 3081) .. n .. _L(" \229\128\139\231\137\169\228\187\182\239\188\140\232\179\135\230\186\144\229\155\158\230\148\182\231\173\146\229\183\178\230\184\133\231\169\186\227\128\130", 3082), WH) end)
        end)
    end,
    txt = function() return _L("\229\133\168\233\129\184\231\149\171\233\157\162\229\133\167\229\164\150\229\183\178\231\182\147\232\188\137\229\133\165\231\154\132\230\137\128\230\156\137\230\174\173\229\177\141\239\188\140\229\189\136\229\135\186\231\162\186\232\170\141\231\170\151\229\143\163\239\188\140\233\187\158\227\128\140\230\152\175\227\128\141\239\188\140\229\133\168\233\131\168\229\190\158\228\184\150\231\149\140\232\163\161\229\136\170\233\153\164\239\188\140\233\128\163\229\177\141\233\171\148\233\131\189\228\184\141\231\149\153", 3083) end,
}

-- =====================================================================
-- 3 \232\151\141\229\177\143
-- =====================================================================
K.bsod = {
    cast = function(c)
        local sec = 2.5
        BUG.glitch(0.4, 1.2); FX.sound("glitch")
        local was = Z.worldStopped()
        if not was then ES.onTimeGo = nil; Z.stopWorld(sec + 0.45) end
        ES.after(0.32, function()
            FX.sound("bsod")
            FX.screen(sec, function(P, k, t) P.bsod = 1; P.pix = t < 0.12 and 0.5 or 0 end)
            FX.over(sec, function(k, t, tm, W, H)
                local x, y = floor(W * 0.13), floor(H * 0.20)
                local pc = min(100, floor(k * 1.12 * 100 / 7) * 7 + (k > 0.88 and 2 or 0))
                tm:DrawString(UIFont.Massive, x, y, ":(", 1, 1, 1, 1)
                y = y + 130
                for _, s in ipairs({ _L("\228\189\160\231\154\132\230\174\173\229\177\141\233\129\135\229\136\176\229\149\143\233\161\140\239\188\140\233\156\128\232\166\129\233\135\141\230\150\176\229\149\159\229\139\149\227\128\130", 3084), _L("\230\136\145\229\128\145\230\173\163\229\156\168\230\148\182\233\155\134\228\184\128\228\186\155\233\140\175\232\170\164\232\179\135\232\168\138\239\188\140\231\132\182\229\190\140\230\155\191\228\189\160\229\136\170\233\153\164\231\137\160\229\128\145\227\128\130", 3085), "", _L("\229\183\178\229\174\140\230\136\144 ", 3086) .. min(100, pc) .. "%", "" }) do tm:DrawString(UIFont.Large, x, y, s, 1, 1, 1, 1); y = y + 34 end
                tm:DrawString(UIFont.Medium, x, y, _L("\229\129\156\230\173\162\228\187\163\231\162\188\239\188\154ZOMBIE_NOT_HANDLED", 3087), 0.85, 0.94, 1, 1); tm:DrawString(UIFont.Medium, x, y + 24, _L("\229\164\177\230\149\151\231\154\132\231\168\139\229\188\143\239\188\154virus.sys", 3088), 0.85, 0.94, 1, 1)
            end)
        end)
        ES.after(0.32 + sec, function()
            FX.flash(WH, 0.9, 0.5); FX.sound("bigboom"); FX.shake(16, 0.7); BUG.glitch(0.5, 0.8)
            local x, y, z = c.p:getX(), c.p:getY(), c.p:getZ()
            FX.wave(x, y, z, 16, 0.8, 1, true); FX.ring(x, y, z, 0.3, 20, 0.8, CY, 1, 1)
            for i, o in ipairs(everyone()) do ES.after(min(0.7, sqrt(o.d) * 0.02), function()
                if o.z:isDead() then return end
                if i <= 60 then BUG.dissolve(o.z:getX(), o.z:getY(), o.z:getZ(), 6) end
                Z.kill(o.z, { src = { x = x, y = y }, push = 5, down = true, up = i % 3 == 0 })
            end) end
        end)
    end,
    txt = function() return _L("\230\149\180\229\128\139\231\149\171\233\157\162\232\151\141\229\177\143 2.5 \231\167\146\239\188\140\233\128\178\229\186\166\229\136\176 100% \230\153\130\239\188\140\230\137\128\230\156\137\229\183\178\231\182\147\232\188\137\229\133\165\231\154\132\230\174\173\229\177\141\231\149\182\229\160\180\230\173\187\228\186\161\239\188\140\229\177\141\233\171\148\230\156\157\229\155\155\233\157\162\229\133\171\230\150\185\233\163\155\229\135\186\229\142\187", 3089) end,
}

-- =====================================================================
-- 4 \233\135\141\229\138\155 = 0\239\188\140\231\132\182\229\190\140\233\135\141\229\138\155 = 999
-- =====================================================================
K.gravity0 = {
    cast = function(c)
        local s = c.s
        local x, y, z, r = c.x, c.y, floor(c.z), s.r * c.rg
        local l = everyone(r)
        FX.log(_L("> \228\184\150\231\149\140.\233\135\141\229\138\155 = 0", 3090)); FX.sound("system"); FX.sound("hole")
        FX.ring(x, y, z, 0.3, r, 1.0, CY, 2, 0.9); FX.circle(x, y, z, min(9, r * 0.6), 3.0, S.system, { spin = -0.4, a = 0.7 })
        for i, o in ipairs(l) do Z.hold(o.z, 3.4, 0); o.sp, o.top, o.ph = rnd(-140, 140), rnd(0.45, 0.93), rnd(0, 6) end
        -- \230\177\189\232\187\138\227\128\129\229\174\182\229\133\183\227\128\129\229\156\176\228\184\138\231\154\132\230\157\177\232\165\191\228\184\128\232\181\183\230\181\174\232\181\183\228\190\134
        if ES.phys then
            ES.phys.cars(x, y, z, r * 0.8, 1.1, 3.2)
            ES.phys.float(x, y, z, r, 2.4, 150)
            ES.phys.loosen(x, y, z, min(9, r * 0.7), 9, 22, 120)
            ES.after(2.42, function() ES.phys.slam(x, y, z, r, 0.5, 14) end)
        end
        -- \229\156\176\228\184\138\231\154\132\229\161\181\229\156\159\227\128\129\231\162\142\231\159\179\228\185\159\230\181\174\232\181\183\228\190\134
        local dust = {}
        for i = 1, 40 do dust[i] = { x = x + rnd(-r, r) * 0.7, y = y + rnd(-r, r) * 0.7, v = rnd(30, 95), s = rnd(4, 13), f = rint(4) - 1 } end
        FX.add({ life = 2.45, w0 = function(o, k, t) for i = 1, #dust do local d = dust[i]; local sx, sy = at(d.x, d.y, z, d.v * t); spr(T.boulder, sx, sy, d.s, d.s, t * 2 + i, 0.5, 0.46, 0.40, min(1, t * 3), d.f) end end })
        ES.during(2.2, function(dt, t)
            local q = min(1, t / 1.5)
            q = q * q * (3 - 2 * q)
            for i, o in ipairs(l) do if not o.z:isDead() then
                Z.put(o.z, o.x + sin(t * 1.3 + o.ph) * 0.16, o.y + cos(t * 1.1 + o.ph) * 0.16, z + o.top * q)
                o.z:setDirectionAngle((o.ph * 57 + t * o.sp) % 360)
            end end
        end, function()
            FX.log(_L("> \228\184\150\231\149\140.\233\135\141\229\138\155 = 999", 3091), { 1, 0.5, 0.4 }); FX.sound("whistle")
            ES.during(0.16, function(dt, t, k) for _, o in ipairs(l) do if not o.z:isDead() then o.z:setZ(z + o.top * (1 - k * k)) end end end, function()
                FX.sound("slam"); FX.sound("bigboom"); FX.shake(20, 0.8); FX.wave(x, y, z, r * 1.2, 0.7, 1, true); FX.flash(WH, 0.35, 0.25)
                FX.decal("crack", x, y, z, min(9, r * 0.7), 14, { 0.05, 0.04, 0.03, 0.9 }, rint(4) - 1)
                for i, o in ipairs(l) do if not o.z:isDead() then
                    o.z:setZ(z); Z.free(o.z)
                    local zx, zy = o.z:getX(), o.z:getY()
                    if i <= 26 then FX.decal("crack", zx, zy, z, 1, 6, CY, rint(4) - 1, true); FX.mist(zx, zy, z, { 0.72, 0.66, 0.58 }, 150, 0.9, 0.5, 6); if i % 3 == 0 then FX.sparks(zx, zy, z, S.earth, 3, 1) end end
                    Z.hurt(o.z, s.dmg * c.w, { src = { x = zx + rnd(-1, 1), y = zy + rnd(-1, 1) }, down = true, push = 1.4, c = CY })
                    if i <= 20 and ES.phys then ES.phys.blood(zx, zy, z, 6) end
                end end
                ES.crash(c, x, y, r * 0.5, 4)
            end)
        end)
    end,
    txt = function(s, w) return _L("\230\138\138\228\184\150\231\149\140\231\154\132\233\135\141\229\138\155\230\148\185\230\136\144 0\239\188\140\229\145\168\229\156\141 ", 3092) .. N(s.r) .. _L(" \230\160\188\231\154\132\230\174\173\229\177\141\229\146\140\230\177\189\232\187\138\229\133\168\233\131\168\233\163\132\232\181\183\228\190\134\239\188\140\229\133\169\231\167\146\229\190\140\229\134\141\230\148\185\230\136\144 999\239\188\140\228\184\128\232\181\183\231\160\184\233\128\178\229\156\176\232\163\161\239\188\140\229\130\183\229\174\179 ", 3093) .. ES.txtD(s, w) end,
}

-- =====================================================================
-- 5 \231\169\191\230\168\161\239\188\154\230\142\137\229\136\176\229\156\176\229\156\150\229\164\150\233\157\162\229\142\187
-- =====================================================================
K.clip = {
    cast = function(c)
        local s = c.s
        local x, y, z, r = c.tx, c.ty, floor(c.z), s.r * c.rg
        local l = Z.near(x, y, z, r, 80)
        FX.log(_L("> \229\156\176\233\157\162.\231\162\176\230\146\158 = \233\151\156\233\150\137", 3094)); FX.sound("glitch"); BUG.glitch(0.4, 0.6)
        -- \232\133\179\228\184\139\231\154\132\229\156\176\232\174\138\230\136\144\230\178\146\232\178\188\229\156\150\231\154\132\231\170\159\231\170\191
        FX.add({ life = 1.7, g0 = function(o, k, t)
            local v = min(1, t / 0.15) * min(1, (o.life - t) / 0.3)
            for i, q in ipairs(l) do if i <= 40 then
                local rr = 0.62 * v
                flat(T.dark, q.x, q.y, z, rr * 1.5, 0, 0, 0, 0, 0.9 * v, 0)
                for ix = -1, 0 do for iy = -1, 0 do
                    if (ix + iy) % 2 == 0 then local ax, ay = at(q.x + ix * rr * 0.7, q.y + iy * rr * 0.7, z); local e = rr * 0.7; FX.rect(0, 0, 0, 0, MG, 0)
                        getRenderer():renderPoly(FX.tex(T.px), ax, ay, ax + e * 64, ay + e * 32, ax, ay + e * 64, ax - e * 64, ay + e * 32, 1, 0, 0.85, 0.55 * v, 0.25, 0.25, 0.75, 0.25, 0.75, 0.75, 0.25, 0.75) end
                end end
            end end
        end })
        for i, q in ipairs(l) do
            Z.hold(q.z, 2.5, 0)
            local d = i * 0.012
            ES.after(d, function() ES.during(1.1, function(dt, t, k)
                if q.z:isDead() then return true end
                -- \229\133\136\230\138\189\230\144\144\239\188\140\229\134\141\229\190\128\228\184\139\230\142\137
                local j = t < 0.45 and 0.09 or 0.02
                Z.put(q.z, q.x + rnd(-j, j), q.y + rnd(-j, j))
                q.z:setDirectionAngle(rnd(0, 360))
                if t > 0.45 then local e = (t - 0.45) / 0.65; q.z:setZ(z - 0.62 * e * e); q.z:setAlphaAndTarget(0, max(0, 1 - e * 1.25)) end
            end, function() if not q.z:isDead() then BUG.erase(q.z, i > 30) end end) end)
        end
        ES.after(1.4, function() FX.log(#l .. _L(" \233\154\187\230\174\173\229\177\141\230\142\137\229\135\186\228\186\134\229\156\176\229\156\150\227\128\130", 3095), WH); FX.sound("pop") end)
    end,
    txt = function(s) return _L("\233\151\156\230\142\137\229\156\176\233\157\162\231\154\132\231\162\176\230\146\158\239\188\140\233\188\160\230\168\153\232\153\149 ", 3096) .. N(s.r) .. _L(" \230\160\188\229\133\167\231\154\132\230\174\173\229\177\141\230\138\189\230\144\144\229\185\190\228\184\139\239\188\140\231\155\180\230\142\165\229\190\158\229\156\176\230\157\191\230\142\137\229\135\186\229\156\176\229\156\150\239\188\140\228\184\141\231\174\161\229\164\154\229\176\145\232\161\128", 3097) end,
}

-- =====================================================================
-- 6 \232\178\188\229\156\150\228\184\159\229\164\177\239\188\154\231\180\171\233\187\145\230\160\188\229\173\144
-- =====================================================================
K.missing = {
    cast = function(c)
        local s = c.s
        local x, y, z, r, sec = c.tx, c.ty, floor(c.z), s.r * c.rg, s.sec * c.tm
        FX.log(_L("> \233\140\175\232\170\164\239\188\154\230\137\190\228\184\141\229\136\176\232\178\188\229\156\150", 3098), { 1, 0.4, 0.9 }); FX.sound("glitch")
        local L = {}
        for ix = floor(x - r), floor(x + r) do for iy = floor(y - r), floor(y + r) do
            local dx, dy = ix + 0.5 - x, iy + 0.5 - y
            local d = sqrt(dx * dx + dy * dy)
            if d <= r then L[#L + 1] = { ix, iy, d / r * 0.35 + rnd(0, 0.12), (ix + iy) % 2 == 0 } end
        end end
        local BK, PK = { 0.02, 0, 0.02 }, { 1, 0, 0.88 }
        FX.add({ life = sec + 0.5, g0 = function(o, k, t)
            local out = o.life - t
            for i = 1, #L do
                local q = L[i]
                if t > q[3] and out > q[3] and (t > q[3] + 0.3 or floor(t * 30 + i) % 2 == 0) then FX.tile(q[1], q[2], z, q[4] and PK or BK, 0.93) end
            end
        end })
        FX.light(x, y, z, PK, r + 2, min(sec, 5))
        local nd = 0.35
        ES.during(sec, function(dt, t)
            if t < nd then return end
            nd = t + 0.22
            local l = Z.near(x, y, z, r)
            for i, q in ipairs(l) do
                Z.hold(q.z, 0.6, 0)
                if ZombRand(3) == 0 then
                    local lv = q.z:getZ()
                    -- \229\133\136\230\149\180\229\128\139\232\174\138\230\136\144\231\180\171\233\187\145\232\137\178\229\161\138\239\188\140\229\134\141\230\182\136\229\164\177
                    FX.add({ life = 0.16, w0 = function() local sx, sy = at(q.x, q.y, lv, 0); for a = 0, 1 do for b = 0, 3 do FX.rect(sx - 26 + a * 26, sy - 124 + b * 31, 26, 31, (a + b) % 2 == 0 and PK or BK, 1) end end end })
                    ES.after(0.15, function() BUG.erase(q.z, true) end)
                end
            end
            if ZombRand(4) == 0 then FX.sound("pop", x, y, z) end
        end, function() ES.crash(c, x, y, r * 0.9, 1.2); BUG.glitch(0.3, 0.5) end)
    end,
    txt = function(s) return _L("\233\188\160\230\168\153\232\153\149 ", 2910) .. N(s.r) .. _L(" \230\160\188\231\154\132\229\156\176\233\157\162\232\174\138\230\136\144\227\128\140\232\178\188\229\156\150\228\184\159\229\164\177\227\128\141\231\154\132\231\180\171\233\187\145\230\160\188\229\173\144 ", 3099) .. N(s.sec) .. _L(" \231\167\146\239\188\140\232\163\161\233\157\162\231\154\132\230\174\173\229\177\141\228\184\128\233\154\187\229\143\170\232\174\138\230\136\144\232\137\178\229\161\138\230\182\136\229\164\177\239\188\140\231\181\144\230\157\159\230\153\130\231\137\134\229\146\140\229\174\182\229\133\183\228\185\159\230\178\146\228\186\134", 3100) end,
}

-- =====================================================================
-- 7 \230\149\184\229\128\188\230\186\162\229\135\186
-- =====================================================================
local NUM = { "2147483647", "9999999999", "4294967295", "1.#INF", "NaN", "-2147483648", "0x7FFFFFFF", "65535", "99999%" }
K.overflow = {
    cast = function(c)
        local s = c.s
        local x, y, z, r = c.tx, c.ty, floor(c.z), s.r * c.rg
        FX.log(_L("> \229\130\183\229\174\179 = \229\130\183\229\174\179 + 2147483647", 3101)); FX.sound("system"); FX.sound("charge")
        FX.circle(x, y, z, r * 0.8, 1.2, S.system, { spin = 4 })
        ES.after(0.42, function()
            FX.log(_L("\232\173\166\229\145\138\239\188\154\230\149\184\229\128\188\230\186\162\228\189\141", 3102), { 1, 0.4, 0.35 })
            FX.sound("bigboom"); FX.sound("glitch"); FX.shake(18, 0.7); FX.flash(CY, 0.4, 0.3)
            FX.screen(0.55, function(P, k) local q = 1 - k; P.pix, P.glitch, P.split, P.inv = q * 0.5, q, q, 0; P.zoom = q * 0.6 end)
            FX.wave(x, y, z, r * 1.6, 0.6, 1, true); FX.wave(x, y, z, r, 0.4, 1, false, 60); FX.boom(x, y, z, r * 0.7, S.system, { sound = false })
            for i = 1, 26 do ES.after(rnd(0, 0.6), function()
                local a, d = rnd(0, TAU), r * rnd(0.1, 1.1)
                FX.text(x + cos(a) * d, y + sin(a) * d, z, NUM[rint(#NUM)], BITS[rint(#BITS)], true)
            end) end
            for i, q in ipairs(Z.near(x, y, z, r)) do ES.after(sqrt(q.d) / r * 0.35, function()
                if q.z:isDead() then return end
                FX.text(q.z:getX(), q.z:getY(), z, NUM[rint(#NUM)], CY, true)
                if i <= 40 then BUG.dissolve(q.z:getX(), q.z:getY(), z, 7) end
                Z.hurt(q.z, 99999, { raw = true, quiet = true, src = { x = x, y = y }, push = 7, down = true, up = i % 2 == 0 })
            end) end
            ES.crash(c, x, y, r * 0.8, 8)
        end)
    end,
    txt = function(s) return _L("\230\138\138\229\130\183\229\174\179\230\148\185\230\136\144 2147483647\239\188\140\230\149\184\229\173\151\229\164\167\229\136\176\230\186\162\229\135\186\239\188\140\233\188\160\230\168\153\232\153\149 ", 3103) .. N(s.r) .. _L(" \230\160\188\229\133\167\231\154\132\228\184\128\229\136\135\231\149\182\229\160\180\231\130\184\233\163\155", 3104) end,
}

-- =====================================================================
-- 8 \229\189\136\231\170\151\233\162\168\230\154\180
-- =====================================================================
K.popup = {
    cast = function(c)
        local s = c.s
        local x, y, z, r = c.tx, c.ty, floor(c.z), s.r * c.rg
        FX.log(_L("> \229\159\183\232\161\140 virus.exe", 3105), { 1, 0.45, 0.4 }); FX.sound("type")
        local used = {}
        ES.every(0.075, s.n, function(i)
            local l = Z.near(x, y, z, r)
            local px, py = x + rnd(-r, r) * 0.7, y + rnd(-r, r) * 0.7
            if #l > 0 then local q = l[rint(#l)]; for _ = 1, 4 do if not used[q.z] then break end; q = l[rint(#l)] end; used[q.z] = true; px, py = q.x, q.y end
            local hold = 0.42 + rnd(0, 0.25)
            for _, q in ipairs(Z.near(px, py, z, 1.3)) do Z.hold(q.z, hold + 0.1, 0) end
            BUG.window(px, py, z, rnd(60, 110), rint(8) - 1, rnd(0.46, 0.66), hold, i % 5 == 0 and 6 or 0)
            if i % 2 == 1 then FX.sound("ding", px, py, z) end
            ES.after(hold, function()
                FX.boom(px, py, z, 1.5, S.system, { decal = false, sound = i % 2 == 0 }); BUG.dissolve(px, py, z, 10)
                ES.area(c, px, py, 1.9, s.dmg, { push = 2.4, down = true })
                if i % 4 == 0 then ES.crash(c, px, py, 1.3, 3) end
            end)
        end)
        BUG.glitch(0.4, 0.5)
    end,
    txt = function(s, w) return _L("\233\188\160\230\168\153\232\153\149 ", 2910) .. N(s.r) .. _L(" \230\160\188\229\133\167\231\152\139\231\139\130\229\189\136\229\135\186 ", 3106) .. s.n .. _L(" \229\128\139\229\160\177\233\140\175\231\170\151\229\143\163\239\188\140\230\175\143\229\128\139\233\131\189\231\160\184\229\156\168\230\174\173\229\177\141\233\160\173\228\184\138\231\132\182\229\190\140\231\136\134\231\130\184\239\188\140\230\175\143\230\172\161\229\130\183\229\174\179 ", 3107) .. ES.txtD(s, w) end,
}

-- =====================================================================
-- 9 \232\135\170\229\139\149\231\158\132\230\186\150\239\188\154\229\164\150\230\142\155\230\161\134 + \233\154\148\231\137\134\231\136\134\233\160\173
-- =====================================================================
K.aimbot = {
    cast = function(c)
        local s, sec, r = c.s, c.s.sec * c.tm, c.s.r * c.rg
        FX.log(_L("> \232\135\170\231\158\132.dll \229\183\178\230\179\168\229\133\165", 3108), { 0.4, 1, 0.4 }); FX.sound("system")
        local GR, RD = { 0.25, 1, 0.35 }, { 1, 0.2, 0.2 }
        local tgt = nil
        FX.add({ life = sec, w1 = function(o, k, t)
            local W, H = FX.size()
            local v = fade(o, 0.2, 0.3)
            local x, y, z = c.p:getX(), c.p:getY(), c.p:getZ()
            local n = 0
            for _, q in ipairs(Z.all()) do
                local d = sqrt((q.x - x) ^ 2 + (q.y - y) ^ 2)
                if d < r and n < 60 and not q.pal then
                    n = n + 1
                    local sx, sy = at(q.x, q.y, q.lv, 0)
                    local cc = q.z == tgt and RD or GR
                    FX.frame(sx - 22, sy - 124, 44, 128, 2, cc, 0.85 * v)
                    band(T.glow, W * 0.5, H, sx, sy, 3, cc[1], cc[2], cc[3], 0.55 * v)
                    FX.rect(sx - 30, sy - 124 + 128 * (1 - min(1, q.z:getHealth() / 2)), 4, 128 * min(1, q.z:getHealth() / 2), GR, 0.9 * v)
                end
            end
        end })
        local nx = 0.35
        ES.during(sec, function(dt, t)
            if t < nx then return c.p:isDead() end
            nx = t + 0.13
            local x, y, z = c.p:getX(), c.p:getY(), c.p:getZ()
            local best = nil
            for _, q in ipairs(Z.near(x, y, z, r, 3, true)) do if not q.z:isDead() then best = q; break end end
            tgt = best and best.z
            if not best then return end
            c.p:faceLocationF(best.x, best.y)
            local sx, sy, hx, hy = x + cos(atan2(best.y - y, best.x - x)) * 0.5, y + sin(atan2(best.y - y, best.x - x)) * 0.5, best.x, best.y
            FX.add({ life = 0.12, w1 = function(o, k) local ax, ay = at(sx, sy, z, 78); local bx, by = at(hx, hy, z, 104); band(T.beamcore, ax, ay, bx, by, 22 * (1 - k), 1, 0.95, 0.7, 1 - k, 0); spr(T.flare, ax, ay, 110, 110, 0, 1, 0.8, 0.4, 1 - k); spr(T.burst, bx, by, 90, 90, 0, 1, 0.4, 0.3, 1 - k, 0) end })
            FX.sound("impact", x, y, z); FX.sound("arrow"); FX.shake(1.6, 0.08)
            FX.text(hx, hy, z, _L("\231\136\134\233\160\173", 3109), RD, true)
            if ES.phys then ES.phys.blood(hx, hy, z, 5) end
            FX.bits(hx, hy, z, S.blood, { n = 6, sp = 3, up = 104, vz = 80, size = 11, life = 0.5 })
            Z.hurt(best.z, 9999, { raw = true, quiet = true, src = { x = x, y = y }, push = 1.6, down = true })
        end)
    end,
    txt = function(s) return _L("\230\137\147\233\150\139\229\164\150\230\142\155\239\188\154", 3110) .. N(s.sec) .. _L(" \231\167\146\229\133\167\230\137\128\230\156\137\230\174\173\229\177\141\233\131\189\232\162\171\230\161\134\229\135\186\228\190\134\239\188\140\233\154\148\232\145\151\231\137\134\232\135\170\229\139\149\233\142\150\233\160\173\239\188\140\230\175\143\231\167\146\231\136\134\233\160\173 7 \229\143\170\239\188\140\231\175\132\229\156\141 ", 3111) .. N(s.r) .. _L(" \230\160\188", 612) end,
}

-- =====================================================================
-- 10 \232\184\162\229\135\186\230\156\141\229\139\153\229\153\168
-- =====================================================================
K.kick = {
    cast = function(c)
        local s = c.s
        local z = floor(c.z)
        local l = Z.near(c.tx, c.ty, z, s.r * c.rg, s.n)
        if #l == 0 then ES.say(c.p, _L("\233\128\153\232\163\161\230\178\146\230\156\137\229\143\175\228\187\165\232\184\162\231\154\132", 3112), false); return false end
        FX.sound("system")
        for i, q in ipairs(l) do
            Z.hold(q.z, 2, 0)
            ES.after(0.1 + i * 0.05, function()
                if q.z:isDead() then return end
                if i <= 7 then FX.log(_L("[\231\174\161\231\144\134\229\147\161] \230\174\173\229\177\141_", 3113) .. ZombRand(1000, 9999) .. _L(" \229\183\178\232\162\171\232\184\162\229\135\186\228\188\186\230\156\141\229\153\168\239\188\136\229\146\172\228\186\186\239\188\137", 3114), { 1, 0.85, 0.4 }) end
                FX.pillar(q.x, q.y, z, 46, 900, 0.55, S.system); if i % 2 == 1 then FX.sound("whoosh", q.x, q.y, z) end
                ES.during(0.38, function(dt, t, k)
                    if q.z:isDead() then return true end
                    q.z:setZ(z + 0.95 * k * k); q.z:setDirectionAngle((t * 1400) % 360); q.z:setAlphaAndTarget(0, 1 - k * k)
                end, function() if not q.z:isDead() then q.z:setZ(z); BUG.erase(q.z, i > 24) end end)
            end)
        end
    end,
    txt = function(s) return _L("\228\187\165\231\174\161\231\144\134\229\147\161\232\186\171\228\187\189\230\138\138\233\188\160\230\168\153\232\153\149 ", 3115) .. N(s.r) .. _L(" \230\160\188\229\133\167\230\156\128\229\164\154 ", 2960) .. s.n .. _L(" \233\154\187\230\174\173\229\177\141\232\184\162\229\135\186\230\156\141\229\139\153\229\153\168\239\188\140\231\144\134\231\148\177\239\188\154\229\146\172\228\186\186", 3116) end,
}

-- =====================================================================
-- 11 \230\160\188\229\188\143\229\140\150\239\188\154\228\184\128\233\129\147\228\187\163\231\162\188\231\137\134\230\142\131\233\129\142\229\142\187\239\188\140\230\174\173\229\177\141\227\128\129\229\177\141\233\171\148\227\128\129\232\161\128\232\183\161\229\133\168\233\131\168\230\184\133\231\169\186
-- =====================================================================
K.format = {
    cast = function(c)
        local s = c.s
        local z, r = floor(c.z), s.r * c.rg
        local x0, y0 = c.x, c.y
        local dx, dy = cos(c.dir), sin(c.dir)
        local nx, ny = -dy, dx
        local sec = 2.0
        FX.log(_L("> \230\160\188\229\188\143\229\140\150 \228\184\150\231\149\140: /\229\191\171\233\128\159", 3117)); FX.sound("machine")
        local cols = {}
        for i = -9, 9 do cols[#cols + 1] = { o = i / 9 * r, f = rint(8) - 1, h = rnd(0.8, 1.25), v = rnd(0, 1) } end
        local pos = -r
        local done, n = {}, 0
        FX.add({ life = sec, w1 = function(o, k, t)
            local v = fade(o, 0.12, 0.2)
            for _, q in ipairs(cols) do
                local w = sqrt(max(0, 1 - (q.o / r) ^ 2)) * r                   -- \229\156\147\229\189\162\231\175\132\229\156\141
                if abs(pos) < w then
                    local sx, sy = at(x0 + dx * pos + nx * q.o, y0 + dy * pos + ny * q.o, z, -6)
                    local f = (q.f + floor(t * 18)) % 8
                    spr(T.code, sx, sy, 34, 330 * q.h, 0, 0.15, 1, 0.75, v, f, 1); spr(T.code, sx + 26, sy - 8, 26, 250 * q.h, 0, 0.1, 0.9, 1, v * 0.7, (f + 3) % 8, 1)
                    spr(T.glow, sx, sy - 20, 150, 190, 0, 0.1, 0.9, 0.8, v * 0.32)
                end
            end
        end })
        FX.over(sec + 0.4, function(k, t, tm, W, H)
            local q = min(1, t / sec)
            local w, x, y = 420, W / 2 - 210, H * 0.80
            tm:DrawStringCentre(UIFont.Medium, W / 2, y - 30, _L("\230\173\163\229\156\168\230\160\188\229\188\143\229\140\150\228\184\150\231\149\140\231\163\129\231\162\159...... ", 3118) .. floor(q * 100) .. "%", 0.6, 1, 0.95, 1)
            local px, R = FX.tex(T.px), getRenderer()
            if not px then return end
            local function bar(ax, bw, r2, g, b, a) R:renderPoly(px, ax, y, ax + bw, y, ax + bw, y + 16, ax, y + 16, r2, g, b, a, 0.25, 0.25, 0.75, 0.25, 0.75, 0.75, 0.25, 0.75) end
            bar(x, w, 0, 0.08, 0.10, 0.85)
            for i = 0, floor(q * 27) - 1 do bar(x + 3 + i * 15.4, 12, 0.15, 0.95, 0.85, 1) end
        end)
        local snd = 0
        ES.during(sec, function(dt, t, k)
            local p0 = pos
            pos = -r + 2 * r * k
            if t >= snd then snd = t + 0.3; FX.sound("type") end
            for _, q in ipairs(Z.all()) do
                if abs(q.lv - z) < 1 and not done[q.z] then
                    local ax, ay = q.x - x0, q.y - y0
                    local a, b = ax * dx + ay * dy, ax * nx + ay * ny
                    if a <= pos and a >= p0 - 0.8 and a * a + b * b <= r * r then done[q.z] = true; n = n + 1; BUG.erase(q.z, n > 60) end
                end
            end
            -- \230\142\131\233\129\142\231\154\132\230\160\188\229\173\144\239\188\154\229\177\141\233\171\148\229\146\140\232\161\128\232\183\161\228\184\128\232\181\183\230\184\133\230\142\137
            for b = floor(-r), floor(r) do
                local sq = getCell():getGridSquare(floor(x0 + dx * pos + nx * b), floor(y0 + dy * pos + ny * b), z)
                if sq and pos * pos + b * b <= r * r then
                    local l = sq:getDeadBodys()
                    for i = l:size() - 1, 0, -1 do local d = l:get(i); if not d:isAnimal() then BUG.dissolve(d:getX(), d:getY(), z, 6, 30); sq:removeCorpse(d, false) end end
                    if sq:haveBlood() then sq:removeBlood(false, false) end
                end
            end
        end, function() FX.log(_L("\230\160\188\229\188\143\229\140\150\229\174\140\230\136\144\239\188\154\230\184\133\233\153\164 ", 3119) .. n .. _L(" \233\154\187\230\174\173\229\177\141\239\188\140\229\143\175\231\148\168\231\169\186\233\150\147 100%", 3120), WH); FX.sound("ding"); BUG.glitch(0.3, 0.4) end)
    end,
    txt = function(s) return _L("\228\184\128\233\129\147\228\187\163\231\162\188\231\137\134\229\190\158\232\186\171\229\190\140\230\142\131\229\136\176\232\186\171\229\137\141\239\188\140\230\138\138 ", 3121) .. N(s.r) .. _L(" \230\160\188\229\133\167\231\154\132\230\174\173\229\177\141\227\128\129\229\177\141\233\171\148\229\146\140\232\161\128\232\183\161\229\133\168\233\131\168\230\160\188\229\188\143\229\140\150\239\188\140\229\185\178\228\185\190\230\183\168\230\183\168", 3122) end,
}

-- =====================================================================
-- 12 \229\173\152\230\170\148 / \232\174\128\230\170\148
-- =====================================================================
local KEEP = { "HUNGER", "THIRST", "FATIGUE", "ENDURANCE", "STRESS", "PANIC", "BOREDOM", "UNHAPPINESS", "PAIN" }
K.saveload = {
    cast = function(c)
        local p, d = c.p, ES.data(c.p)
        if p:getVehicle() then ES.say(p, _L("\229\133\136\228\184\139\232\187\138", 3123), false); return false end
        local x, y, z = p:getX(), p:getY(), p:getZ()
        if not d.save then
            local q = { x = x, y = y, z = z, st = {} }
            for _, k in ipairs(KEEP) do q.st[k] = p:getStats():get(CharacterStat[k]) end
            d.save = q
            FX.sound("type"); FX.log(_L("> \229\191\171\233\128\159\229\173\152\230\170\148", 3124)); FX.log(_L("\229\183\178\229\132\178\229\173\152\228\189\141\231\189\174\232\136\135\231\139\128\230\133\139\227\128\130\229\134\141\230\140\137\228\184\128\230\172\161\232\174\128\230\170\148\227\128\130", 3125), WH)
            FX.circle(x, y, z, 1.6, 1.4, S.system, { spin = 2 })
            for i = 0, 10 do ES.after(i * 0.03, function() codeRain(x + rnd(-1, 1), y + rnd(-1, 1), z, CY, 0.8, rnd(150, 260)) end) end
            return
        end
        local q = d.save
        d.save = nil
        FX.sound("undo"); FX.log(_L("> \232\174\128\229\143\150\229\173\152\230\170\148", 3126)); BUG.glitch(0.5, 1); BUG.dissolve(x, y, z, 30)
        ES.safeFor(2)
        FX.screen(0.5, function(P, k) P.pix = sin(k * pi) * 0.9 end)
        ES.after(0.24, function()
            if abs(q.x - x) < 40 and abs(q.y - y) < 40 and floor(q.z) == floor(z) then ES.movePlayer(p, q.x, q.y) else p:teleportTo(floor(q.x), floor(q.y), floor(q.z)) end
            p:getBodyDamage():RestoreToFullHealth(); p:setHealth(1); ES.cureVirus(p)
            for k, v in pairs(q.st) do p:getStats():set(CharacterStat[k], v) end
            FX.circle(q.x, q.y, q.z, 2, 1.2, S.system, { spin = -4 }); BUG.dissolve(q.x, q.y, q.z, 30); FX.sound("system"); FX.log(_L("\232\174\128\229\143\150\229\174\140\230\136\144\227\128\130\229\137\155\230\137\141\231\154\132\228\186\139\233\131\189\230\178\146\230\156\137\231\153\188\231\148\159\227\128\130", 3127), WH)
        end)
    end,
    txt = function() return _L("\231\172\172\228\184\128\230\172\161\230\140\137\239\188\154\229\173\152\230\170\148\239\188\140\232\168\152\228\189\143\228\189\160\231\143\190\229\156\168\231\154\132\228\189\141\231\189\174\227\128\129\232\186\171\233\171\148\229\146\140\233\163\162\230\184\180\231\150\178\229\139\158\227\128\130\231\172\172\228\186\140\230\172\161\230\140\137\239\188\154\232\174\128\230\170\148\239\188\140\228\184\141\231\174\161\228\189\160\229\156\168\229\164\154\233\129\160\239\188\140\231\171\139\229\136\187\229\155\158\229\136\176\233\130\163\228\184\128\229\136\187", 3128) end,
}

-- =====================================================================
-- 13 \232\164\135\232\163\189\227\128\129\231\178\152\232\178\188
-- =====================================================================
local function copyItem(it)
    local n = instanceItem(it:getFullType())
    if not n then return nil end
    if it:getConditionMax() > 0 then n:setCondition(it:getCondition()) end
    if instanceof(it, "HandWeapon") and it:isRanged() then
        n:setCurrentAmmoCount(it:getCurrentAmmoCount())
        if it:haveChamber() then n:setRoundChambered(it:isRoundChambered()) end
        if it:isContainsClip() then n:setContainsClip(true) end
    end
    local a, b = it:getModData(), n:getModData()
    for k, v in pairs(a) do
        if type(v) == "table" then local t = {}; for i, w in pairs(v) do t[i] = w end; b[k] = t else b[k] = v end
    end
    n:setName(it:getName())
    return n
end
K.dupe = {
    cast = function(c)
        local p = c.p
        local z = floor(c.z)
        -- \229\133\136\231\156\139\233\188\160\230\168\153\230\140\135\232\145\151\231\154\132\229\156\176\228\184\138\230\156\137\230\178\146\230\156\137\230\157\177\232\165\191
        local list = {}
        for ix = floor(c.tx - 1), floor(c.tx + 1) do for iy = floor(c.ty - 1), floor(c.ty + 1) do
            local sq = getCell():getGridSquare(ix, iy, z)
            if sq and (ix + 0.5 - c.tx) ^ 2 + (iy + 0.5 - c.ty) ^ 2 < 1.5 then
                local l = sq:getWorldObjects()
                for i = 0, l:size() - 1 do local o = l:get(i); if #list < 30 and o:getItem() then list[#list + 1] = { it = o:getItem(), sq = sq } end end
            end
        end end
        if #list > 0 then
            FX.log("> Ctrl+C   Ctrl+V"); FX.sound("type")
            local n = 0
            for i, q in ipairs(list) do
                local e = not instanceof(q.it, "InventoryContainer") and copyItem(q.it)
                if e then n = n + 1; ES.after(i * 0.03, function() q.sq:AddWorldInventoryItem(e, rnd(0.2, 0.8), rnd(0.2, 0.8), 0); BUG.dissolve(q.sq:getX() + 0.5, q.sq:getY() + 0.5, z, 6, 30) end) end
            end
            FX.log(_L("\229\183\178\232\164\135\232\163\189 ", 3129) .. n .. _L(" \228\187\182\231\137\169\229\147\129\227\128\130", 3130), WH)
            return
        end
        local it = p:getPrimaryHandItem() or p:getSecondaryHandItem()
        if not it then ES.say(p, _L("\230\137\139\228\184\138\230\178\146\230\156\137\230\157\177\232\165\191\239\188\140\233\188\160\230\168\153\228\185\159\230\178\146\230\156\137\230\140\135\232\145\151\229\156\176\228\184\138\231\154\132\231\137\169\229\147\129", 3131), false); return false end
        if instanceof(it, "InventoryContainer") then ES.say(p, _L("\229\140\133\228\184\141\232\131\189\232\164\135\232\163\189\239\188\140\232\163\161\233\157\162\231\154\132\230\157\177\232\165\191\229\143\175\228\187\165\230\139\191\229\156\168\230\137\139\228\184\138\232\164\135\232\163\189", 3132), false); return false end
        local e = copyItem(it)
        if not e then return false end
        p:getInventory():AddItem(e)
        FX.log("> Ctrl+C   Ctrl+V"); FX.sound("type"); FX.log(_L("\229\183\178\232\164\135\232\163\189\227\128\140", 3133) .. it:getName() .. _L("\227\128\141\239\188\140\230\148\190\233\128\178\232\131\140\229\140\133\227\128\130", 3134), WH)
        BUG.dissolve(c.x + 0.3, c.y + 0.3, z, 14, 90)
        if ISInventoryPage then ISInventoryPage.renderDirty = true end
    end,
    txt = function() return _L("\232\164\135\232\163\189\231\178\152\232\178\188\239\188\154\233\188\160\230\168\153\230\140\135\232\145\151\229\156\176\228\184\138\231\154\132\230\157\177\232\165\191\229\176\177\229\133\168\233\131\168\229\164\154\229\135\186\228\184\128\228\187\189\239\188\155\230\178\146\230\156\137\231\154\132\232\169\177\239\188\140\232\164\135\232\163\189\230\137\139\228\184\138\230\139\191\231\154\132\233\130\163\228\187\182\239\188\140\233\128\163\230\173\166\229\153\168\232\169\158\230\162\157\228\184\128\232\181\183\232\164\135\232\163\189", 3135) end,
}

-- =====================================================================
-- 14 \230\178\146\230\156\137\233\159\191\230\135\137\239\188\154\230\137\128\230\156\137\230\174\173\229\177\141\231\154\132\232\133\166\229\173\144\229\141\161\230\173\187
-- =====================================================================
K.halt = {
    cast = function(c)
        local s, sec = c.s, c.s.sec * c.tm
        FX.log(_L("> \230\174\173\229\177\141.AI = null", 3136)); FX.sound("ding")
        local l = everyone(s.r * c.rg)
        for i, q in ipairs(l) do ES.after(min(0.5, i * 0.01), function() Z.hold(q.z, sec, 0); Z.give(q.z, "mark", sec, 1); q.z:setTarget(nil) end) end
        FX.add({ life = sec, w0 = function(o, k, t)
            local v = fade(o, 0.3, 0.3)
            local n = 0
            for _, q in ipairs(l) do
                if n < 45 and not q.z:isDead() and Z.isHeld(q.z) then
                    n = n + 1
                    local sx, sy = at(q.z:getX(), q.z:getY(), q.z:getZ(), 0)
                    spr(T.human, sx, sy + 6, 70, 138, 0, 1, 1, 1, 0.34 * v, 0, 1)                -- \229\131\143\230\178\146\233\159\191\230\135\137\231\154\132\231\170\151\229\143\163\228\184\128\230\168\163\231\153\188\231\153\189
                    spr(T.glyph32, sx, sy - 158, 32, 32, floor((t * 0.5 + n * 0.13) % 1 * 4) * pi * 0.5, 1, 1, 1, v, FX.Glyph.hourglass)
                end
            end
        end })
        ES.after(0.6, function() FX.log(_L("\227\128\140\230\174\173\229\177\141\227\128\141\230\178\146\230\156\137\229\155\158\230\135\137\239\188\136", 3137) .. #l .. _L("\239\188\137", 476), WH) end)
    end,
    txt = function(s) return _L("\229\145\168\229\156\141 ", 2966) .. N(s.r) .. _L(" \230\160\188\231\154\132\230\174\173\229\177\141\229\133\168\233\131\168\227\128\140\230\178\146\230\156\137\233\159\191\230\135\137\227\128\141\239\188\140\233\160\173\233\160\130\232\189\137\230\178\153\230\188\143\239\188\140\229\145\134\231\171\153 ", 3138) .. N(s.sec) .. _L(" \231\167\146\239\188\140\229\143\151\229\136\176\231\154\132\229\130\183\229\174\179\229\138\160\228\186\148\230\136\144", 3139) end,
}

-- =====================================================================
-- 15 \230\153\157\229\164\156\233\150\139\233\151\156
-- =====================================================================
K.daynight = {
    cast = function(c)
        local gt = getGameTime()
        local h = gt:getTimeOfDay()
        local day = h > 6.5 and h < 20
        FX.log(day and _L("> \230\153\130\233\150\147 = 00:00", 3140) or _L("> \230\153\130\233\150\147 = 12:00", 3141)); FX.sound(day and "dark" or "holy")
        if ES.paused then ES.paused.tod = day and 0.02 or 12 end
        FX.screen(1.4, function(P, k)
            local q = sin(k * pi)
            if day then P.ts, P.tr, P.tg, P.tb, P.vig = q * 0.7, 0.15, 0.2, 0.55, q else P.ts, P.tr, P.tg, P.tb, P.bloom = q * 0.6, 1, 0.9, 0.6, q * 0.6 end
            if k >= 0.45 and not c.did then c.did = true; gt:setTimeOfDay(day and 0.02 or 12) end
        end)
        if not day then
            local m = getClimateManager()
            if m:getRainIntensity() > 0 or m:getSnowIntensity() > 0 then m:stopWeatherAndThunder(); FX.log(_L("\229\164\169\230\176\163 = \230\153\180", 3142), WH) end
        end
        -- \229\164\169\228\184\138\229\138\131\233\129\142\229\142\187\231\154\132\229\164\170\233\153\189 / \230\156\136\228\186\174
        FX.add({ life = 1.5, w1 = function(o, k)
            local W, H = FX.size()
            local x, y = W * (0.12 + 0.76 * k), H * (0.42 - 0.30 * sin(k * pi))
            local v = sin(k * pi)
            if day then spr(T.moon, x, y, 210, 210, 0, 0.85, 0.92, 1, v); spr(T.glow, x, y, 560, 560, 0, 0.4, 0.5, 1, v * 0.7)
            else spr(T.glow, x, y, 420, 420, 0, 1, 0.85, 0.45, v); spr(T.glow, x, y, 180, 180, 0, 1, 1, 0.9, v); spr(T.rays, x, y, 760, 760, k * 0.6, 1, 0.8, 0.4, v * 0.6, 1) end
        end })
    end,
    txt = function() return _L("\228\184\128\233\141\181\229\136\135\230\143\155\231\153\189\229\164\169\229\146\140\233\187\145\229\164\156\239\188\154\230\153\154\228\184\138\230\140\137\232\174\138\230\136\144\230\173\163\229\141\136\239\188\140\233\130\132\230\156\131\232\174\147\233\155\168\233\155\170\229\129\156\228\184\139\239\188\155\231\153\189\229\164\169\230\140\137\232\174\138\230\136\144\229\141\138\229\164\156", 3143) end,
}
