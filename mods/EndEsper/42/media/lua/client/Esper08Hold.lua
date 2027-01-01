-- =====================================================================
--  \232\182\133\232\131\189\229\138\155 \194\183 \230\138\128\232\131\189\233\141\181\239\188\154\231\159\173\230\140\137 = \233\128\153\229\128\139\233\141\181\229\156\168\229\142\159\231\137\136\232\163\161\231\154\132\229\138\159\232\131\189\239\188\140\233\149\183\230\140\137 = \232\147\132\229\138\155\230\148\190\230\138\128\232\131\189\239\188\136\233\172\134\230\137\139\230\148\190\229\135\186\239\188\140\232\147\132\229\190\151\232\182\138\228\185\133\232\182\138\229\188\183\239\188\137
--  \229\129\154\230\179\149\239\188\154\230\140\137\233\141\181\229\133\136\228\186\164\231\181\166\231\149\140\233\157\162\239\188\140\229\134\141\228\186\164\231\181\166\232\133\179\230\156\172\227\128\130\233\128\153\232\163\161\230\148\190\228\184\128\229\128\139\231\156\139\228\184\141\232\166\139\231\154\132\231\149\140\233\157\162\239\188\140\229\133\136\230\138\138\230\138\128\232\131\189\233\141\181\230\142\165\228\189\143\239\188\154
--        \229\190\136\229\191\171\229\176\177\233\172\134\233\150\139\231\154\132\239\188\140\229\142\159\230\168\163\232\163\156\231\181\166\233\129\138\230\136\178\239\188\155\230\140\137\228\189\143\228\184\141\230\148\190\231\154\132\239\188\140\230\139\191\228\190\134\232\147\132\229\138\155
--  Project Zomboid B42 -- \229\150\174\230\169\159\227\128\129\232\129\175\230\169\159\233\131\189\232\131\189\231\148\168
-- =====================================================================
local ES = Esper
if not ES or not ES.castSlot or not ISUIElement then return end
local FX, S, SK = ES.fx, ES.fx.S, ES.skills
local T = FX.T
local floor, max, min, sin, cos, abs, pi = math.floor, math.max, math.min, math.sin, math.cos, math.abs, math.pi
local TAU = pi * 2
local at, spr, flat, band, col, fade, rnd = FX.at, FX.spr, FX.flat, FX.band, FX.col, FX.fade, FX.rnd
local function sm(k) k = max(0, min(1, k)); return k * k * (3 - 2 * k) end

-- =====================================================================
-- \230\153\130\233\150\147\239\188\136\231\156\159\229\175\166\231\167\146\230\149\184\239\188\140\230\133\162\229\139\149\228\189\156\232\163\161\228\185\159\228\184\128\230\168\163\239\188\137
-- =====================================================================
local FULL = 1.0                                       -- \231\174\151\228\189\156\233\149\183\230\140\137\228\187\165\229\190\140\239\188\140\229\134\141\233\129\142\229\185\190\231\167\146\232\147\132\230\187\191
local OVER = 1.8                                       -- \232\147\132\230\187\191\228\186\134\233\130\132\228\184\128\231\155\180\230\140\137\232\145\151\239\188\140\229\134\141\233\129\142\229\185\190\231\167\146\232\135\170\229\183\177\230\148\190\229\135\186\229\142\187
local function need() return ES.conf().holdSec or 0.25 end        -- \230\140\137\228\189\143\229\164\154\228\185\133\231\174\151\233\149\183\230\140\137
ES.HoldFull = FULL

local h = nil                                          -- \230\173\163\229\156\168\230\140\137\232\145\151\231\154\132\230\138\128\232\131\189\233\141\181 { key, n \231\172\172\229\185\190\230\160\188, ms \228\187\128\233\186\188\230\153\130\229\128\153\230\140\137\228\184\139\231\154\132, s \230\138\128\232\131\189, pose \232\181\183\230\137\139\228\186\134, on \231\174\151\233\149\183\230\140\137\228\186\134, ch \232\147\132\228\186\134\229\164\154\229\176\145, dead \229\143\170\231\173\137\233\172\134\230\137\139 }
local tap = nil                                        -- \232\163\156\231\181\166\233\129\138\230\136\178\231\154\132\227\128\140\233\172\134\233\150\139\227\128\141\239\188\154{ key, ms }

-- \230\173\163\229\156\168\232\147\132\229\138\155\231\154\132\232\169\177\232\191\148\229\155\158\239\188\154\231\172\172\229\185\190\230\160\188\227\128\129\232\147\132\228\186\134\229\164\154\229\176\145\227\128\129\230\187\191\228\186\134\230\178\146\230\156\137
function ES.holding() if h and h.on and not h.dead then return h.n, h.ch, h.ch >= 1 end end

-- =====================================================================
-- \232\147\132\229\138\155\231\154\132\230\168\163\229\173\144
-- =====================================================================
-- \229\190\128\228\184\128\229\128\139\230\150\185\229\144\145\230\137\147\229\135\186\229\142\187\231\154\132\239\188\140\229\146\140\232\144\189\229\156\168\233\188\160\230\168\153\233\130\163\232\163\161\231\154\132\239\188\140\231\158\132\230\186\150\231\183\154\228\184\141\228\184\128\230\168\163
local LINE = { proj = true, beam = true, cone = true, chain = true, wave = true, dash = true, kick = true, iaido = true, flurry = true, railgun = true, boomerang = true, sweep = true, spikes = true, wall = true, staff = true, rising = true, crackfist = true, blackflash = true }
local function startFx()
    local p, s, sty, lv = ES.me(), h.s, h.sty, h.lv
    local me = h
    if ES.casting() then ES.handGlow() end
    if lv >= 3 then h.skin = FX.skin(p, sty, 99, 0.12, { inn = 0.25, out = 0.35 }) end
    h.snd = p:playSound("Esper_hold")
    FX.chargeShot(p, sty, lv, function() if h == me and not me.dead then return me.ch end end)
    local c, k = sty.c, sty.k
    local pale = min(1, 1.75 / (c[1] + c[2] + c[3]))
    local R = 1.25 + min(lv, 8) * 0.13 + max(0, lv - 8) * 0.12
    if ES.Martial[s.kind] then R = R * 0.7 end
    local aimed = not s.self and s.kind ~= "buff" and s.kind ~= "heal" and s.kind ~= "shield"
    local reach = (s.aim or max(s.range or 0, 14)) * ES.conf().range
    local spin, off, nx, ns = 0, nil, 0, 0
    -- \233\172\134\230\137\139\228\187\165\229\190\140\233\128\153\228\184\128\229\156\136\228\184\141\230\152\175\231\170\129\231\132\182\230\178\146\228\186\134\239\188\140\232\128\140\230\152\175\232\162\171\229\144\184\233\128\178\232\186\171\233\171\148\232\163\161
    h.fx = FX.add({ life = 99, g0 = function(o, _, t)
        local e = sm(me.ch)
        if h ~= me or me.dead then off = off or t; if t - off > 0.22 then o.dead = true; return end end
        o.v = (off and 1 - (t - off) / 0.22 or 1) * min(1, t / 0.12)
        o.e, o.x, o.y, o.z = e, p:getX(), p:getY(), p:getZ()
        o.r = R * (0.50 + 0.50 * e) * (off and 1 + 0.5 * (t - off) / 0.22 or 1)
        flat(T.dark, o.x, o.y, o.z, o.r * 1.12, 0, 0, 0, 0, 0.42 * o.v, 1)
        flat(T.circles, o.x, o.y, o.z, o.r, spin, c[1], c[2], c[3], (0.35 + 0.45 * e) * o.v, sty.circle)
    end, g1 = function(o, _, t)
        if not o.v or o.v <= 0 then return end
        local dt = min(0.05, t - (o.lt or t)); o.lt = t
        local e = o.e
        spin = spin + dt * (0.8 + 5.5 * e * e)
        flat(T.circles, o.x, o.y, o.z, o.r, spin, c[1], c[2], c[3], (0.10 + 0.40 * e) * pale * o.v, sty.circle)
        flat(T.glow, o.x, o.y, o.z, o.r * 1.2, 0, c[1], c[2], c[3], (0.06 + 0.14 * e) * pale * o.v)
        -- \229\164\150\229\156\136\229\176\177\230\152\175\233\128\178\229\186\166\239\188\154\232\189\137\230\187\191\228\184\128\229\156\136\229\176\177\230\152\175\232\147\132\230\187\191
        local n = floor(e * 40 + 0.5)
        for i = 0, n - 1 do
            local a = i / 40 * TAU - pi / 2
            local x1, y1 = at(o.x + cos(a) * o.r * 1.16, o.y + sin(a) * o.r * 1.16, o.z, 0)
            local x2, y2 = at(o.x + cos(a + TAU / 44) * o.r * 1.16, o.y + sin(a + TAU / 44) * o.r * 1.16, o.z, 0)
            band(T.beamcore, x1, y1, x2, y2, 7, k[1], k[2], k[3], 0.9 * o.v, 0)
        end
        if me.ch >= 1 and not off then
            local q = (t * 1.6) % 1
            flat(T.rings, o.x, o.y, o.z, o.r * (1.75 - 0.7 * q), 0, k[1], k[2], k[3], 0.75 * q, 0)
        end
        -- \231\158\132\230\186\150\239\188\154\230\156\157\233\188\160\230\168\153\231\154\132\228\184\128\228\184\178\231\174\173\233\160\173\239\188\140\230\136\150\232\128\133\233\188\160\230\168\153\229\186\149\228\184\139\231\154\132\232\144\189\233\187\158\229\156\136
        if aimed and not off then
            local tx, ty, dir, dist = ES.aimAt(p, reach * (1 + 0.15 * e))
            if dist > 0.6 then
                local z = o.z
                if not LINE[s.kind] and (s.r or 0) > 0 then
                    local r = s.r * ES.conf().range * (1 + 0.15 * e)
                    flat(T.rings, tx, ty, z, r, 0, c[1], c[2], c[3], (0.25 + 0.35 * e) * pale, 0); flat(T.circles, tx, ty, z, r * 0.42, -spin * 0.6, c[1], c[2], c[3], (0.20 + 0.30 * e) * pale, 15)
                end
                local far = min(dist, 7)
                for i = 0, 5 do
                    local d = o.r * 1.25 + ((i + (t * 2.2) % 1) / 6) * max(0, far - o.r * 1.25)
                    if d < far then
                        local ax, ay = o.x + cos(dir) * d, o.y + sin(dir) * d
                        local w, l = 0.16 + 0.10 * e, 0.26
                        local a = (0.30 + 0.45 * e) * sin(pi * min(1, d / far)) * pale
                        local hx, hy = at(ax + cos(dir) * l, ay + sin(dir) * l, z, 1)
                        for q = -1, 1, 2 do local bx, by = at(ax - sin(dir) * w * q, ay + cos(dir) * w * q, z, 1); band(T.beamcore, bx, by, hx, hy, 6, k[1], k[2], k[3], a, 0) end
                    end
                end
            end
        end
    end, w1 = function(o, _, t)
        if off or not o.v then return end
        local e = o.e
        local x, y, z = o.x, o.y, o.z
        -- \229\155\155\229\145\168\231\154\132\229\133\137\232\162\171\228\184\128\233\187\158\233\187\158\229\144\184\233\129\142\228\190\134\239\188\140\231\185\158\232\145\151\232\186\171\233\171\148\229\190\128\228\184\138\232\181\176
        while nx <= t do
            nx = nx + 0.075 - 0.050 * e
            local a, d = rnd(0, TAU), rnd(0.8, 1.6 + e * 1.2)
            FX.p(col({ tex = T.bits, f = ZombRand(4) == 0 and 57 or 56, x = x + cos(a) * d, y = y + sin(a) * d, z = z, up = rnd(0, 60), x0 = x + cos(a) * d, y0 = y + sin(a) * d, home = p, vz = rnd(40, 110), life = rnd(0.35, 0.6), s0 = rnd(9, 20), s1 = 5, a = 0.9 }, ZombRand(3) == 0 and k or c))
        end
        -- \233\171\152\231\180\154\231\154\132\239\188\154\232\133\179\233\130\138\231\154\132\231\162\142\231\159\179\230\181\174\232\181\183\228\190\134
        if lv >= 5 and e > 0.25 and ns <= t then
            ns = t + 0.16 - 0.09 * e
            local a, d = rnd(0, TAU), rnd(0.6, o.r * 1.3)
            FX.p({ add = false, tex = T.rock, f = ZombRand(8), x = x + cos(a) * d, y = y + sin(a) * d, z = z, up = 0, vz = rnd(25, 60) * (0.6 + e), vr = rnd(-3, 3), life = rnd(0.6, 1.1), s0 = rnd(7, 14), s1 = 5, a = 1, r = 0.62, gg = 0.58, b = 0.54, fin = 0.15 })
        end
        if sty.elec and rnd(0, 1) < 0.10 + 0.25 * e then local a = rnd(0, TAU); FX.arc({ x = x, y = y, z = z }, { x = x + cos(a) * o.r, y = y + sin(a) * o.r, z = z }, sty, 14 + 14 * e, 0.13, rnd(10, 110), 3) end
    end })
end
local function stopFx(quick)
    if not h then return end
    if h.skin then FX.unskin(h.skin, quick and 0.15 or 0.35); h.skin = nil end
    local p = ES.me()
    if p then for _, k in ipairs({ "snd", "snd2" }) do if h[k] then p:getEmitter():stopSound(h[k]); h[k] = nil end end end
end
-- \232\147\132\230\187\191\231\154\132\233\130\163\228\184\128\228\184\139
local function onFull()
    local p, sty, lv = ES.me(), h.sty, h.lv
    local x, y, z = p:getX(), p:getY(), p:getZ()
    h.fullAt = getTimestampMs()
    h.snd2 = p:playSound("Esper_holdfull")
    FX.ring(x, y, z, 0.3, 2.2 + lv * 0.12, 0.45, sty.k, 0, 0.9); FX.wave(x, y, z, 1.6 + lv * 0.15, 0.4, 0.35 + lv * 0.03, true)
    FX.bits(x, y, z, sty, { n = 8 + lv, r = 0.8, sp = 0.8, vz = 200, g = 120, up = 6, size = 17, life = 0.8 })
    local hx, hy, hu = ES.palm(p)
    FX.burst(hx, hy, z, hu, 80 + lv * 9, sty.k, 0.22); FX.light(x, y, z, sty.c, 4 + lv * 0.5, 0.6)
    FX.shake(1.2 + lv * 0.35, 0.22); if lv >= 5 then FX.streak(0.35, 0.10 + lv * 0.03, 0.03, 0.3) end
end

-- =====================================================================
-- \230\140\137\228\184\139\227\128\129\230\140\137\232\145\151\227\128\129\233\172\134\233\150\139
-- =====================================================================
-- \233\128\153\229\128\139\233\141\181\231\143\190\229\156\168\230\173\184\231\172\172\229\185\190\230\160\188\230\138\128\232\131\189\239\188\155\228\184\141\230\173\184\230\138\128\232\131\189\231\174\161\229\176\177\232\191\148\229\155\158 nil\239\188\136\230\149\180\229\128\139\233\141\181\231\133\167\229\142\159\231\137\136\232\181\176\239\188\137
local function slotOf(key)
    local p = ES.me()
    if not p or p:isDead() or p:isAsleep() or isGamePaused() or getGameSpeed() == 0 or ES.waitKey or ES.stuck and ES.stuck() then return end
    if ISWorldMap_instance and ISWorldMap_instance:isVisible() then return end
    local a = ES.power(p)
    if not a then return end
    for i, k in ipairs(ES.conf().keys) do
        if i <= 4 and k == key then
            local n = ES.pages() > 1 and ES.page * 4 + i or i
            if ES.slotSkill(n) or a.act[n] then return n end
            return
        end
    end
end
-- \231\143\190\229\156\168\232\131\189\228\184\141\232\131\189\230\148\190\239\188\155\228\184\141\232\131\189\231\154\132\232\169\177\232\191\148\229\155\158\232\166\129\232\170\170\231\154\132\232\169\177
local function ready(n)
    local a, sub, d = ES.power()
    local s = ES.slotSkill(n, a, sub, d)
    if not s then return nil, _L("\227\128\140", 53) .. a.act[n].name .. _L("\227\128\141\229\141\135\229\136\176 ", 3380) .. ES.rankShort(a.t, a.t == ES.LEG and 2 or 3) .. _L(" \230\137\141\232\167\163\233\142\150", 3381) end
    local left = ES.coolLeft(s.id)
    if left > 0 then return nil, s.name .. _L(" \229\134\183\229\141\187\228\184\173\239\188\140\233\130\132\232\166\129 ", 3383) .. floor(left * 10 + 0.5) / 10 .. _L(" \231\167\146", 2757) end
    return s
end
local function drop()                                  -- \228\184\141\230\148\190\228\186\134
    if not h then return end
    if h.pose then ES.slack() end
    stopFx()
    h = nil
end
-- \230\138\138\228\184\128\230\172\161\229\190\136\229\191\171\231\154\132\230\140\137\233\141\181\232\163\156\231\181\166\233\129\138\230\136\178\239\188\154\229\133\136\230\140\137\228\184\139\239\188\140\233\129\142\228\184\128\228\184\139\229\134\141\233\172\134\233\150\139
local function replay(key)
    triggerEvent("OnKeyStartPressed", key); triggerEvent("OnCustomUIKeyPressed", key)
    if getCore():isKey(KeybindId.WALK_TO, key) then triggerEvent("OnPressWalkTo", 0, 0, 0) end          -- \227\128\140\232\181\176\229\136\176\230\159\144\232\153\149\227\128\141\229\137\155\230\137\141\232\162\171\230\136\145\229\128\145\230\148\148\228\184\139\228\190\134\228\186\134
    tap = { key = key, ms = getTimestampMs() + 60 }
end
local function flushTap()
    local k = tap.key
    tap = nil
    triggerEvent("OnKeyPressed", k); triggerEvent("OnCustomUIKey", k); triggerEvent("OnCustomUIKeyReleased", k)
end
-- \230\156\137\229\185\190\229\128\139\233\141\181\231\154\132\229\142\159\231\137\136\229\138\159\232\131\189\229\175\171\229\156\168\233\129\138\230\136\178\229\133\167\230\160\184\232\163\161\239\188\140\230\140\137\228\184\139\231\154\132\233\130\163\228\184\128\229\136\187\229\176\177\229\139\149\228\186\134\239\188\136\230\143\155\229\189\136\227\128\129\232\185\178\228\184\139\239\188\137\227\128\130\231\162\186\229\174\154\230\152\175\233\149\183\230\140\137\228\187\165\229\190\140\230\138\138\229\174\131\230\148\182\229\155\158\228\190\134
local function undo()
    local p = ES.me()
    if h.idle and p:hasTimedActions() and (getCore():isKey(KeybindId.RELOAD_WEAPON, h.key) or getCore():isKey(KeybindId.RACK_FIREARM, h.key)) then ISTimedActionQueue.clear(p) end
    if getCore():isKey(KeybindId.CROUCH, h.key) and p:isSneaking() ~= h.sneak then p:setSneaking(h.sneak) end
end
local function press(key)
    if tap then flushTap() end
    local n = slotOf(key)
    if not n then return false end
    if h then if h.on and not h.dead then ES.fireHold() else drop() end end          -- \230\140\137\232\145\151\228\184\128\229\128\139\229\143\136\230\140\137\229\143\166\228\184\128\229\128\139\239\188\154\229\133\136\230\138\138\229\137\141\228\184\128\229\128\139\230\148\190\229\135\186\229\142\187
    local p = ES.me()
    h = { key = key, n = n, ms = getTimestampMs(), tick = 0, ch = 0, sneak = p:isSneaking(), idle = not p:hasTimedActions(), drag = getCell():getDrag(0) }
    return true
end
local function release()
    local o = h
    if o.on and o.drag and getCore():isKey(KeybindId.WALK_TO, o.key) and not getCell():getDrag(0) then getCell():setDrag(o.drag, 0) end          -- \230\137\139\232\163\161\230\156\172\228\190\134\230\139\191\232\145\151\232\166\129\230\147\186\231\154\132\230\157\177\232\165\191
    if o.dead then stopFx(); h = nil; return end
    if o.on then ES.fireHold(); h = nil; return end
    -- \231\159\173\230\140\137
    drop()
    if o.sim then return end
    replay(o.key)
    local g = ES.conf()
    if (g.tapHint or 0) < 3 and ES.slotSkill(o.n) and ES.coolLeft(ES.slotSkill(o.n).id) <= 0 then
        g.tapHint = (g.tapHint or 0) + 1
        ES.say(ES.me(), _L("\230\140\137\228\189\143 ", 3523) .. ES.keyLabel(o.key) .. _L(" \228\184\141\230\148\190\230\137\141\230\152\175\230\148\190\230\138\128\232\131\189\227\128\140", 3524) .. ES.slotSkill(o.n).name .. _L("\227\128\141\239\188\140\231\159\173\230\140\137\230\152\175\229\142\159\231\137\136\229\138\159\232\131\189", 3525), true)
    end
end
-- \233\172\134\230\137\139\239\188\140\230\137\147\229\135\186\229\142\187
function ES.fireHold()
    if not h or not h.s or h.dead then return end
    local o = h
    stopFx(true)
    o.dead = true
    if ES.castSlot(o.n, { held = o.pose, charge = o.ch }) then
        local p, lv, sty = ES.me(), o.lv, o.sty
        if o.ch > 0.5 then
            local x, y, z, e = p:getX(), p:getY(), p:getZ(), (o.ch - 0.5) * 2
            FX.wave(x, y, z, 1.8 + lv * 0.22 * e, 0.4, 0.4 + 0.4 * e, true); FX.shake((2 + lv * 0.7) * e, 0.3); FX.ring(x, y, z, 0.4, 2.4 + lv * 0.2, 0.45, sty.c, 2, 0.8 * e)
            FX.bits(x, y, z, sty, { n = floor((6 + lv) * e), r = 0.5, sp = 3.4, vz = 120, g = 260, up = 20, size = 17, life = 0.6 })
        end
    else ES.slack() end
end
local function tick()
    if tap and getTimestampMs() >= tap.ms then flushTap() end
    local el = ES.keysEl
    if el and el.javaObject and not el:isVisible() then el:setVisible(true) end          -- \233\154\177\232\151\143\231\149\140\233\157\162\231\154\132\230\153\130\229\128\153\228\185\159\232\166\129\232\131\189\230\142\165\229\136\176\230\140\137\233\141\181
    ES.ownTick()
    if not h then return end
    local p = ES.me()
    if not p or p:isDead() or p:isAsleep() or isGamePaused() or ES.stuck and ES.stuck() then drop(); return end
    if not h.sim and not isKeyDown(h.key) then drop(); return end                         -- \230\137\147\229\173\151\230\161\134\230\144\182\232\181\176\228\186\134\233\141\181\231\155\164\239\188\140\230\148\182\228\184\141\229\136\176\233\172\134\233\150\139\231\154\132\230\182\136\230\129\175
    h.tick = h.tick + 1
    if h.dead then return end
    local t = (getTimestampMs() - h.ms) / 1000
    local n0 = need()
    -- \232\181\183\230\137\139\231\168\141\229\190\174\230\151\169\228\184\128\233\187\158\233\150\139\229\167\139\239\188\140\233\149\183\230\140\137\228\184\128\230\136\144\231\171\139\229\139\149\228\189\156\229\176\177\229\183\178\231\182\147\230\139\137\233\150\139\228\186\134
    if not h.asked and t >= n0 * 0.6 and h.tick >= 2 then
        h.asked = true
        h.s, h.why = ready(h.n)
        if h.s then
            h.sty, h.lv = S[h.s.sty] or S.force, h.s.t or 4
            local mv = ES.moveOf(h.s)
            local _, _, dir, dist = ES.aimAt(p, 14)
            if mv then ES.playMove(p, mv, (h.s.self or dist < 0.4) and p:getDirectionAngle() / 57.29578 or dir, h.sty, h.lv, nil, nil, true); h.pose = ES.casting() ~= nil and ES.casting().ph == 0 end
        end
    end
    if not h.on and t >= n0 and h.tick >= 3 and h.asked then
        undo()
        h.on = true
        if not h.s then ES.say(p, h.why, false); FX.sound("pick"); h.dead = true; return end
        startFx()
    end
    if not h.on then return end
    local ch = min(1, (t - n0) / FULL)
    if ch >= 1 and h.ch < 1 then h.ch = 1; onFull() end
    h.ch = ch
    -- \228\184\128\231\155\180\233\157\162\229\144\145\233\188\160\230\168\153\239\188\155\232\162\171\230\137\147\230\150\183\231\154\132\229\167\191\229\139\162\239\188\136\230\140\168\230\137\147\227\128\129\231\191\187\231\170\151\239\188\137\229\176\177\231\174\151\228\186\134\239\188\140\232\147\132\229\138\155\233\130\132\229\156\168
    local _, _, dir, dist = ES.aimAt(p, 14)
    local k = ES.windTurn(not h.s.self and dist > 0.4 and dir or nil, ES.dt())
    if k then k.charge = ch else h.pose = false end
    if h.skin then h.skin.pw = 0.14 + 0.55 * sm(ch) + (ch >= 1 and 0.12 * sin(getTimestampMs() % 100000 / 70) or 0) end
    if ch >= 1 then
        if (h.hum or 0) <= t then h.hum = t + 0.12; FX.shake(0.7 + h.lv * 0.12, 0.14) end
        if t >= n0 + FULL + OVER and not ES.conf().holdKeep then ES.fireHold() end
    end
end
ES.holdTick = ES.guard(_L("\232\147\132\229\138\155", 3526), tick)

-- =====================================================================
-- \231\156\139\228\184\141\232\166\139\231\154\132\231\149\140\233\157\162\239\188\154\229\133\136\230\142\165\228\189\143\230\140\137\233\141\181
-- =====================================================================
EsperKeys = ISUIElement:derive("EsperKeys")
function EsperKeys:new()
    local o = ISUIElement.new(self, -20, -20, 4, 4)
    o:setWantKeyEvents(true)
    return o
end
-- \230\142\165\228\184\139\228\190\134\231\154\132\233\141\181\228\184\128\231\155\180\230\173\184\230\136\145\229\128\145\239\188\140\229\136\176\229\174\131\233\172\134\233\150\139\231\130\186\230\173\162\239\188\154\228\184\173\233\128\148\230\143\155\228\186\134\230\138\128\232\131\189\227\128\129\230\154\171\229\129\156\228\186\134\239\188\140\229\137\169\228\184\139\231\154\132\227\128\140\230\140\137\232\145\151\227\128\141\227\128\140\233\172\134\233\150\139\227\128\141\228\185\159\228\184\141\232\131\189\230\188\143\231\181\166\233\129\138\230\136\178\239\188\140\228\184\141\231\132\182\230\156\131\229\164\154\232\167\184\231\153\188\228\184\128\230\172\161\229\142\159\231\137\136\229\138\159\232\131\189
local own = {}
-- \227\128\140\232\181\176\229\136\176\230\159\144\232\153\149\227\128\141\231\154\132\233\141\181\239\188\154\230\140\137\232\145\151\231\154\132\230\175\143\228\184\128\229\185\128\239\188\140\233\129\138\230\136\178\229\133\167\230\160\184\233\131\189\230\156\131\229\143\171\229\135\186\233\129\184\229\156\176\233\187\158\231\154\132\229\133\137\230\168\153\227\128\130\230\173\184\230\136\145\229\128\145\231\174\161\231\154\132\230\153\130\229\128\153\228\184\141\232\174\147\229\174\131\229\135\186\228\190\134
function ES.walkOff()
    for k in pairs(own) do if getCore():isKey(KeybindId.WALK_TO, k) then return true end end
    return false
end
local function hookWalk()
    if not ISWalkToCursor or ES.walk0 then return end
    ES.walk0 = ISWalkToCursor.new
    ISWalkToCursor.new = function(...) if Esper.walkOff and Esper.walkOff() then return nil end return Esper.walk0(...) end
end
-- \233\172\134\233\150\139\231\154\132\230\182\136\230\129\175\228\184\159\228\186\134\239\188\136\230\137\147\229\173\151\230\161\134\230\144\182\232\181\176\228\186\134\233\141\181\231\155\164\239\188\137\239\188\154\229\136\165\228\184\128\231\155\180\228\189\148\232\145\151
function ES.ownTick() for k in pairs(own) do if not isKeyDown(k) then own[k] = nil end end end
local pressG, releaseG = ES.guard(_L("\230\140\137\228\184\139\230\138\128\232\131\189\233\141\181", 3527), function(el, key) own[key] = press(key) or nil; el.eat = own[key] end), ES.guard(_L("\233\172\134\233\150\139\230\138\128\232\131\189\233\141\181", 3528), release)
function EsperKeys:onKeyPress(key) self.eat = false; own[key] = nil; pressG(self, key) end
function EsperKeys:onKeyRepeat(key) self.eat = own[key] end
function EsperKeys:onKeyRelease(key) self.eat = own[key]; own[key] = nil; if self.eat and h and h.key == key then releaseG() end end
function EsperKeys:isKeyConsumed(key) return self.eat == true end
function ES.catchKeys(on)
    if ES.keysEl then ES.keysEl:removeFromUIManager(); ES.keysEl = nil end
    h, tap, ES.keysOn = nil, nil, nil
    if not on then return end
    ES.keysEl = EsperKeys:new()
    ES.keysEl:initialise(); ES.keysEl:addToUIManager()
    ES.keysOn = true
    hookWalk()
end
-- \232\181\176\232\183\175\227\128\129\230\137\147\230\158\182\227\128\129\233\128\131\229\145\189\231\148\168\231\154\132\233\141\181\228\184\128\231\155\180\230\140\137\232\145\151\239\188\140\228\184\141\232\131\189\230\139\191\228\190\134\230\148\190\230\138\128\232\131\189
local BUSY = { "FORWARD", "BACKWARD", "LEFT", "RIGHT", "RUN", "SPRINT", "AIM", "MELEE", "MANUAL_FLOOR_ATTACK", "CANCEL_ACTION" }
function ES.keyBusy(key)
    for _, id in ipairs(BUSY) do if KeybindId[id] and getCore():isKey(KeybindId[id], key) then return true end end
    return false
end
-- \230\184\172\232\169\166\227\128\129\229\136\165\231\154\132\230\168\161\231\181\132\231\148\168\239\188\154\229\129\135\232\163\157\230\140\137\228\189\143\231\172\172 n \230\160\188 sec \231\167\146
function ES.simHold(n, sec)
    local ms = getTimestampMs()
    local p = ES.me()
    h = { key = -1, n = n, ms = ms, tick = 0, ch = 0, sim = true, sneak = p:isSneaking(), idle = true }
    local me = h
    ES.holdSim = function() if h ~= me then ES.holdSim = nil; return end; if getTimestampMs() - ms >= sec * 1000 then ES.holdSim = nil; release() end end
end

if ES.holdHooks then for ev, fn in pairs(ES.holdHooks) do Events[ev].Remove(fn) end end
ES.holdHooks = {
    OnTickEvenPaused = function() ES.holdTick(); if ES.holdSim then ES.holdSim() end end,
    OnGameStart = ES.guard(_L("\230\142\165\230\140\137\233\141\181", 3529), function() ES.catchKeys(true) end),
    OnCreatePlayer = ES.guard(_L("\230\142\165\230\140\137\233\141\181", 3529), function(i) if i == 0 and ES.keysOn then ES.catchKeys(true) end end),          -- \230\173\187\229\190\140\230\143\155\230\150\176\232\167\146\232\137\178\239\188\140\231\149\140\233\157\162\230\156\131\233\135\141\230\150\176\228\190\134\233\129\142
    OnPlayerDeath = ES.guard(_L("\233\172\134\233\150\139\230\138\128\232\131\189\233\141\181", 3528), function(who) if who == ES.me() then drop() end end),
}
for ev, fn in pairs(ES.holdHooks) do Events[ev].Add(fn) end
if ES.me() then ES.catchKeys(true) end                  -- \233\135\141\230\150\176\232\188\137\229\133\165\232\133\179\230\156\172\230\153\130
local un = ES.unload
function ES.unload() ES.catchKeys(false); un() end
