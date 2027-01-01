-- =====================================================================
--  \232\182\133\232\131\189\229\138\155 \194\183 \228\184\187\229\139\149\230\138\128\232\131\189\231\154\132\229\155\155\229\141\129\229\164\154\231\168\174\229\139\149\228\189\156
--  \228\184\128\229\128\139\230\138\128\232\131\189 = { id, name, kind = \229\139\149\228\189\156, sty = \229\133\131\231\180\160, cd = \229\134\183\229\141\187\231\167\146, \229\133\182\228\187\150\229\143\131\230\149\184 }\239\188\140\229\156\168 EsperPowers \232\163\161\231\153\187\232\168\152
--  Project Zomboid B42 -- \229\150\174\230\169\159\227\128\129\232\129\175\230\169\159\233\131\189\232\131\189\231\148\168
-- =====================================================================
local ES = Esper
if not ES or not ES.fx then return end
local FX, Z = ES.fx, ES.z
local T, S = FX.T, FX.S
local floor, sin, cos, sqrt, abs, max, min, atan2, pi = math.floor, math.sin, math.cos, math.sqrt, math.abs, math.max, math.min, math.atan2, math.pi
local TAU = pi * 2
local rnd, rint = FX.rnd, FX.rint
local at, spr, flat, band, flow, col, fade = FX.at, FX.spr, FX.flat, FX.band, FX.flow, FX.col, FX.fade
local clamp = ES.clamp
local K = {}
ES.kinds = K

-- ---------------- \229\176\143\229\183\165\229\133\183 ----------------
-- \229\133\169\233\160\173\230\188\184\233\154\177\231\154\132\229\133\137\231\151\149\239\188\136\230\139\150\229\176\190\231\148\168\239\188\137\239\188\154\228\184\173\229\191\131\229\156\168 (x, y)\239\188\140\230\178\191 ang \230\150\185\229\144\145\233\149\183 len
local function streak(x, y, len, w, ang, c, a) spr(T.bits, x, y, w * 2.6, len, ang + pi / 2, c[1], c[2], c[3], a, 57) end
-- \228\184\150\231\149\140\230\150\185\229\144\145 -> \231\149\171\233\157\162\228\184\138\231\154\132\232\167\146\229\186\166
local function sang(dx, dy) return atan2((dx + dy) * 32, (dx - dy) * 64) end
local function src(c) return { x = c.p:getX(), y = c.p:getY() } end
local function stText(s)
    if not s.st then return "" end
    return _L("\239\188\140\233\153\132\229\184\182", 2791) .. (Z.StName[s.st] or s.st) .. (s.stSec and " " .. s.stSec .. _L(" \231\167\146", 2757) or "")
end
-- \229\130\183\229\174\179\229\175\171\230\136\144\229\146\140\233\160\173\233\160\130\230\149\184\229\173\151\228\184\128\230\168\163\231\154\132\229\150\174\228\189\141\239\188\136\230\153\174\233\128\154\230\174\173\229\177\141\229\164\167\231\180\132 150\239\189\158350 \233\187\158\232\161\128\239\188\137
local function D(s, w, k) return tostring(floor((s[k or "dmg"] or 0) * w * 100 + 0.5)) end
local function N(v) v = floor(v * 10 + 0.5) / 10; return tostring(v) end
ES.txtD, ES.txtN = D, N
-- \232\185\173\229\136\176\227\128\129\229\137\138\229\136\176\239\188\154\229\143\170\230\140\137\229\138\155\233\129\147\230\137\147\229\163\158\230\157\177\232\165\191\239\188\140\228\184\141\230\138\138\230\149\180\231\137\135\229\156\176\230\150\185\231\130\184\233\150\139\227\128\130k \229\185\190\230\136\144\229\138\155
local CUTS = { iaido = true, flashstep = true, judgecut = true, spin = true, strings = true, slice = true, cubes = true, inkslash = true }
local EDGE = { blade = true, sword = true, axe = true, scythe = true }
-- \230\157\177\232\165\191\230\128\142\233\186\188\229\163\158\239\188\154\229\136\128\229\138\141\230\152\175\229\136\135\230\150\183\239\188\140\231\129\171\230\152\175\231\135\146\231\132\166\239\188\140\229\134\176\230\152\175\229\135\141\232\132\134\239\188\140\229\133\182\233\164\152\230\152\175\230\137\147\231\162\142
local function modeOf(c)
    if c.how == nil then
        local s, q = c.s, c.S
        c.how = s.phys or (CUTS[s.kind] or EDGE[s.look or ""] or s.kind == "dash" and s.sty ~= "force" and not q.flame and not q.spike) and "cut" or q.flame and "burn" or q == S.ice and "freeze" or false
    end
    return c.how or nil
end
ES.breakMode = modeOf
local function dent(c, x, y, r, k)
    local lv = c.s.t or c.lv or 4
    if ES.phys and lv >= 3 then
        local m = ES.phys.mode
        ES.phys.mode = m or modeOf(c)
        local n = ES.phys.breakAt(x, y, c.z, r, lv, 4 + lv * 0.5, k or 0.4)
        ES.phys.mode = m
        return n
    end
    return 0
end
ES.dent = dent
-- \230\137\147\228\184\128\231\137\135\239\188\154r \230\160\188\229\133\167
local function area(c, x, y, r, dmg, o)
    o = o or {}
    local s = c.s
    local hit = 0
    -- \230\137\147\228\184\128\231\137\135\228\185\159\230\156\131\230\137\147\229\163\158\233\128\153\228\184\128\231\137\135\231\154\132\230\157\177\232\165\191\239\188\155\229\144\140\228\184\128\228\184\139\229\143\166\229\164\150\229\174\137\230\142\146\228\186\134\231\136\134\231\160\180\231\154\132\229\176\177\228\184\141\233\135\141\232\164\135\231\174\151
    if dmg and dmg > 0.15 and not o.soft and not c.soft then
        ES.after(0.02, function()
            local q = c.boomed
            if q and abs(q[1] - x) < 0.7 and abs(q[2] - y) < 0.7 and ES.clock() - q[3] < 0.15 then return end
            if (c.worn or -1) + 0.05 > ES.clock() then return end
            c.worn = ES.clock()
            dent(c, x, y, r * 0.8, o.dot and 0.22 or 0.42)
        end)
    end
    for _, t in ipairs(Z.near(x, y, c.z, r)) do
        if not (o.once and o.once[t.z]) then
            if o.once then o.once[t.z] = true end
            hit = hit + 1
            Z.hurt(t.z, dmg * c.w, { src = o.src or { x = x, y = y }, push = o.push, down = o.down, st = o.st == nil and s.st or o.st or nil, sec = s.stSec, pow = s.stPow or c.w, dot = o.dot, c = c.S.k, quiet = o.quiet })
        end
    end
    return hit
end
-- \230\140\137\229\133\131\231\180\160\231\154\132\231\137\185\233\187\158\229\156\168\228\184\128\229\156\136\232\163\161\233\187\158\231\182\180
local function flourish(x, y, z, r, sty, n, hold)
    for i = 1, n do
        local a = i * TAU / n + rnd(-0.2, 0.2)
        local q = r * rnd(0.72, 0.98)
        local px, py = x + cos(a) * q, y + sin(a) * q
        if sty.elec then if i % 2 == 0 then FX.arc({ x = x, y = y, z = z }, { x = px, y = py, z = z }, sty, 34, rnd(0.2, 0.4), 20, 8) end
        elseif sty.flame then FX.flame(px, py, z, sty, rnd(90, 150), hold or rnd(0.5, 0.9))
        elseif sty.spike then FX.spike(px, py, z, sty, { h = rnd(90, 140), hold = hold or 0.5, bits = 2 })
        elseif sty.water then FX.p(col({ tex = T.splash, anim = 16, x = px, y = py, z = z, up = 30, life = 0.6, s0 = 130, s1 = 170, a = 0.9 }, sty.k)) end
        if sty.mist and i % 2 == 1 then FX.mist(px, py, z, sty.mist, 170, 1.1, 0.5) end
    end
end
-- \232\145\151\229\156\176\231\136\134\233\150\139\239\188\154\230\175\143\231\168\174\229\133\131\231\180\160\228\184\141\228\184\128\230\168\163
local function impact(c, x, y, r, big)
    local sty, z = c.S, c.z
    if sty.elec then
        FX.burst(x, y, z, 20, 150 + r * 60, sty.k, 0.25); FX.ring(x, y, z, 0.1, r * 1.2, 0.35, sty.c, 2, 0.9)
        for _ = 1, 3 do local a = rnd(0, TAU); FX.arc({ x = x, y = y, z = z }, { x = x + cos(a) * r, y = y + sin(a) * r, z = z }, sty, 30, 0.25, 10, 6) end
        FX.bits(x, y, z, sty, { n = 7, sp = 5, vz = 160, g = 420, up = 14, size = 14, life = 0.5 }); FX.light(x, y, z, sty.c, 5, 0.12); FX.shake(3, 0.2)
        FX.sound(sty.s[1], x, y, z)
    elseif sty.flame or sty.boom or sty.s[2] == "boom" or sty.s[2] == "bigboom" or big then FX.boom(x, y, z, r, sty, {})
    else
        FX.burst(x, y, z, 24, 130 + r * 60, sty.k, 0.25); FX.ring(x, y, z, 0.1, r * 1.25, 0.4, sty.c, 1, 0.75); FX.ring(x, y, z, 0.1, r * 1.45, 0.45, sty.k, 0, 0.6)
        FX.bits(x, y, z, sty, { n = 10 + r * 3, sp = 1.5 + r * 2, vz = 200, g = 480, up = 16, size = 17, life = 0.75 })
        if sty.spike and not c.s.nospike then FX.spike(x, y, z, sty, { h = 90 + r * 22, hold = 0.35 }) end
        if sty.water then FX.p(col({ tex = T.splash, anim = 16, x = x, y = y, z = z, up = 34, life = 0.65, s0 = 110 + r * 70, s1 = 130 + r * 80, a = 1 }, sty.k)) end
        if sty.mist then for _ = 1, 3 do FX.mist(x + rnd(-r, r) * 0.5, y + rnd(-r, r) * 0.5, z, sty.mist, 130 + r * 40, 1, 0.55) end end
        if sty.black then FX.boom(x, y, z, r * 0.8, sty, { sound = false, decal = false }) end
        FX.light(x, y, z, sty.c, 4 + r, 0.18); FX.shake(2 + r, 0.2)
        FX.sound(sty.s[2], x, y, z)
    end
end
ES.flourish, ES.impact, ES.area = flourish, impact, area
-- \231\137\169\231\144\134\231\160\180\229\163\158\239\188\154\230\175\143\230\168\163\230\157\177\232\165\191\230\140\137\230\157\144\232\179\170\230\156\137\232\128\144\228\185\133\239\188\140\231\173\137\231\180\154\232\182\138\233\171\152\228\184\128\228\184\139\230\137\147\229\190\151\232\182\138\231\139\160\239\188\136\232\166\139 Esper02Ruin\239\188\137
local REACH = { 0, 0, 0.72, 0.78, 0.82, 0.88, 0.95, 1, 1.05, 1.1, 1.2 }
local function crash(c, x, y, r, power)
    local lv = c.s.t or c.lv or 4
    if not ES.phys then return 0 end
    c.boomed = { x, y, ES.clock() }
    ES.phys.mode = modeOf(c)
    local n = ES.phys.blast(x, y, c.z, max(0.9, r * REACH[lv]), lv, power or 2 + lv * 0.35)
    ES.phys.mode = nil
    return n
end
ES.crash = crash
-- \229\135\186\230\137\139\231\154\132\230\168\163\229\173\144
local function castPose(c, big)
    local p, sty = c.p, c.S
    if c.auto or c.posed then return end            -- \232\167\184\231\153\188\230\138\128\232\135\170\229\183\177\230\137\147\229\135\186\229\142\187\231\154\132\239\188\140\228\184\141\231\148\168\230\147\186\229\167\191\229\139\162
    if c.dist and c.dist > 0.4 then p:faceLocationF(c.tx, c.ty) end
    FX.burst(c.x + cos(c.dir) * 0.35, c.y + sin(c.dir) * 0.35, c.z, 78, big and 150 or 95, sty.c, 0.22)
    FX.sound(sty.s[1])
end
ES.castPose = castPose
-- =====================================================================
-- \230\150\189\230\179\149\229\139\149\228\189\156\239\188\154\232\135\170\229\183\177\229\129\154\231\154\132 30 \229\165\151\229\139\149\231\149\171\239\188\136media/anims_X\227\128\129AnimSets\239\188\137\239\188\140\232\181\183\230\137\139 -> \229\135\186\230\137\139 -> \230\148\182\229\139\162
-- =====================================================================
local MV = ES.moves or {}
-- \230\175\143\231\168\174\230\138\128\232\131\189\233\133\141\229\147\170\229\128\139\229\139\149\228\189\156\239\188\155\230\138\128\232\131\189\232\135\170\229\183\177\229\175\171\228\186\134 move \229\176\177\232\129\189\229\174\131\231\154\132
local MOVE = { proj = "push1", nova = "burst", cone = "roar", beam = "push2", bolt = "raise1", chain = "push1", rain = "raise2", zone = "pray", wall = "sweep", spikes = "slam", dash = "dash", blink = "snap", buff = "power",
    shield = "cross", heal = "pray", hole = "clench", tornado = "sweep", wave = "push2", grab = "clench", mind = "snap", timestop = "snap", slow = "snap", rewind = "snap", clone = "seal", summon = "seal", turret = "slam", trap = "ground",
    spin = "spin", sat = "judge", quake = "ground", drain = "clench", reap = "slash", banish = "tear", judge = "judge", press = "crush2", rule = "judge", create = "pray", dice = "throw", raise = "lift", ultimate = "float", combo = "seal",
    pause = "snap", delall = "type", bsod = "type", gravity0 = "lift", clip = "snap", missing = "sweep", overflow = "push2", popup = "type", aimbot = "gun", kick = "kick", format = "sweep", saveload = "type", dupe = "type", halt = "snap", daynight = "raise1" }
-- \233\163\155\229\135\186\229\142\187\231\154\132\230\157\177\232\165\191\228\184\141\229\144\140\239\188\140\230\137\148\230\179\149\228\185\159\228\184\141\229\144\140
local THROWN = { sword = "slash", blade = "slash", spear = "throw", dagger = "throw", axe = "throw", hammer = "throw", scythe = "slash", card = "throw", boulder = "throw", coin = "throw", bullet = "gun", needle = "gun", arrow = "bow", dragon = "push2",
    phoenix = "push2", palm = "push2", ghosthead = "push2", skull = "clench", note = "clap" }
-- \233\128\153\228\186\155\232\166\129\233\166\172\228\184\138\231\148\159\230\149\136\239\188\140\228\184\141\231\173\137\229\135\186\230\137\139
local NOW = { dash = true, blink = true, shield = true, pause = true }
ES.NOW = NOW
local function moveOf(s)
    local m = s.move or s.kind == "proj" and THROWN[s.look or "orb"] or MOVE[s.kind] or "push1"
    if s.sty == "system" and (m == "snap" or m == "seal" or m == "pray") then m = "type" end        -- \231\179\187\231\181\177\231\180\154\239\188\154\229\156\168\231\169\186\228\184\173\230\149\178\233\141\181\231\155\164
    if s.sty == "sonic" and (m == "push1" or m == "burst") then m = "clap" end
    return MV[m] and m or nil
end
ES.moveOf = moveOf
ES.MOVE = MOVE
-- \230\140\129\231\186\140\230\148\190\231\154\132\230\138\128\232\131\189\239\188\154\229\135\186\230\137\139\228\187\165\229\190\140\228\184\128\231\155\180\228\191\157\230\140\129\231\153\188\229\138\155\231\154\132\229\167\191\229\139\162\239\188\140\230\138\128\232\131\189\229\129\156\228\186\134\230\137\141\230\148\182\230\137\139
local KEEP = { beam = true, cone = true, drain = true }
ES.KEEP = KEEP
local cast = nil                                       -- \230\173\163\229\156\168\229\129\154\231\154\132\229\139\149\228\189\156 { m, t, sp, p, dir, ph\239\188\1361 \232\181\183\230\137\139\229\135\186\230\137\139 2 \228\191\157\230\140\129 3 \230\148\182\230\137\139\239\188\137, left \233\130\132\232\166\129\228\191\157\230\140\129\229\185\190\231\167\146 }
local UNIT, TALL = ES.handUnit or 1.5, ES.handTall or 122                            -- \233\170\168\230\158\182 1 \229\128\139\229\150\174\228\189\141 = \229\185\190\230\160\188\227\128\129\229\185\190\229\131\143\231\180\160\233\171\152
-- t \231\167\146\230\153\130\232\186\171\228\184\138\230\159\144\228\184\128\233\187\158\229\156\168\228\184\150\231\149\140\232\163\161\231\154\132\228\189\141\231\189\174\239\188\1361 \229\143\179\230\137\139 2 \229\183\166\230\137\139 3 \229\143\179\232\130\152 4 \229\183\166\232\130\152 5 \233\160\173 6 \232\131\184\229\143\163\239\188\137-> x, y, \233\171\152\229\186\166\229\131\143\231\180\160
local function pointAt(k, t, i)
    local h = k.m.h
    local n = #h / 18
    local q = t * k.sp / 0.05
    if k.m.loop then q = q % (n - 1) else q = max(0, min(n - 1.001, q)) end
    local a = floor(q)
    local fr, o = q - a, a * 18 + i * 3 - 3
    local r, u, w = h[o + 1], h[o + 2], h[o + 3]
    if h[o + 21] then r, u, w = r + (h[o + 19] - r) * fr, u + (h[o + 20] - u) * fr, w + (h[o + 21] - w) * fr end
    r, u, w = r * 0.001, u * 0.001, w * 0.001
    local c, sn = cos(k.dir), sin(k.dir)
    return k.p:getX() + (c * w - sn * r) * UNIT, k.p:getY() + (sn * w + c * r) * UNIT, u * TALL
end
ES.handAt = pointAt
-- \231\143\190\229\156\168\230\137\139\229\156\168\229\147\170\232\163\161\239\188\154\230\173\163\229\156\168\230\150\189\230\179\149\229\176\177\230\140\137\229\139\149\228\189\156\231\174\151\239\188\155\230\178\146\230\156\137\229\139\149\228\189\156\229\176\177\229\156\168\232\131\184\229\137\141\227\128\130side\239\188\1541 \229\143\179 2 \229\183\166\239\188\140\228\184\141\231\181\166\229\176\177\230\152\175\231\153\188\229\138\155\231\154\132\233\130\163\229\143\170\230\137\139\239\188\136\229\133\169\233\154\187\230\137\139\229\176\177\229\143\150\228\184\173\233\150\147\239\188\137
function ES.palm(p, dir, side)
    local k = cast
    if k and k.p == p then
        side = side or k.m.hands
        if side == 3 then
            local x, y, u = pointAt(k, k.t, 1)
            local x2, y2, u2 = pointAt(k, k.t, 2)
            return (x + x2) / 2, (y + y2) / 2, (u + u2) / 2
        end
        return pointAt(k, k.t, side == 2 and 2 or 1)
    end
    dir = dir or p:getDirectionAngle() / 57.29578
    return p:getX() + cos(dir) * 0.42, p:getY() + sin(dir) * 0.42, 74
end
-- \229\152\180\232\163\161\229\153\180\229\135\186\228\190\134\231\154\132\239\188\136\229\146\134\229\147\174\227\128\129\233\190\141\230\129\175\239\188\137\229\190\158\233\160\173\231\154\132\228\189\141\231\189\174\229\135\186\229\142\187\239\188\140\229\136\165\231\154\132\229\190\158\230\137\139\229\191\131\229\135\186\229\142\187
function ES.muzzle(p, dir)
    local k = cast
    if k and k.p == p and k.name == "roar" then local x, y, u = pointAt(k, k.t, 5); return x + cos(dir) * 0.16, y + sin(dir) * 0.16, u - 6 end
    return ES.palm(p, dir)
end
function ES.casting() return cast end
local function playing(k, name)                        -- \230\143\155\230\136\144\229\147\170\228\184\128\230\174\181\229\139\149\231\149\171
    k.now = name
    if k.act then k.p:setVariable("PerformingAction", "Esp_" .. name) else k.p:setVariable("emote", "Esp_" .. name) end
end
function ES.stopMove()
    if not cast then return end
    local p = cast.p
    if cast.act then p:setVariable("IsPerformingAnAction", false); p:clearVariable("PerformingAction") end
    if (cast.ph == 2 or cast.ph == 0) and not cast.act then p:setVariable("EmotePlaying", false) end
    if cast.lock then p:setBlockMovement(false) end
    if cast.slow then p:setAllowRun(true); p:setAllowSprint(true) end
    cast = nil
end
-- \230\140\129\231\186\140\230\138\128\232\131\189\230\143\144\229\137\141\229\129\156\228\186\134\239\188\154\233\166\172\228\184\138\230\148\182\230\137\139
function ES.release() if cast and cast.left and cast.ph < 3 then cast.left = 0 end end
-- \233\150\139\229\167\139\229\129\154\229\139\149\228\189\156\239\188\140\232\191\148\229\155\158\229\164\154\228\185\133\228\187\165\229\190\140\229\135\186\230\137\139\227\128\130keep\239\188\154\229\135\186\230\137\139\228\187\165\229\190\140\229\167\191\229\139\162\232\166\129\228\191\157\230\140\129\229\185\190\231\167\146
local lastName = nil
-- speed\239\188\154\233\128\153\228\184\128\230\172\161\231\154\132\229\139\149\228\189\156\230\148\190\229\191\171\229\185\190\229\128\141\227\128\130wind = true\239\188\154\229\129\154\229\136\176\227\128\140\230\139\137\230\187\191\227\128\141\231\154\132\233\130\163\228\184\128\229\136\187\229\176\177\231\185\131\228\189\143\232\147\132\229\138\155\239\188\140\231\173\137 ES.unleash \230\137\141\230\137\147\229\135\186\229\142\187
local function playMove(p, name, dir, sty, lv, keep, speed, wind)
    local m = MV[name]
    if not m then return 0 end
    ES.stopMove()
    if p:getVehicle() or p:isSitOnGround() or p:isOnFloor() or p:isClimbing() or p:isbFalling() then return 0 end
    local w = p:getPrimaryHandItem()
    if w and m.armed and instanceof(w, "HandWeapon") then name = m.armed; m = MV[name]                       -- \230\137\139\232\163\161\230\139\191\232\145\151\230\173\166\229\153\168\239\188\154\230\143\155\229\183\166\230\137\139\230\150\189\230\179\149
    elseif m.armed == name .. "L" and lastName == name and ZombRand(2) == 0 then name = m.armed; m = MV[name] end          -- \231\169\186\232\145\151\230\137\139\239\188\154\229\183\166\229\143\179\230\137\139\232\188\170\232\145\151\228\190\134\239\188\140\228\184\141\230\156\131\230\175\143\230\172\161\228\184\128\229\128\139\230\168\163
    lastName = name
    local sp = (1 + (ES.sum and ES.sum.castspd or 0)) * (speed or 1)
    p:setVariable("EspSpeed", sp)
    local moving = p:isPlayerMoving()
    local a0 = p:getDirectionAngle() / 57.29578
    local d = dir - a0
    while d > pi do d = d - TAU end
    while d < -pi do d = d + TAU end
    cast = { m = m, p = p, sp = sp, dir = dir, a0 = a0, da = d, turn = min(m.rel / sp * 0.8, 0.09 + abs(d) * 0.045), t = 0, ph = 1, rel = m.rel / sp, dur = m.dur / sp, sty = sty, lv = lv, name = name,
        left = keep and keep > 0 and m.hold and MV[name .. "_h"] and keep or nil, m0 = m, now = name }
    if wind and m.wind then
        cast.ph, cast.up0 = 0, moving
        if m.wind == 0 then cast.full, cast.m, cast.now = true, MV[name .. "_c"], name .. "_c" end
    end
    name = cast.now
    if p:isAiming() then
        if p:hasTimedActions() then return cast.rel end
        p:setVariable("PerformingAction", "Esp_" .. name); p:setVariable("IsPerformingAnAction", true); cast.act = true
    else
        if p:isRunning() or p:isSprinting() then p:setAllowRun(false); p:setAllowSprint(false); cast.slow = true; moving = true end
        p:setVariable("EspUpper", moving)
        p:playEmote("Esp_" .. name)
        cast.up = moving
        if not moving then p:setBlockMovement(true); cast.lock = true end        -- \231\171\153\232\145\151\232\181\183\230\137\139\239\188\154\229\135\186\230\137\139\229\137\141\232\133\179\228\184\139\228\184\141\229\139\149\239\188\140\229\139\149\228\189\156\230\137\141\229\174\140\230\149\180
    end
    return cast.rel
end
ES.playMove = playMove
-- \233\172\134\230\137\139\239\188\154\229\190\158\231\185\131\232\145\151\231\154\132\229\167\191\229\139\162\230\138\138\233\128\153\228\184\128\228\184\139\230\137\147\229\135\186\229\142\187\239\188\140\232\191\148\229\155\158\229\164\154\228\185\133\228\187\165\229\190\140\229\135\186\230\137\139\227\128\130\233\130\132\230\178\146\230\139\137\230\187\191\229\176\177\230\138\138\229\142\159\228\190\134\231\154\132\229\139\149\228\189\156\230\142\165\232\145\151\229\129\154\229\174\140
function ES.unleash(dir, keep)
    local k = cast
    if not k or k.ph ~= 0 then return 0 end
    local p = k.p
    k.ph, k.charged = 1, true
    k.left = keep and keep > 0 and k.m0.hold and MV[k.name .. "_h"] and keep or nil
    local moving = p:isPlayerMoving()
    if not k.act and not moving then
        if k.up then k.up = false; p:setVariable("EspUpper", false) end
        p:setBlockMovement(true); k.lock = true
    end
    if k.full then
        k.m, k.t, k.full = MV[k.name .. "_r"], 0, nil
        k.rel, k.dur = k.m.rel / k.sp, k.m.dur / k.sp
        playing(k, k.name .. "_r")
    end
    local a0 = p:getDirectionAngle() / 57.29578
    local d = dir - a0
    while d > pi do d = d - TAU end
    while d < -pi do d = d + TAU end
    k.dir, k.a0, k.da, k.t0 = dir, a0, d, k.t
    k.turn = min(max(0.05, k.rel - k.t) * 0.8, 0.09 + abs(d) * 0.045)
    return max(0, k.rel - k.t)
end
-- \228\184\141\230\148\190\228\186\134\239\188\154\230\138\138\231\185\131\232\145\151\231\154\132\229\167\191\229\139\162\230\148\182\230\142\137
function ES.slack() if cast and cast.ph == 0 then ES.stopMove() end end
-- \232\147\132\229\138\155\231\154\132\230\153\130\229\128\153\228\184\128\231\155\180\232\183\159\232\145\151\233\188\160\230\168\153\232\189\137\232\186\171\239\188\136\232\181\176\229\139\149\230\153\130\232\129\189\232\133\179\230\173\165\231\154\132\239\188\137\227\128\130\232\191\148\229\155\158\230\173\163\229\156\168\231\185\131\232\145\151\231\154\132\233\130\163\229\128\139\229\139\149\228\189\156
function ES.windTurn(dir, dt)
    local k = cast
    if not k or k.ph ~= 0 then return end
    k.a0 = nil
    local p = k.p
    local a0 = p:getDirectionAngle() / 57.29578
    if dir and not k.act and not p:isPlayerMoving() then
        local d = dir - a0
        while d > pi do d = d - TAU end
        while d < -pi do d = d + TAU end
        if abs(d) > 0.01 then a0 = a0 + d * min(1, dt * 11); p:setTargetAndCurrentDirection(cos(a0), sin(a0)) end
    end
    k.dir = a0
    return k
end
-- \232\186\171\228\184\138\230\159\144\228\184\128\233\187\158\231\143\190\229\156\168\229\156\168\229\147\170\232\163\161\239\188\1361 \229\143\179\230\137\139 2 \229\183\166\230\137\139 3 \229\143\179\232\130\152 4 \229\183\166\232\130\152 5 \233\160\173 6 \232\131\184\229\143\163\239\188\137\227\128\130\230\178\146\229\156\168\230\150\189\230\179\149\229\176\177\230\140\137\231\171\153\232\145\151\231\154\132\230\168\163\229\173\144\231\174\151
local STAND = { { 0.147, 0.414, -0.02 }, { -0.153, 0.414, -0.02 }, { 0.126, 0.605, -0.045 }, { -0.132, 0.605, -0.045 }, { -0.003, 0.907, -0.011 }, { -0.003, 0.662, -0.019 } }
function ES.bodyPoint(p, i)
    local k = cast
    if k and k.p == p then return pointAt(k, k.t, i) end
    local a = p:getDirectionAngle() / 57.29578
    local c, sn, q = cos(a), sin(a), STAND[i]
    return p:getX() + (c * q[3] - sn * q[1]) * UNIT, p:getY() + (sn * q[3] + c * q[1]) * UNIT, q[2] * TALL
end
-- \232\131\189\233\135\143\229\190\158\232\131\184\229\143\163\233\160\134\232\145\151\230\137\139\232\135\130\230\181\129\229\136\176\230\137\139\229\191\131\239\188\140\230\137\139\229\191\131\232\129\154\230\136\144\228\184\128\229\156\152\239\188\155\229\135\186\230\137\139\233\130\163\228\184\128\228\184\139\230\156\128\228\186\174\239\188\140\230\140\129\231\186\140\230\138\128\232\131\189\228\184\128\231\155\180\230\181\129\229\136\176\229\129\156
local function handGlow(k)
    local sty, lv = k.sty, k.lv or 4
    local trail = { {}, {} }
    local c, h = sty.c, sty.k
    local far = k.ph == 0 and 99 or k.dur * 0.86 + 0.05 + (k.left or 0)
    k.glow = true
    if lv <= 4 and not (sty.flame or sty.elec or sty.spike) then return end          -- \229\135\161\228\186\186\231\154\132\230\139\155\229\188\143\230\137\139\228\184\138\228\184\141\231\153\188\229\133\137
    local seed = rnd(0, 9)
    FX.add({ life = far, w1 = function(o, q, t)
        if cast ~= k then o.dead = true; return end
        local e
        if k.ph == 0 then e = 0.22 + 0.68 * (k.charge or 0) + ((k.charge or 0) >= 1 and 0.10 * sin(t * 34) or 0)
        elseif k.ph == 1 then e = k.t < k.rel and (k.charged and 1 or k.t / k.rel) or k.left and 1 or max(0, 1 - (k.t - k.rel) / (k.dur * 0.42))
        elseif k.ph == 2 then e = 0.92 + 0.08 * sin(t * 31)
        else e = max(0, 1 - k.t / 0.35) end
        if e <= 0.01 then return end
        local z = k.p:getZ()
        for side = 1, 2 do if k.m.hands == 3 or k.m.hands == side then
            local x, y, up = pointAt(k, k.t, side)
            local sx, sy = at(x, y, z, up)
            -- \230\137\139\232\135\130\228\184\138\230\181\129\229\139\149\231\154\132\232\131\189\233\135\143\239\188\154\232\131\184\229\143\163 -> \230\137\139\232\130\152 -> \230\137\139
            local cx, cy, cu = pointAt(k, k.t, 6)
            local ex, ey, eu = pointAt(k, k.t, side + 2)
            local x1, y1 = at(cx, cy, z, cu)
            local x2, y2 = at(ex, ey, z, eu)
            local wd = (9 + lv * 1.1) * (0.6 + 0.4 * e)
            if sty.elec then
                local f = floor(t * 24 + seed + side * 3)
                band(T.arc, x1, y1, x2, y2, wd * 2.6, c[1], c[2], c[3], 0.95 * e, f % 8); band(T.arccore, x1, y1, x2, y2, wd * 2.0, h[1], h[2], h[3], 0.9 * e, f % 8)
                band(T.arc, x2, y2, sx, sy, wd * 2.8, c[1], c[2], c[3], 1.0 * e, (f + 3) % 8); band(T.arccore, x2, y2, sx, sy, wd * 2.2, h[1], h[2], h[3], 0.95 * e, (f + 3) % 8)
            else
                flow(T.beam, x1, y1, x2, y2, wd * 1.5, c[1], c[2], c[3], 0.42 * e, 1, t, 2.6); flow(T.beam, x2, y2, sx, sy, wd * 1.8, c[1], c[2], c[3], 0.62 * e, 1, t, 3.2)
                flow(T.beamcore, x2, y2, sx, sy, wd * 0.8, h[1], h[2], h[3], 0.42 * e, 1, t, 3.6)
            end
            local tr = trail[side]
            table.insert(tr, 1, { x, y, up })
            tr[13] = nil
            for i = 1, #tr - 1 do
                local a, b = tr[i], tr[i + 1]
                local ax, ay = at(a[1], a[2], z, a[3])
                local bx, by = at(b[1], b[2], z, b[3])
                band(T.glow, ax, ay, bx, by, (15 + lv * 1.5) * (1 - i / 14), c[1], c[2], c[3], 0.75 * (1 - i / 13) * min(1, e * 1.4))
            end
            local g = (20 + lv * 3) * (0.5 + e * 0.9)
            spr(T.glow, sx, sy, g * 1.9, g * 1.9, 0, c[1], c[2], c[3], 0.65 * e); spr(T.glow, sx, sy, g * 0.7, g * 0.7, 0, h[1], h[2], h[3], 0.9 * e)
            spr(T.flare, sx, sy, g * 1.9, g * 1.9, t * 5, h[1], h[2], h[3], 0.5 * e)
            if sty.flame then spr(T.flame, sx, sy + g * 0.3, g * 0.9, g * 1.7, 0, c[1], c[2], c[3], 0.9 * e, floor(t * 26 + side * 9) % 32, 0.86); spr(T.flamecore, sx, sy + g * 0.25, g * 0.6, g * 1.2, 0, h[1], h[2], h[3], 0.8 * e, floor(t * 26 + side * 9) % 32, 0.86)
            elseif sty.elec then spr(T.arc, sx, sy, g * 2.1, g * 0.9, t * 23 + side, h[1], h[2], h[3], 0.9 * e, floor(t * 27) % 8)
            elseif not sty.black then spr(T.swirl, sx, sy, g * 1.3, g * 1.3, -t * 9, c[1], c[2], c[3], 0.55 * e, 0) end
            if (k.ph == 1 and k.t < k.rel) or k.ph == 0 and rnd(0, 1) < 0.35 + 0.65 * (k.charge or 0) then
                for _ = 1, lv >= 7 and 2 or 1 do
                    local a, d = rnd(0, TAU), rnd(0.5, 1.1)
                    FX.p(col({ tex = T.bits, f = 56, x = x, y = y, z = z, up = up + rnd(-50, 50), x0 = x + cos(a) * d, y0 = y + sin(a) * d, home = { getX = function() return x end, getY = function() return y end }, life = 0.22, s0 = 15, s1 = 5, a = 0.9, vz = 0 }, c))
                end
            end
        end end
    end })
end
ES.handGlow = function() if cast then handGlow(cast) end end
-- \231\185\131\232\145\151\227\128\129\228\191\157\230\140\129\229\167\191\229\139\162\231\154\132\233\128\148\228\184\173\230\140\137\228\184\139\230\136\150\233\172\134\233\150\139\228\186\134\231\158\132\230\186\150\233\141\181\239\188\154\229\142\159\231\137\136\230\156\131\230\143\155\228\184\128\229\165\151\229\139\149\228\189\156\239\188\140\232\183\159\232\145\151\230\143\155\233\129\142\229\142\187\239\188\140\229\167\191\229\139\162\228\184\141\230\150\183
local function swapAim(k)
    local p = k.p
    local aim = p:isAiming()
    if aim == (k.act == true) or p:hasTimedActions() then return end
    if aim then
        p:setVariable("EmotePlaying", false)
        k.act = true
        p:setVariable("PerformingAction", "Esp_" .. k.now); p:setVariable("IsPerformingAnAction", true)
    else
        p:setVariable("IsPerformingAnAction", false); p:clearVariable("PerformingAction")
        k.act, k.up = nil, p:isPlayerMoving()
        p:setVariable("EspUpper", k.up)
        p:playEmote("Esp_" .. k.now)
    end
end
-- \230\175\143\229\185\128\239\188\154\232\189\137\232\186\171\227\128\129\229\135\186\230\137\139\229\190\140\230\148\190\233\150\139\232\133\179\230\173\165\227\128\129\230\143\155\229\136\176\228\191\157\230\140\129\231\154\132\229\167\191\229\139\162\227\128\129\230\148\182\230\137\139
function ES.moveTick(dt)
    local k = cast
    if not k then return end
    k.t = k.t + dt
    -- \229\133\136\232\189\137\232\130\169\229\134\141\232\189\137\232\186\171\239\188\140\229\131\143\231\156\159\228\186\186\228\184\128\230\168\163\230\156\137\232\181\183\230\156\137\232\144\189\239\188\140\228\184\141\230\156\131\229\149\170\228\184\128\228\184\139\232\189\137\233\129\142\229\142\187
    if k.a0 then
        local q = min(1, (k.t - (k.t0 or 0)) / k.turn)
        local a = k.a0 + k.da * q * q * (3 - 2 * q)
        k.p:setTargetAndCurrentDirection(cos(a), sin(a))
        if q >= 1 then k.a0 = nil end
    end
    if k.p:isDead() then ES.stopMove(); return end
    if k.ph == 0 or k.ph == 2 then swapAim(k) end
    if k.ph == 0 then
        -- \232\147\132\229\138\155\239\188\154\230\139\137\230\187\191\228\187\165\229\190\140\231\185\131\232\145\151\239\188\155\233\130\138\232\181\176\233\130\138\232\147\132\229\138\155\231\154\132\232\169\177\229\143\170\231\148\168\228\184\138\229\141\138\232\186\171\239\188\140\232\133\191\231\133\167\229\184\184\232\181\176
        if k.lock and (k.full or k.t >= 0.22) then k.p:setBlockMovement(false); k.lock = nil end
        local mv = k.p:isPlayerMoving()
        if not k.full then
            if k.t >= k.m.wind / k.sp - 0.02 or mv and not k.up0 and not k.lock and not k.act then
                k.full, k.t, k.m = true, 0, MV[k.name .. "_c"]
                if not k.act and mv ~= k.up then k.up = mv; k.p:setVariable("EspUpper", mv) end
                playing(k, k.name .. "_c")
            end
        elseif not k.act and mv ~= k.up then k.up = mv; k.p:setVariable("EspUpper", mv) end
        return
    end
    if k.lock and k.t >= k.rel + 0.06 then k.p:setBlockMovement(false); k.lock = nil end
    if k.slow and (k.t >= k.rel + 0.25 or k.ph > 1) then k.p:setAllowRun(true); k.p:setAllowSprint(true); k.slow = nil end
    if k.left then
        if k.ph > 1 or k.t >= k.rel then k.left = k.left - dt end
        if k.ph == 1 and k.t >= k.m.hold / k.sp then
            if k.left > 0.15 then k.ph, k.t, k.m = 2, k.t - k.m.hold / k.sp, MV[k.name .. "_h"]; playing(k, k.name .. "_h") else k.left = nil end
        elseif k.ph == 2 then
            -- \232\181\176\229\139\149\231\154\132\230\153\130\229\128\153\229\143\170\231\148\168\228\184\138\229\141\138\232\186\171\228\191\157\230\140\129\229\167\191\229\139\162\239\188\140\232\133\191\231\133\167\229\184\184\232\181\176
            if not k.act then local mv = k.p:isPlayerMoving(); if mv ~= k.up then k.up = mv; k.p:setVariable("EspUpper", mv) end end
            if k.left <= 0 then k.left, k.ph, k.t, k.m = nil, 3, 0, MV[k.name .. "_o"]; k.dur = k.m.dur / k.sp; playing(k, k.name .. "_o") end
        end
        return
    end
    if k.t >= k.dur then ES.stopMove() end
end
-- \230\150\189\230\179\149\239\188\154\232\133\179\228\184\139\229\177\149\233\150\139\230\179\149\233\153\163\239\188\140\232\186\171\228\184\138\229\141\135\232\181\183\229\176\141\230\135\137\229\133\131\231\180\160\231\154\132\230\176\163\231\132\176\227\128\130\231\173\137\231\180\154\232\182\138\233\171\152\230\179\149\233\153\163\232\182\138\229\164\167\227\128\129\229\129\156\231\149\153\232\182\138\228\185\133
local SELF = { dash = true, blink = true }
ES.Martial = { iaido = true, flurry = true, blackflash = true, flashstep = true, crackfist = true, rising = true, judgecut = true, dash = true, spin = true, kick = true, staff = true, boomerang = true, railgun = true }
local function castCircle(c)
    local sty, lv, s = c.S, c.s.t or 4, c.s
    local x, y, z, p = c.x, c.y, c.z, c.p
    if lv <= 4 then for i = 1, 3 do local a = i * 2.1; FX.mist(x + cos(a) * 0.35, y + sin(a) * 0.35, z, { 0.72, 0.66, 0.56 }, 70 + lv * 6, 0.6, 0.35, 5) end return end          -- \229\143\170\230\152\175\232\133\179\228\184\139\229\184\182\232\181\183\228\184\128\233\187\158\229\156\159
    local r, life = 1.55 + min(lv, 8) * 0.20 + max(0, lv - 8) * 0.12, 1.0 + min(lv, 8) * 0.06
    if ES.Martial[s.kind] then r, life = r * 0.58, life * 0.72 end          -- \230\139\179\232\133\179\229\136\128\229\138\141\231\154\132\230\139\155\229\188\143\239\188\154\232\133\179\228\184\139\231\154\132\233\153\163\229\176\143\228\184\128\228\186\155\239\188\140\230\148\182\229\190\151\228\185\159\229\191\171
    local who = not SELF[s.kind] and p or nil
    FX.circle(x, y, z, r, life, sty, { follow = who, spin = 1.5 })
    if lv >= 7 then FX.circle(x, y, z, r * 1.5, life, sty, { follow = who, spin = -0.8, inner = false, a = 0.6, f = 15 }) end
    if who then FX.aura(p, life * 0.9, sty, { h = 215 + lv * 12, a = lv >= 3 and 0.38 or 0.8 }) end          -- \230\156\137\232\178\188\232\186\171\229\133\137\231\154\132\230\153\130\229\128\153\229\164\150\233\157\162\233\128\153\229\156\136\231\129\171\230\183\161\228\184\128\233\187\158\239\188\140\228\186\186\230\137\141\231\156\139\229\190\151\230\184\133
    if lv >= 3 then FX.skin(p, sty, life + (c.keep or 0) + 0.25, 0.42 + lv * 0.055, { inn = 0.12, out = 0.5 }) end
    FX.ring(x, y, z, 0.2, r * 1.35, 0.5, sty.c, 0, 0.9)
    FX.bits(x, y, z, sty, { n = 6 + lv, r = r * 0.7, sp = 0.3, vz = 150, g = -40, up = 8, size = 17, life = 1.0 })
    FX.light(x, y, z, sty.c, 4 + lv * 0.6, 0.45)
    FX.sound("cast")
end
ES.castCircle = castCircle

-- =====================================================================
-- 1 \233\163\155\229\189\136
-- =====================================================================
local LOOK = {}
-- \232\131\189\233\135\143\231\144\131 / \231\129\171\231\144\131
LOOK.orb = function(c, a, sx, sy, dx, dy, t)
    local sty, q = c.S, a.size
    if sty.black then spr(T.dark, sx, sy, q * 1.5, q * 1.5, 0, 0, 0, 0, 0.9, 1) end
    spr(T.glow, sx, sy, q * 3, q * 3, 0, sty.c[1], sty.c[2], sty.c[3], 0.75)
    spr(T.swirl, sx, sy, q * 1.6, q * 1.6, -t * 14, sty.c[1], sty.c[2], sty.c[3], 1, 0)
    spr(T.glow, sx, sy, q * 1.35, q * 1.35, 0, sty.k[1], sty.k[2], sty.k[3], 1)
    spr(T.flare, sx, sy, q * 2.6, q * 2.6, t * 3, sty.k[1], sty.k[2], sty.k[3], 0.55)
    if sty.elec then spr(T.arc, sx, sy, q * 2.6, q * 1.1, t * 17, sty.k[1], sty.k[2], sty.k[3], 0.9, floor(t * 30) % 8) end
end
LOOK.blade = function(c, a, sx, sy, dx, dy, t)       -- \229\138\141\230\176\163\227\128\129\233\162\168\229\136\131
    local sty, q = c.S, a.size * 4.2
    local r = sang(dx, dy)
    spr(T.slash, sx, sy, q, q, r, sty.c[1], sty.c[2], sty.c[3], 1, 0); spr(T.slash, sx, sy, q * 1.12, q * 1.1, r, sty.c[1], sty.c[2], sty.c[3], 0.5, 1)
    spr(T.slashcore, sx, sy, q, q, r, sty.k[1], sty.k[2], sty.k[3], 1, 0); spr(T.glow, sx, sy, q, q, 0, sty.c[1], sty.c[2], sty.c[3], 0.3)
end
local function armsLook(f)
    return function(c, a, sx, sy, dx, dy, t)
        local sty, q = c.S, a.size * 3.4
        local r = sang(dx, dy)
        streak(sx - cos(r) * q * 0.6, sy - sin(r) * q * 0.6, q * 2.6, q * 0.42, r, sty.c, 0.9)
        spr(T.arms, sx, sy, q * 0.5, q, r + pi / 2, 0.55 + sty.c[1] * 0.45, 0.55 + sty.c[2] * 0.45, 0.55 + sty.c[3] * 0.45, 1, f)
        spr(T.glow, sx, sy, q * 1.1, q * 1.1, 0, sty.c[1], sty.c[2], sty.c[3], 0.5)
    end
end
LOOK.sword, LOOK.spear, LOOK.arrow, LOOK.dagger, LOOK.scythe, LOOK.hammer = armsLook(0), armsLook(2), armsLook(3), armsLook(7), nil, nil
local function spinArms(f)
    return function(c, a, sx, sy, dx, dy, t)
        local sty, q = c.S, a.size * 3
        spr(T.arms, sx, sy, q * 0.5, q, t * 16, 0.6 + sty.c[1] * 0.4, 0.6 + sty.c[2] * 0.4, 0.6 + sty.c[3] * 0.4, 1, f)
        spr(T.slash, sx, sy, q * 1.25, q * 1.25, t * 16, sty.c[1], sty.c[2], sty.c[3], 0.8, 3); spr(T.glow, sx, sy, q, q, 0, sty.c[1], sty.c[2], sty.c[3], 0.4)
    end
end
LOOK.scythe, LOOK.axe, LOOK.hammer = spinArms(4), spinArms(5), spinArms(6)
LOOK.ice = function(c, a, sx, sy, dx, dy, t)
    local sty, q = c.S, a.size * 3
    local r = sang(dx, dy)
    spr(T.crystal, sx, sy, q * 0.5, q, r + pi / 2, 0.78, 0.94, 1, 1, a.f); spr(T.glow, sx, sy, q * 1.3, q * 1.3, 0, sty.c[1], sty.c[2], sty.c[3], 0.6)
end
LOOK.boulder = function(c, a, sx, sy, dx, dy, t)
    local sty, q = c.S, a.size * 2.2
    local s = sty.solid or { 0.62, 0.50, 0.40 }
    spr(T.boulder, sx, sy, q, q, t * 7, s[1], s[2], s[3], 1, a.f % 4); spr(T.glow, sx, sy, q * 1.8, q * 1.8, 0, sty.c[1], sty.c[2], sty.c[3], 0.45)
end
local function bitLook(f, k)
    return function(c, a, sx, sy, dx, dy, t)
        local sty, q = c.S, a.size * (k or 1.5)
        spr(T.bits, sx, sy, q, q, t * 15, sty.k[1], sty.k[2], sty.k[3], 1, f); spr(T.glow, sx, sy, q * 1.9, q * 1.9, 0, sty.c[1], sty.c[2], sty.c[3], 0.7)
    end
end
LOOK.star, LOOK.card, LOOK.skull, LOOK.note, LOOK.feather, LOOK.shard, LOOK.coin, LOOK.needle = bitLook(58), bitLook(59), bitLook(15, 2), bitLook(12), bitLook(9, 1.7), bitLook(6, 1.2), bitLook(60, 1.1), bitLook(57, 1.4)
local function beastLook(f)
    return function(c, a, sx, sy, dx, dy, t)
        local right = dx - dy > 0
        local r = sang(dx, dy)
        FX.beast(f, sx, sy, a.size * 4, f == 0 and (right and r * 0.5 or (r > 0 and r - pi or r + pi) * 0.5) or (f == 1 and r + pi / 2 or 0), c.S, 1, f == 0 and right and -1 or 1)
    end
end
LOOK.dragon, LOOK.ghosthead = beastLook(0), beastLook(2)
-- \231\171\139\233\171\148\231\154\132\233\179\179\229\135\176\239\188\154\230\139\141\232\145\151\231\191\133\232\134\128\233\163\155\239\188\140\232\178\188\229\156\150\232\163\161\233\160\173\230\156\157\229\183\166
local function bird(sx, sy, size, dx, dy, sty, a, t, light)
    local ang = sang(dx, dy)
    local right = cos(ang) > 0
    local rot = (right and ang or (ang > 0 and ang - pi or ang + pi)) * 0.7
    local c, f, w = sty.c, floor(t * 13) % 6, size * 6.6
    if light then spr(T.phoenix, sx, sy, right and -w or w, w * 0.8, rot, c[1], c[2], c[3], a * 0.34, f); spr(T.glow, sx, sy, w * 0.9, w * 0.7, rot, c[1], c[2], c[3], a * 0.36)
    else spr(T.phoenix, sx, sy, right and -w or w, w * 0.8, rot, 0.20 + c[1] * 0.80, 0.20 + c[2] * 0.80, 0.20 + c[3] * 0.80, a, f) end
end
LOOK.phoenix = function(c, a, sx, sy, dx, dy, t) bird(sx, sy, a.size, dx, dy, c.S, 1, t, true) end
-- \231\171\139\233\171\148\231\154\132\230\137\139\230\142\140\239\188\136\232\178\188\229\156\150\232\163\161\230\137\139\230\140\135\230\156\157\228\184\139\239\188\137\239\188\154\229\175\166\233\171\148\231\148\168\230\153\174\233\128\154\230\183\183\229\144\136\239\188\140\229\164\150\233\157\162\231\150\138\228\184\128\229\177\164\229\133\137
local function hand(sx, sy, size, rot, sty, a, light)
    local c = sty.c
    if light then spr(T.palm, sx, sy, size, size, rot, c[1], c[2], c[3], a * 0.35, 0); spr(T.glow, sx, sy, size * 1.5, size * 1.5, 0, c[1], c[2], c[3], a * 0.45)
    else spr(T.palm, sx, sy, size, size, rot, 0.36 + c[1] * 0.64, 0.36 + c[2] * 0.64, 0.36 + c[3] * 0.64, a, 0) end
end
local function palmRot(dx, dy) return pi + (dx - dy) * 0.22 end                       -- \230\142\168\229\135\186\229\142\187\231\154\132\228\184\128\230\142\140\239\188\154\230\137\139\230\140\135\230\156\157\228\184\138\239\188\140\229\190\174\229\190\174\229\130\190\229\144\145\233\163\155\231\154\132\230\150\185\229\144\145
LOOK.palm = function(c, a, sx, sy, dx, dy) hand(sx, sy, a.size * 4.2, palmRot(dx, dy), c.S, 1, true) end
local LOOKN = { orb = _L("\232\131\189\233\135\143\229\189\136", 2792), blade = _L("\229\138\141\230\176\163", 2793), sword = _L("\233\163\155\229\138\141", 2794), spear = _L("\233\149\183\230\167\141", 2795), arrow = _L("\231\174\173", 2796), dagger = _L("\233\163\155\229\136\128", 2797), scythe = _L("\229\155\158\230\151\139\233\144\174", 2798), axe = _L("\233\163\155\230\150\167", 2799), hammer = _L("\229\183\168\233\140\152", 2800), ice = _L("\229\134\176\233\140\144", 2801), boulder = _L("\229\183\168\231\159\179", 2802), star = _L("\230\137\139\232\163\161\229\138\141", 2803),
    card = _L("\233\163\155\231\137\140", 2804), skull = _L("\230\128\168\233\157\136", 2805), note = _L("\233\159\179\230\179\162\229\189\136", 2806), feather = _L("\229\133\137\231\190\189", 2807), shard = _L("\231\162\142\230\153\182", 2808), coin = _L("\233\135\145\229\185\163", 2809), needle = _L("\229\133\137\233\135\157", 2810), dragon = _L("\229\183\168\233\190\141", 2811), phoenix = _L("\233\179\179\229\135\176", 2812), ghosthead = _L("\233\172\188\233\166\150", 2813), palm = _L("\229\183\168\230\142\140", 2814) }
local SOLIDLOOK = { sword = true, spear = true, arrow = true, dagger = true, scythe = true, axe = true, hammer = true, ice = true, boulder = true }
-- \231\153\188\229\176\132\228\184\128\231\153\188\227\128\130o\239\188\154look, spd, range, size, dmg, r, pierce, homing, wide\239\188\136\231\162\176\230\146\158\229\175\172\229\186\166\239\188\137
local function shoot(c, x, y, dir, o)
    local sty = c.S
    local dx, dy = cos(dir), sin(dir)
    local look = LOOK[o.look or "orb"] or LOOK.orb
    local hitR = o.wide or 0.75
    local once = {}
    local a = { life = (o.range or 16) / o.spd + 0.05, x = x, y = y, size = o.size or 26, f = rint(8) - 1, trail = 0, gone = 0 }
    local solid = SOLIDLOOK[o.look]
    local up0 = o.up or 72
    -- \233\190\141\239\188\154\231\171\139\233\171\148\231\154\132\233\160\173\229\146\140\228\184\128\231\175\128\231\175\128\231\154\132\232\186\171\229\173\144\239\188\140\230\178\191\232\145\151\233\163\155\233\129\142\231\154\132\232\183\175\230\184\184\229\139\149
    local wyrm, dsize = o.look == "dragon", (o.size or 46) * 2.2
    local function path(s) local P = {}; for i, q in ipairs(s.tr) do local sx, sy = at(q[1], q[2], c.z, q[3]); P[i] = { sx, sy } end return P end
    local paint = function(s, k, t) local sx, sy = at(s.x, s.y, c.z, up0); look(c, s, sx, sy, dx, dy, t) end
    if solid or sty.black then a.w0 = nil end
    a.w1 = paint
    if o.look == "phoenix" then a.w0 = function(s, k, t) local sx, sy = at(s.x, s.y, c.z, up0); bird(sx, sy, s.size, dx, dy, sty, 1, t) end end
    if o.look == "palm" then a.w0 = function(s) local sx, sy = at(s.x, s.y, c.z, up0); hand(sx, sy, s.size * 4.2, palmRot(dx, dy), sty, 1) end end
    if wyrm then
        a.tr = {}
        for i = 0, 6 do a.tr[i + 1] = { x - dx * i * 0.35, y - dy * i * 0.35, up0 } end
        a.w0 = function(s, k, t) FX.dragon(path(s), dsize, sty, min(1, t * 6), t) end
        a.w1 = function(s, k, t) FX.dragon(path(s), dsize, sty, min(1, t * 6), t, true) end
    end
    local car0 = ES.phys and ES.phys.carAt(x, y, c.z)
    if car0 then once[car0] = true end                    -- \232\178\188\232\145\151\232\187\138\231\171\153\231\154\132\230\153\130\229\128\153\239\188\140\228\184\141\232\166\129\228\184\128\229\135\186\230\137\139\229\176\177\230\137\147\229\156\168\232\135\170\229\183\177\232\186\171\233\130\138\231\154\132\232\187\138\228\184\138
    a.step = function(s, dt)
        if o.homing then
            local best = Z.near(s.x, s.y, c.z, 7, 1)[1]
            if best and not once[best.z] then
                local want = atan2(best.y - s.y, best.x - s.x)
                local d = want - dir
                while d > pi do d = d - TAU end
                while d < -pi do d = d + TAU end
                dir = dir + ES.clamp(d, -6 * dt, 6 * dt); dx, dy = cos(dir), sin(dir)
            end
        end
        local mv = o.spd * dt
        local nx, ny = s.x + dx * mv, s.y + dy * mv
        if (floor(nx) ~= floor(s.x) or floor(ny) ~= floor(s.y)) and not o.ghost and Z.wall(s.x, s.y, nx, ny, c.z) then
            local lv = c.s.t or 4
            -- \232\131\189\232\178\171\231\169\191\231\154\132\239\188\136\229\138\141\230\176\163\227\128\129\229\183\168\233\190\141\239\188\137\229\190\158 A \231\180\154\232\181\183\231\155\180\230\142\165\229\136\135\233\150\139\231\137\134\231\185\188\231\186\140\233\163\155\239\188\140\229\136\165\231\154\132\230\146\158\228\184\138\229\176\177\231\130\184
            if not (o.pierce == true and lv >= 6 and ES.phys and ES.phys.breakAt(nx, ny, c.z, max(1.1, hitR), lv, 8) > 0) then s.dead = true; s.bang = true; s.hitWall = true; return end
        end
        -- \230\146\158\228\184\138\232\187\138\232\186\171\239\188\154\230\156\131\231\130\184\231\154\132\231\149\182\229\160\180\231\130\184\239\188\140\228\184\141\230\156\131\231\130\184\231\154\132\229\129\156\228\184\139\228\190\134\239\188\140\232\131\189\232\178\171\231\169\191\231\154\132\230\138\138\232\187\138\230\146\158\230\173\170\231\185\188\231\186\140\233\163\155
        local car = ES.phys and not o.ghost and ES.phys.carAt(nx, ny, c.z)
        if car and not once[car] then
            once[car] = true
            ES.phys.hitCar(car, nx, ny, dx, dy, min(6, 0.4 + (o.dmg or 0) * c.w * 0.22), c.s.t or c.lv)
            FX.sparks(nx, ny, c.z, { c = { 1, 0.75, 0.35 }, k = { 1, 0.95, 0.8 } }, 7, 1.6); FX.burst(nx, ny, c.z, up0 * 0.7, 110, sty.k, 0.2); FX.sound("impact", nx, ny, c.z)
            if not o.pierce then s.x, s.y = nx, ny; s.dead = true; s.bang = true; return end
        end
        -- \229\176\190\229\183\180
        s.trail = s.trail - dt
        if s.trail <= 0 then
            s.trail = 0.022
            local tx, ty = s.x + rnd(-0.1, 0.1), s.y + rnd(-0.1, 0.1)
            if sty.flame then
                FX.p(col({ tex = T.boom, anim = 28, x = tx, y = ty, z = c.z, up = up0, life = 0.34, s0 = s.size * 2.4, s1 = s.size * 3.4, rot = rnd(0, TAU), a = 0.8 }, sty.c))
                FX.p(col({ tex = T.boomcore, anim = 26, x = tx, y = ty, z = c.z, up = up0, life = 0.26, s0 = s.size * 2, s1 = s.size * 2.4, rot = rnd(0, TAU), a = 0.8 }, sty.k))
            else FX.p(col({ tex = T.glow, x = tx, y = ty, z = c.z, up = up0, life = 0.3, s0 = s.size * 1.5, s1 = 4, a = 0.65 }, sty.c)) end
            if ZombRand(2) == 0 then FX.bits(tx, ty, c.z, sty, { n = 1, sp = 0.6, vz = 20, g = 90, up = up0, size = s.size * 0.5, life = 0.5 }) end
        end
        for _, t in ipairs(Z.line(s.x, s.y, nx, ny, c.z, hitR)) do
            if not once[t.z] then
                once[t.z] = true
                if (o.r or 0) > 0 and not o.pierce then s.x, s.y = t.x, t.y; s.dead = true; s.bang = true; return end
                Z.hurt(t.z, o.dmg * c.w, { src = { x = s.x - dx, y = s.y - dy }, push = o.push, down = o.down, st = c.s.st, sec = c.s.stSec, pow = c.w, c = sty.k })
                FX.burst(t.x, t.y, c.z, 66, 85, sty.k, 0.18)
                FX.bits(t.x, t.y, c.z, sty, { n = 4, sp = 2.5, vz = 90, up = 66, size = 14, life = 0.4 })
                s.gone = s.gone + 1
                if not o.pierce or type(o.pierce) == "number" and s.gone >= o.pierce then s.dead = true; return end
            end
        end
        s.x, s.y = nx, ny
        if wyrm then table.insert(s.tr, 1, { nx, ny, up0 + sin(s.t * 11) * 22 }); s.tr[70] = nil end
    end
    a.done = function(s)
        if wyrm then                                   -- \230\149\163\230\136\144\229\133\137\239\188\140\228\184\141\230\152\175\228\184\128\228\184\139\229\173\144\230\178\146\228\186\134
            local P = path(s)
            FX.add({ life = 0.45, w0 = function(q, k, t) FX.dragon(P, dsize * (1 + k * 0.12), sty, (1 - k) ^ 2, t) end, w1 = function(q, k, t) FX.dragon(P, dsize * (1 + k * 0.12), sty, 1 - k, t, true) end })
            for i = 1, #s.tr, 9 do FX.bits(s.tr[i][1], s.tr[i][2], c.z, sty, { n = 4, r = 0.4, sp = 1.5, vz = 90, up = s.tr[i][3], size = 16, life = 0.7 }) end
        end
        if (o.r or 0) > 0 then
            impact(c, s.x, s.y, o.r, o.big)
            area(c, s.x, s.y, o.r, o.dmg, { push = o.push or 1.2 + o.r * 0.55, down = o.down ~= false })
            crash(c, s.x + dx * 0.4, s.y + dy * 0.4, o.r)
        else
            FX.burst(s.x, s.y, c.z, up0, 90, sty.c, 0.2)
            if s.hitWall and (o.dmg or 0) >= 1 then crash(c, s.x + dx * 0.5, s.y + dy * 0.5, 1) end
        end
    end
    return FX.add(a)
end
ES.shoot = shoot
K.proj = {
    cast = function(c)
        local s = c.s
        castPose(c, s.big)
        local LS = { dragon = "roar", phoenix = "roar", blade = "sever", arrow = "arrow", dagger = "slash", spear = "whoosh", ghosthead = "ghost", card = "arrow" }
        if LS[s.look] then FX.sound(LS[s.look]) end
        local n, sp = s.n or 1, (s.spread or 0) * pi / 180
        local o = { look = s.look, spd = s.spd or 17, range = (s.range or 16) * c.rg, size = s.size, dmg = s.dmg, r = s.r and s.r * c.rg ^ 0.5, pierce = s.pierce, homing = s.homing, push = s.push, down = s.down, wide = s.wide, big = s.big, up = s.up, ghost = s.ghost }
        local go = function(i)
            local d = c.dir
            if s.gap then local x, y, dir = ES.aimNow(c); d = dir end
            local ang = n > 1 and sp > 0 and (s.gap and rnd(-0.5, 0.5) * sp or (i - (n + 1) / 2) * sp / max(1, n - 1)) or 0
            local px, py = c.p:getX() + cos(d) * 0.5, c.p:getY() + sin(d) * 0.5
            if c.hx and (i == 1 or not s.gap) then px, py = c.hx, c.hy end                -- \229\190\158\230\137\139\228\184\138\233\163\155\229\135\186\229\142\187
            shoot(c, px, py, d + ang, o)
            if s.gap and i > 1 and i % 2 == 1 then FX.sound("arrow") end
        end
        if s.gap then ES.every(s.gap, n, go) else for i = 1, n do go(i) end end
    end,
    txt = function(s, w)
        local n = s.n or 1
        local t = (n > 1 and _L("\229\176\132\229\135\186 ", 2815) .. n .. _L(" \231\153\188", 5882) or _L("\229\176\132\229\135\186\228\184\128\231\153\188", 2816)) .. (s.lookName or LOOKN[s.look or "orb"])
        t = t .. ((s.r or 0) > 0 and _L("\239\188\140\230\137\147\228\184\173\229\190\140\231\130\184\233\150\139\239\188\140", 2817) .. N(s.r) .. _L(" \230\160\188\229\133\167\229\130\183\229\174\179 ", 2818) or _L("\239\188\140\230\175\143\231\153\188\229\130\183\229\174\179 ", 2819)) .. D(s, w)
        return t .. (s.pierce and _L("\239\188\140\232\131\189\232\178\171\231\169\191\228\184\128\230\149\180\230\142\146", 2820) or "") .. (s.homing and _L("\239\188\140\232\135\170\229\139\149\232\191\189\232\185\164", 2821) or "") .. stText(s)
    end,
}

-- =====================================================================
-- 2 \232\161\157\230\147\138\231\146\176\239\188\154\228\187\165\232\135\170\229\183\177\231\130\186\228\184\173\229\191\131\231\130\184\233\150\139
-- =====================================================================
local function nova(c, x, y, r, dmg, o)
    o = o or {}
    local sty, z = c.S, c.z
    FX.circle(x, y, z, r * 0.8, 0.8, sty, { spin = 3 })
    FX.ring(x, y, z, 0.2, r * 1.1, 0.5, sty.c, 1, 1); FX.ring(x, y, z, 0.2, r * 1.15, 0.42, sty.k, 0, 1); FX.ring(x, y, z, 0.2, r, 0.6, sty.c, 2, 0.8)
    FX.burst(x, y, z, 40, 200 + r * 40, sty.k, 0.3)
    FX.bits(x, y, z, sty, { n = 12 + r * 3, sp = r * 1.8, vz = 190, g = 420, up = 30, size = 17, life = 0.8 })
    ES.after(0.10, function() flourish(x, y, z, r, sty, floor(6 + r * 1.5)) end)
    FX.light(x, y, z, sty.c, r + 5, 0.3); FX.shake(3 + r, 0.35); FX.flash(sty.c, 0.10, 0.18)
    FX.sound(o.snd or sty.s[2]); FX.sound("burst")
    if not c.auto or (c.lv or 0) >= 7 then crash(c, x, y, r * 0.8) end
    -- \231\148\177\232\191\145\229\136\176\233\129\160\228\190\157\230\172\161\230\137\147\229\136\176
    for _, t in ipairs(Z.near(x, y, z, r)) do
        ES.after(sqrt(t.d) / r * 0.22, function() Z.hurt(t.z, dmg * c.w, { src = { x = x, y = y }, push = o.push or c.s.push or 1.6 + r * 0.28, down = o.down ~= false, st = c.s.st, sec = c.s.stSec, pow = c.w, c = sty.k }) end)
    end
end
ES.nova = nova
K.nova = {
    cast = function(c) castPose(c, true); nova(c, c.x, c.y, c.s.r * c.rg, c.s.dmg) end,
    txt = function(s, w) return _L("\228\187\165\232\135\170\229\183\177\231\130\186\228\184\173\229\191\131\231\136\134\231\153\188\239\188\140", 2822) .. N(s.r) .. _L(" \230\160\188\229\133\167\231\154\132\230\174\173\229\177\141\229\133\168\233\131\168\233\156\135\233\163\155\239\188\140\229\130\183\229\174\179 ", 2823) .. D(s, w) .. stText(s) end,
}

-- =====================================================================
-- 3 \229\153\180\229\176\132\239\188\154\230\137\135\229\189\162\230\140\129\231\186\140\229\153\180\239\188\140\232\183\159\232\145\151\233\188\160\230\168\153\232\189\137
-- =====================================================================
K.cone = {
    cast = function(c)
        local s, sty = c.s, c.S
        castPose(c, true)
        local r, half = s.r * c.rg, (s.deg or 50) * pi / 360
        local nxt, nd, snd = 0, 0, 0
        local jd = c.dir
        -- \229\190\158\230\137\139\232\163\161\229\153\180\229\135\186\228\190\134\231\154\132\228\184\128\233\129\147\228\184\187\230\181\129\239\188\140\230\149\163\233\150\139\231\154\132\233\131\168\229\136\134\229\143\166\229\164\150\230\146\146\231\178\146\229\173\144
        if sty.flame or sty.mist then FX.add({ life = s.sec * c.tm + 0.1, w1 = function(o, k, t)
            local v = fade(o, 0.12, 0.2)
            local x, y, z = c.p:getX(), c.p:getY(), c.p:getZ()
            local mx, my, mu = ES.muzzle(c.p, jd)
            local ax, ay = at(mx, my, z, mu)
            local bx, by = at(x + cos(jd) * r, y + sin(jd) * r, z, 60)
            local L, ro = sqrt((bx - ax) ^ 2 + (by - ay) ^ 2), sang(cos(jd), sin(jd)) + pi / 2
            if sty.flame then
                for i = 0, 2 do
                    local f, q = floor(t * 30 + i * 11) % 32, (i - 1) * half * 0.55 + sin(t * 17 + i * 2) * 0.05
                    spr(T.flame, ax, ay, L * 0.42, L * 0.98 * v, ro + q, sty.c[1], sty.c[2], sty.c[3], 0.85, f, 1); spr(T.flamecore, ax, ay, L * 0.30, L * 0.74 * v, ro + q, sty.k[1], sty.k[2], sty.k[3], 0.75, f, 1)
                end
            else
                for i = 0, 2 do spr(T.tornadocore, ax, ay, L * 0.44, L * 0.9 * v, ro + (i - 1) * half * 0.5, sty.c[1], sty.c[2], sty.c[3], 0.35, floor(t * 24 + i * 5) % 16, 1) end
            end
            spr(T.glow, ax, ay, 90, 90, 0, sty.k[1], sty.k[2], sty.k[3], v)
        end }) end
        ES.during(s.sec * c.tm, function(dt, t)
            local tx, ty, dir = ES.aimNow(c)
            jd = dir
            local x, y, z = c.p:getX(), c.p:getY(), c.p:getZ()
            c.p:faceLocationF(tx, ty)
            if t >= snd then snd = t + 1.1; FX.sound(sty.flame and "flame" or sty.s[1]) end
            while nxt <= t do
                nxt = nxt + 0.03
                local a, v = dir + rnd(-half, half), r / 0.55 * rnd(0.75, 1.05)
                local bx, by, bu = ES.muzzle(c.p, dir)
                bx, by = bx + cos(dir) * 0.12, by + sin(dir) * 0.12
                if sty.flame then
                    FX.p(col({ tex = T.boom, anim = 28, x = bx, y = by, z = z, up = 66, vx = cos(a) * v, vy = sin(a) * v, vz = rnd(-20, 40), life = 0.6, s0 = 34, s1 = 250, rot = rnd(0, TAU), vr = rnd(-3, 3), a = 1 }, sty.c))
                    FX.p(col({ tex = T.boomcore, anim = 26, x = bx, y = by, z = z, up = 66, vx = cos(a) * v, vy = sin(a) * v, life = 0.42, s0 = 26, s1 = 150, rot = rnd(0, TAU), a = 1 }, sty.k))
                elseif sty == S.sonic or sty == S.wind or sty == S.force then
                    if ZombRand(4) == 0 then
                        local q = { life = 0.5, x = bx, y = by }
                        q.w1 = function(o, k) local sx, sy = at(bx + cos(dir) * r * k, by + sin(dir) * r * k, z, 66); local w = 60 + 330 * k; local ro = sang(cos(dir), sin(dir)); spr(T.slash, sx, sy, w * 0.8, w, ro, sty.c[1], sty.c[2], sty.c[3], (1 - k), 1); spr(T.slashcore, sx, sy, w * 0.8, w, ro, sty.k[1], sty.k[2], sty.k[3], (1 - k) * 0.8, 1) end
                        FX.add(q)
                    end
                    FX.bits(bx, by, z, sty, { n = 1, sp = v * 0.8, vz = 20, up = 66, size = 16, life = 0.5 })
                else
                    FX.p(col({ tex = T.mist, f = rint(4) - 1, x = bx, y = by, z = z, up = 60, vx = cos(a) * v, vy = sin(a) * v, vz = rnd(-20, 30), life = 0.65, s0 = 40, s1 = 240, h = 0.75, rot = rnd(0, TAU), a = 0.6, add = false }, sty.mist or sty.c))
                    FX.p(col({ tex = T.glow, x = bx, y = by, z = z, up = 60, vx = cos(a) * v, vy = sin(a) * v, life = 0.5, s0 = 26, s1 = 110, a = 0.35 }, sty.c))
                    local f = sty.bits[rint(#sty.bits)]
                    FX.p(col({ tex = T.bits, f = f, x = bx, y = by, z = z, up = 66, vx = cos(a) * v * 1.05, vy = sin(a) * v * 1.05, vz = rnd(-10, 60), g = 120, life = 0.6, s0 = 20, s1 = 8, rot = rnd(0, TAU), vr = 8, add = f == 57 or f == 56 }, sty.k))
                end
            end
            while nd <= t do
                nd = nd + 0.25
                for _, o in ipairs(Z.cone(x, y, z, dir, half * 1.15, r)) do
                    if not Z.wall(x, y, o.x, o.y, z) then Z.hurt(o.z, s.dps * 0.25 * c.w, { src = { x = x, y = y }, push = s.push, dot = not s.push, st = s.st, sec = s.stSec, pow = c.w, c = sty.k }) end
                end
                for i = 1, 3 do dent(c, x + cos(dir) * r * i * 0.3, y + sin(dir) * r * i * 0.3, 0.6 + r * i * 0.3 * sin(half), 0.28) end
            end
            return c.p:isDead()
        end)
    end,
    txt = function(s, w) return _L("\230\156\157\233\188\160\230\168\153\230\150\185\229\144\145\230\140\129\231\186\140\229\153\180\229\176\132 ", 2824) .. N(s.sec) .. _L(" \231\167\146\239\188\140\230\137\147\229\136\176 ", 2825) .. N(s.r) .. _L(" \230\160\188\233\129\160\239\188\140\230\175\143\231\167\146\229\130\183\229\174\179 ", 2826) .. D(s, w, "dps") .. stText(s) end,
}

-- =====================================================================
-- 4 \229\133\137\231\130\174
-- =====================================================================
K.beam = {
    cast = function(c)
        local s, sty = c.s, c.S
        castPose(c, true)
        local rg, w = s.range * c.rg, (s.width or 70)
        local ex, ey, nd, snd, dir, nb = c.tx, c.ty, 0, 0, c.dir, 0.1
        local a = FX.add({ life = s.sec * c.tm, w1 = function(o, k, t)
            local on = fade(o, 0.08, 0.18)
            local x, y, z = c.p:getX(), c.p:getY(), c.p:getZ()
            local hx, hy, hu = ES.palm(c.p, dir)
            local ax, ay = at(hx + cos(dir) * 0.06, hy + sin(dir) * 0.06, z, hu)
            local bx, by = at(ex, ey, z, 60)
            local q = w * on * (1 + sin(t * 40) * 0.06)
            -- \233\161\143\232\137\178\230\183\186\231\154\132\229\133\131\231\180\160\231\150\138\229\185\190\229\177\164\229\176\177\231\153\189\230\136\144\228\184\128\231\137\135\239\188\154\230\140\137\233\161\143\232\137\178\230\183\177\230\183\186\229\163\147\228\184\128\229\163\147\239\188\140\229\133\137\230\157\159\229\164\150\229\156\136\230\137\141\231\149\153\229\190\151\228\189\143\229\133\131\231\180\160\231\154\132\233\161\143\232\137\178
            local L = min(1, 1.35 / (sty.c[1] + sty.c[2] + sty.c[3]))
            local r, g, b2 = sty.c[1] * (0.55 + 0.45 * L), sty.c[2] * (0.55 + 0.45 * L), sty.c[3]
            flow(T.beam, ax, ay, bx, by, q * 2.6, r, g, b2, on * 0.50 * L, 0, t, 5)
            flow(T.beam, ax, ay, bx, by, q * 1.7, r, g, b2, on * 0.85 * L, 1, t, 9)
            flow(T.beam, ax, ay, bx, by, q * 1.15, r, g, b2, on * 0.80 * L, 0, t, 7)
            flow(T.beamcore, ax, ay, bx, by, q * 0.80, sty.k[1], sty.k[2], sty.k[3], on * (0.55 + 0.45 * L), 0, t, 7)
            spr(T.flare, ax, ay, q * 2.6, q * 2.6, t * 6, sty.k[1], sty.k[2], sty.k[3], on * 0.8)
            spr(T.glow, ax, ay, q * 2.6, q * 2.6, 0, sty.c[1], sty.c[2], sty.c[3], on * 0.7)
            spr(T.glow, bx, by, q * 3.6, q * 3.6, 0, sty.c[1], sty.c[2], sty.c[3], on); spr(T.flare, bx, by, q * 2.6, q * 2.6, -t * 5, sty.k[1], sty.k[2], sty.k[3], on)
        end })
        ES.during(s.sec * c.tm, function(dt, t)
            local tx, ty, d = ES.aimNow(c)
            dir = d
            local x, y, z = c.p:getX(), c.p:getY(), c.p:getZ()
            c.p:faceLocationF(tx, ty)
            ex, ey = x + cos(d) * rg, y + sin(d) * rg
            for i = 1, floor(rg) do local qx, qy = x + cos(d) * i, y + sin(d) * i; if Z.wall(x, y, qx, qy, z) then
                ex, ey = qx, qy
                if t >= nb then nb = t + ((s.t or 4) >= 8 and 0.06 or 0.22); crash(c, qx, qy, 1.3, 4) end
                break
            end end
            if t >= snd then snd = t + 1.15; FX.sound("laser") end
            FX.bits(ex, ey, z, sty, { n = 1, sp = 4, vz = 130, up = 50, size = 17, life = 0.4 })
            while nd <= t do
                nd = nd + 0.15
                -- \229\133\137\230\157\159\230\142\131\229\136\176\231\154\132\232\187\138\228\184\128\231\155\180\232\162\171\229\190\128\229\164\150\230\142\168
                if ES.phys then
                    local got = {}
                    for i = 1, floor(rg) do
                        local qx, qy = x + cos(d) * i, y + sin(d) * i
                        if (qx - x) ^ 2 + (qy - y) ^ 2 > (ex - x) ^ 2 + (ey - y) ^ 2 + 0.3 then break end
                        local v = ES.phys.carAt(qx, qy, z)
                        if v and not got[v] then got[v] = true; ES.phys.hitCar(v, qx, qy, cos(d), sin(d), 0.35 + (s.t or 4) * 0.08, s.t or c.lv); FX.bits(qx, qy, z, sty, { n = 3, sp = 4, vz = 150, up = 50, size = 15, life = 0.4 }) end
                    end
                end
                for _, o in ipairs(Z.line(x, y, ex, ey, z, 0.55 + w / 150)) do Z.hurt(o.z, s.dps * 0.15 * c.w, { src = { x = x, y = y }, dot = true, push = nil, st = s.st, sec = s.stSec, pow = c.w, c = sty.k }) end
                FX.shake(1.6, 0.2)
            end
            return c.p:isDead()
        end, function() FX.stop(a, 0.15) end)
    end,
    txt = function(s, w) return _L("\230\148\190\229\135\186\228\184\128\233\129\147\229\133\137\230\157\159 ", 2827) .. N(s.sec) .. _L(" \231\167\146\239\188\140\232\183\159\232\145\151\233\188\160\230\168\153\230\142\131\239\188\140\229\176\132\231\168\139 ", 2828) .. N(s.range) .. _L(" \230\160\188\239\188\140\232\178\171\231\169\191\232\183\175\228\184\138\231\154\132\228\184\128\229\136\135\239\188\140\230\175\143\231\167\146\229\130\183\229\174\179 ", 2829) .. D(s, w, "dps") .. stText(s) end,
}

-- =====================================================================
-- 5 \232\144\189\233\155\183 / \229\133\137\230\159\177\239\188\154\229\138\136\228\184\128\231\137\135
-- =====================================================================
local function pickIn(c, x, y, r, used)
    local l = Z.near(x, y, c.z, r)
    local n = #l
    if n > 0 then for _ = 1, 4 do local t = l[rint(n)]; if not used[t.z] then used[t.z] = true; return t.x, t.y end end; if ZombRand(3) > 0 then local t = l[rint(n)]; return t.x, t.y end end
    local a, d = rnd(0, TAU), sqrt(ZombRandFloat(0, 1)) * r
    return x + cos(a) * d, y + sin(a) * d
end
K.bolt = {
    cast = function(c)
        local s, sty = c.s, c.S
        castPose(c, true)
        local x, y, r = c.tx, c.ty, (s.r or 2) * c.rg
        local n, used = s.n or 1, {}
        FX.circle(x, y, c.z, max(1.4, r), (s.gap or 0.12) * n + 0.7, sty, {})
        ES.after(0.22, function()
            ES.every(s.gap or 0.12, n, function(i)
                local px, py = x, y
                if n > 1 then px, py = pickIn(c, x, y, r, used) end
                if s.pillar then FX.pillar(px, py, c.z, 80 + (s.area or 1.4) * 30, 760, 0.55, sty); FX.ring(px, py, c.z, 0.1, (s.area or 1.4) * 1.3, 0.4, sty.c, 2, 0.9); FX.bits(px, py, c.z, sty, { n = 6, sp = 3, vz = 180, size = 17 }); FX.shake(3, 0.2); if i % 2 == 1 then FX.sound(sty.s[2], px, py, c.z) end
                else FX.strike(px, py, c.z, sty, s.scale or 1, i % 2 == 0) end
                area(c, px, py, (s.area or 1.4), s.dmg, { push = 1.8, down = true })
                if i <= 14 then crash(c, px, py, (s.area or 1.4) * 0.9) end
            end)
        end)
    end,
    txt = function(s, w) return _L("\229\156\168\233\188\160\230\168\153\232\153\149\229\143\172\228\190\134 ", 2830) .. (s.n or 1) .. (s.pillar and _L(" \233\129\147\229\133\137\230\159\177", 2831) or _L(" \233\129\147\229\164\169\233\155\183", 2832)) .. _L("\239\188\140\229\176\136\230\140\145\230\174\173\229\177\141\232\144\189\228\184\139\239\188\140\230\175\143\233\129\147\229\130\183\229\174\179 ", 2833) .. D(s, w) .. _L("\239\188\140\230\179\162\229\143\138 ", 2834) .. N(s.area or 1.4) .. _L(" \230\160\188", 612) .. stText(s) end,
}
-- 6 \233\128\163\233\142\150
K.chain = {
    cast = function(c)
        local s, sty = c.s, c.S
        castPose(c)
        local cur, hit = { x = c.x, y = c.y, z = c.z }, {}
        local list = Z.near(c.tx, c.ty, c.z, 4 * c.rg, 1)
        if #list == 0 then list = Z.near(c.x, c.y, c.z, (s.range or 10) * c.rg, 1, true) end
        local nxt = list[1]
        if not nxt then FX.arc(c.p, { x = c.tx, y = c.ty, z = c.z }, sty, 40, 0.3, 74, 10); FX.burst(c.tx, c.ty, c.z, 10, 90, sty.k); return end
        local i = 0
        ES.every(0.07, s.n, function()
            if not nxt then return true end
            i = i + 1
            local z = nxt.z
            hit[z] = true
            local to = { x = z:getX(), y = z:getY(), z = z:getZ() }
            FX.arc(cur, to, sty, max(26, 58 - i * 2), 0.38, i == 1 and 74 or 62, 62)
            FX.burst(to.x, to.y, to.z, 62, 110, sty.k, 0.2); FX.bits(to.x, to.y, to.z, sty, { n = 4, sp = 3, up = 62, size = 14, life = 0.4 })
            if i % 3 == 1 then FX.sound(sty.s[1], to.x, to.y, to.z) end
            if i <= 3 then FX.light(to.x, to.y, to.z, sty.c, 5, 0.12) end
            Z.hurt(z, s.dmg * c.w * (s.fall or 0.94) ^ (i - 1), { src = cur, st = s.st, sec = s.stSec, pow = c.w, c = sty.k })
            cur, nxt = to, nil
            for _, o in ipairs(Z.near(to.x, to.y, c.z, (s.jump or 5) * c.rg, 8)) do if not hit[o.z] then nxt = o; break end end
        end)
    end,
    txt = function(s, w) return _L("\230\148\190\229\135\186\233\155\187\229\188\167\239\188\140\229\156\168\230\174\173\229\177\141\228\185\139\233\150\147\233\128\163\232\183\179 ", 2835) .. s.n .. _L(" \230\172\161\239\188\140\230\175\143\230\172\161\229\130\183\229\174\179 ", 2836) .. D(s, w) .. stText(s) end,
}

-- =====================================================================
-- 7 \229\164\169\233\153\141\239\188\154\233\154\149\231\159\179\227\128\129\229\134\176\233\155\185\227\128\129\229\138\141\233\155\168\227\128\129\231\174\173\233\155\168\227\128\129\230\152\159\230\152\159
-- =====================================================================
local ARMF = { sword = 0, katana = 1, spear = 2, arrow = 3, scythe = 4, axe = 5, hammer = 6, dagger = 7 }
-- \229\183\168\229\138\141\239\188\154\229\190\158\229\164\169\228\184\138\231\173\134\231\155\180\231\160\184\228\184\139\228\190\134\239\188\140\230\143\146\229\156\168\229\156\176\228\184\138\228\184\128\230\156\131\229\133\146\239\188\140\229\134\141\229\140\150\230\136\144\229\133\137\230\149\163\230\142\137
local function giantSword(c, px, py, o)
    local sty, size = c.S, o.size
    local w, h, z, T1, STAY = size * 0.44, size * 1.64, c.z, 0.46, 2.6
    local r0, g0, b0 = 0.55 + sty.c[1] * 0.45, 0.55 + sty.c[2] * 0.45, 0.55 + sty.c[3] * 0.45
    FX.add({ life = T1, f = rint(8) - 1, g1 = function(s, k)
        flat(T.rings, px, py, z, o.area * (1.3 - k * 0.45), 0, sty.c[1], sty.c[2], sty.c[3], 0.3 + k * 0.7, 0); flat(T.glow, px, py, z, o.area, 0, sty.c[1], sty.c[2], sty.c[3], k * 0.6)
    end, w0 = function(s, k)
        local sx, sy = at(px, py, z, -h * 0.06 + 1500 * (1 - k * k))
        spr(T.bigsword, sx, sy, w, h, 0, r0, g0, b0, 1, 0, 0.985)
    end, w1 = function(s, k)
        local sx, sy = at(px, py, z, 1500 * (1 - k * k))
        streak(sx, sy - h * 0.9, h * 2.6, w * 1.5, pi / 2, sty.c, 0.8); streak(sx, sy - h * 0.7, h * 1.9, w * 0.6, pi / 2, sty.k, 0.7)
        spr(T.glow, sx, sy - h * 0.2, w * 2.4, w * 2.4, 0, sty.c[1], sty.c[2], sty.c[3], 0.8)
    end, done = function()
        FX.sound("slam", px, py, z); FX.sound("sever", px, py, z)
        FX.decal("crack", px, py, z, o.area * 0.8, STAY + 6, { 0.05, 0.04, 0.03, 0.9 }, rint(4) - 1); FX.decal("crack", px, py, z, o.area * 0.7, STAY, sty.c, rint(4) - 1, true)
        impact(c, px, py, o.area, o.big)
        area(c, px, py, o.area, o.dmg, { push = o.push or 1 + o.area * 0.6, down = true, up = o.area >= 4 })
        crash(c, px, py, o.area * 0.9)
        if o.after then o.after(px, py) end
        FX.add({ life = STAY, w0 = function(s, k, t)
            local out = clamp((STAY - t) / 0.7, 0, 1)
            local q = sin(t * 70) * 6 * max(0, 1 - t * 5)                          -- \229\137\155\230\143\146\233\128\178\229\156\176\232\163\161\230\153\130\230\138\150\229\185\190\228\184\139
            local sx, sy = at(px, py, z, -h * 0.06)
            spr(T.bigsword, sx + q, sy, w, h, 0, r0, g0, b0, out, 0, 0.985)
        end, w1 = function(s, k, t)
            local v = clamp((STAY - t) / 0.7, 0, 1)
            local sx, sy = at(px, py, z, h * 0.45)
            spr(T.glow, sx, sy, w * 2.2, h * 1.25, 0, sty.c[1], sty.c[2], sty.c[3], (0.34 + 0.08 * sin(t * 7)) * v)
            spr(T.flare, sx, sy - h * 0.34, w * 1.3, w * 1.3, t * 0.6, sty.k[1], sty.k[2], sty.k[3], 0.7 * v)
            if v < 1 then local q = 1 - v; streak(sx, sy - q * 160, h * (1.1 + q), w * (0.9 - q * 0.6), pi / 2, sty.k, q * v * 3) end
        end, done = function() FX.bits(px, py, z, sty, { n = 26, r = 0.8, sp = 0.8, vz = 190, g = 20, up = 160, size = 18, life = 1.1 }) end })
    end })
end
local function fallOne(c, px, py, o)
    local sty = c.S
    local look = o.look
    if look == "sword" and (o.size or 0) >= 240 then giantSword(c, px, py, o); return end
    local side = o.side or -0.55
    local H = 1050
    local size = o.size or 90
    FX.add({ life = o.life or 0.42, f = rint(8) - 1, w0 = look == "palm" and function(s, k)
        local up = (1 - k) * H
        local sx, sy = at(px, py, c.z, up)
        hand(sx + side * up, sy - size * 0.35, size * 1.5, 0, sty, 1)
    end or nil, g1 = function(s, k)
        flat(T.rings, px, py, c.z, o.area * (1.25 - k * 0.45), 0, sty.c[1], sty.c[2], sty.c[3], 0.25 + k * 0.6, 0); flat(T.glow, px, py, c.z, o.area * 0.9, 0, sty.c[1], sty.c[2], sty.c[3], k * 0.5)
    end, w1 = function(s, k, t)
        local q = 1 - k
        local up = q * H
        local sx, sy = at(px, py, c.z, up)
        sx = sx + side * up
        local ang = atan2(H, -side * H)
        if look == "palm" then
            streak(sx - cos(ang) * size * 0.9, sy - sin(ang) * size * 0.9, size * 3.4, size * 0.9, ang, sty.c, 0.7)
            hand(sx, sy - size * 0.35, size * 1.5, 0, sty, 1, true); spr(T.glow, sx, sy, size * 2, size * 2, 0, sty.c[1], sty.c[2], sty.c[3], 0.5)
        elseif ARMF[look] then
            local f = ARMF[look]
            streak(sx - cos(ang) * size * 1.5, sy - sin(ang) * size * 1.5, size * 4.6, size * 0.5, ang, sty.c, 0.9); streak(sx - cos(ang) * size, sy - sin(ang) * size, size * 3, size * 0.2, ang, sty.k, 0.9)
            spr(T.arms, sx, sy - size * 0.5, size * 0.72, size * 1.44, ang + pi / 2, 0.6 + sty.c[1] * 0.4, 0.6 + sty.c[2] * 0.4, 0.6 + sty.c[3] * 0.4, 1, f)
            spr(T.glow, sx, sy, size * 1.4, size * 1.4, 0, sty.c[1], sty.c[2], sty.c[3], 0.6)
        elseif look == "ice" then
            spr(T.crystal, sx, sy - size * 0.4, size * 0.62, size * 1.24, ang + pi / 2, 0.8, 0.95, 1, 1, s.f); streak(sx - cos(ang) * size * 1.2, sy - sin(ang) * size * 1.2, size * 3.8, size * 0.5, ang, sty.c, 0.8); spr(T.glow, sx, sy, size * 1.5, size * 1.5, 0, sty.c[1], sty.c[2], sty.c[3], 0.5)
        elseif look == "star" then
            streak(sx - cos(ang) * size * 2, sy - sin(ang) * size * 2, size * 6, size * 0.8, ang, sty.c, 1); streak(sx - cos(ang) * size * 1.4, sy - sin(ang) * size * 1.4, size * 4, size * 0.3, ang, sty.k, 1); spr(T.flare, sx, sy, size * 2.4, size * 2.4, t * 8, sty.k[1], sty.k[2], sty.k[3], 1); spr(T.glow, sx, sy, size * 2, size * 2, 0, sty.c[1], sty.c[2], sty.c[3], 0.9)
        else
            local b = sty.solid or { 0.55, 0.42, 0.36 }
            streak(sx - cos(ang) * size * 1.8, sy - sin(ang) * size * 1.8, size * 6, size * 1.3, ang, sty.c, 0.9)
            spr(T.boulder, sx, sy, size, size, t * 9, b[1], b[2], b[3], 1, s.f % 4)
            if sty.flame then
                local f = floor(t * 30 + s.f * 4) % 32
                local bx, by = sx + cos(ang) * size * 0.12, sy + sin(ang) * size * 0.12
                spr(T.flame, bx, by, size * 1.5, size * 3.4, ang - pi / 2, sty.c[1], sty.c[2], sty.c[3], 1, f, 0.94); spr(T.flamecore, bx, by, size * 1.3, size * 2.8, ang - pi / 2, sty.k[1], sty.k[2], sty.k[3], 0.9, f, 0.94)
                -- \231\129\171\231\144\131\230\138\138\231\129\171\229\176\190\229\183\180\231\154\132\230\160\185\233\131\168\232\147\139\228\189\143
                spr(T.boom, sx, sy, size * 2.7, size * 2.7, s.f + t * 5, sty.c[1], sty.c[2], sty.c[3], 1, 9 + f % 5); spr(T.boomcore, sx, sy, size * 2.4, size * 2.4, s.f - t * 4, sty.k[1], sty.k[2], sty.k[3], 0.9, 9 + f % 5)
            end
            spr(T.glow, sx, sy, size * 2.6, size * 2.6, 0, sty.c[1], sty.c[2], sty.c[3], 0.6)
        end
    end, done = function()
        if ARMF[look] and o.area < 2.4 then
            -- \230\143\146\229\156\168\229\156\176\228\184\138\228\184\128\230\156\131\229\133\146
            local f = ARMF[look]
            FX.add({ life = 0.7, w0 = function(s, k) local sx, sy = at(px, py, c.z, -8); spr(T.arms, sx, sy, size * 0.66, size * 1.3, pi + 0.16, 0.75, 0.8, 0.9, 1 - k * k, f, 0) end })
            FX.burst(px, py, c.z, 8, 120, sty.k, 0.2); FX.ring(px, py, c.z, 0.1, o.area * 1.2, 0.3, sty.c, 0, 0.8); FX.bits(px, py, c.z, sty, { n = 5, sp = 3, vz = 140, size = 14, up = 8 }); FX.shake(2, 0.15)
            if ZombRand(3) == 0 then FX.sound("impact", px, py, c.z) end
        else impact(c, px, py, o.area, o.big) end
        area(c, px, py, o.area, o.dmg, { push = o.push or 1 + o.area * 0.6, down = true, up = o.area >= 4 })
        if look ~= "arrow" and look ~= "dagger" then crash(c, px, py, o.area * (look == "sword" and o.area < 4 and 0.5 or 0.9)) end
        if o.after then o.after(px, py) end
    end })
end
ES.fallOne = fallOne
K.rain = {
    cast = function(c)
        local s, sty = c.s, c.S
        castPose(c, true)
        local x, y, r, used = c.tx, c.ty, s.r * c.rg, {}
        local n, gap = s.n, s.gap or 0.14
        FX.circle(x, y, c.z, r, n * gap + 0.9, sty, { a = 0.8 })
        if s.look == "sword" or s.look == "arrow" then FX.sound("swords") end
        ES.every(gap, n, function()
            local px, py = pickIn(c, x, y, r, used)
            if n == 1 then px, py = x, y end
            fallOne(c, px, py, { look = s.look, area = s.area, dmg = s.dmg, size = s.size, big = s.big, life = s.fall, push = s.push })
        end)
    end,
    txt = function(s, w)
        local nm = { sword = _L("\233\163\155\229\138\141", 2794), arrow = _L("\231\174\173\231\159\162", 2837), spear = _L("\233\149\183\230\167\141", 2795), ice = _L("\229\134\176\233\140\144", 2801), star = _L("\230\181\129\230\152\159", 2838) }
        return (s.n == 1 and _L("\229\143\172\228\190\134\228\184\128\233\161\134\229\183\168\229\164\167\231\154\132", 2839) or _L("\229\164\169\228\184\138\232\144\189\228\184\139 ", 2840) .. s.n .. _L(" \229\128\139", 5883)) .. (s.lookName or nm[s.look] or _L("\233\154\149\231\159\179", 2841)) .. _L("\239\188\140\231\160\184\229\144\145\233\188\160\230\168\153\232\153\149 ", 2842) .. N(s.r) .. _L(" \230\160\188\231\175\132\229\156\141\239\188\140\230\175\143\229\128\139\229\130\183\229\174\179 ", 2843) .. D(s, w) .. _L("\239\188\140\230\179\162\229\143\138 ", 2834) .. N(s.area) .. _L(" \230\160\188", 612) .. stText(s)
    end,
}

-- =====================================================================
-- 8 \229\156\176\233\157\162\233\160\152\229\159\159\239\188\154\230\140\129\231\186\140\229\130\183\229\174\179 / \230\178\187\231\153\130
-- =====================================================================
local function dress(c, x, y, r, dt, sty)          -- \233\160\152\229\159\159\232\163\161\228\184\141\230\150\183\229\134\146\229\135\186\228\190\134\231\154\132\230\157\177\232\165\191
    local z = c.z
    local n = max(1, floor(r * 0.7))
    for _ = 1, n do
        local a, d = rnd(0, TAU), sqrt(ZombRandFloat(0, 1)) * r
        local px, py = x + cos(a) * d, y + sin(a) * d
        if sty.flame then FX.flame(px, py, z, sty, rnd(80, 150), rnd(0.5, 0.9))
        elseif sty.mist then FX.mist(px, py, z, sty.mist, rnd(130, 220), rnd(1, 1.6), 0.42); FX.bits(px, py, z, sty, { n = 1, sp = 0.3, vz = 60, g = 20, up = 8, size = 15, life = 1 })
        else FX.p(col({ tex = T.bits, f = sty.bits[rint(#sty.bits)], x = px, y = py, z = z, up = 4, vz = rnd(60, 130), life = rnd(0.7, 1.2), s0 = 20, s1 = 8, rot = rnd(0, TAU), vr = rnd(-3, 3), fin = 0.2 }, sty.k)) end
        if sty.elec and ZombRand(3) == 0 then FX.arc({ x = px, y = py, z = z }, { x = px + rnd(-1.5, 1.5), y = py + rnd(-1.5, 1.5), z = z }, sty, 24, 0.18, 6, 6) end
    end
end
ES.dress = dress
K.zone = {
    cast = function(c)
        local s, sty = c.s, c.S
        castPose(c, true)
        local x, y, r = c.tx, c.ty, s.r * c.rg
        if s.follow then x, y = c.x, c.y end
        local sec = s.sec * c.tm
        FX.circle(x, y, c.z, r, sec, sty, { follow = s.follow and c.p or nil })
        FX.sound(sty.s[2], x, y, c.z); FX.light(x, y, c.z, sty.c, r + 3, min(sec, 5))
        local nd, nv = 0, 0
        ES.during(sec, function(dt, t)
            if s.follow then x, y = c.p:getX(), c.p:getY() end
            while nv <= t do nv = nv + 0.10; dress(c, x, y, r, dt, sty) end
            while nd <= t do
                nd = nd + 0.5
                if s.dps then area(c, x, y, r, s.dps * 0.5, { dot = not s.pull, src = src(c) }) elseif s.st then for _, o in ipairs(Z.near(x, y, c.z, r)) do Z.give(o.z, s.st, 1.2, c.w) end end
                if s.heal then
                    local dx, dy = c.p:getX() - x, c.p:getY() - y
                    if dx * dx + dy * dy <= r * r then ES.healPlayer(c.p, s.heal * 0.5 * c.w, true) end
                end
            end
        end)
    end,
    txt = function(s, w)
        return (s.follow and _L("\229\156\168\232\135\170\229\183\177\232\133\179\228\184\139\229\177\149\233\150\139", 2844) or _L("\229\156\168\233\188\160\230\168\153\232\153\149\229\177\149\233\150\139", 2845)) .. " " .. N(s.r) .. _L(" \230\160\188\231\154\132\233\160\152\229\159\159\239\188\140\230\140\129\231\186\140 ", 2846) .. N(s.sec) .. _L(" \231\167\146", 2757) .. (s.dps and _L("\239\188\140\230\175\143\231\167\146\229\130\183\229\174\179 ", 2847) .. D(s, w, "dps") or "") .. (s.heal and _L("\239\188\140\231\171\153\229\156\168\232\163\161\233\157\162\230\175\143\231\167\146\230\129\162\229\190\169 ", 2848) .. N(s.heal * w) .. _L(" \231\148\159\229\145\189", 2849) or "") .. stText(s)
    end,
}

-- =====================================================================
-- 9 \233\171\152\231\137\134 / 10 \229\156\176\229\136\186
-- =====================================================================
K.wall = {
    cast = function(c)
        local s, sty = c.s, c.S
        castPose(c, true)
        local len, sec = s.len * c.rg, s.sec * c.tm
        local nx, ny = -sin(c.dir), cos(c.dir)
        local pts = {}
        for i = -floor(len), floor(len) do pts[#pts + 1] = { x = c.tx + nx * i * 0.62, y = c.ty + ny * i * 0.62, i = abs(i) } end
        for _, q in ipairs(pts) do
            ES.after(q.i * 0.03, function()
                if sty.spike and not sty.flame then FX.spike(q.x, q.y, c.z, sty, { h = 170, hold = sec - 0.3 }) end
                FX.bits(q.x, q.y, c.z, sty, { n = 3, sp = 1.5, vz = 160, size = 14, up = 8 })
            end)
        end
        FX.sound(sty.s[2], c.tx, c.ty, c.z); FX.light(c.tx, c.ty, c.z, sty.c, 7, min(sec, 5)); FX.shake(4, 0.3)
        local nd, nv = 0, 0
        ES.during(sec, function(dt, t)
            while nv <= t do
                nv = nv + 0.08
                for i = 1, #pts do
                    local q = pts[i]
                    if sty.flame then if ZombRand(3) == 0 then FX.flame(q.x + rnd(-0.2, 0.2), q.y + rnd(-0.2, 0.2), c.z, sty, rnd(130, 210), 0.7) end
                    elseif sty.elec then if i > 1 and ZombRand(4) == 0 then FX.arc({ x = pts[i - 1].x, y = pts[i - 1].y, z = c.z }, { x = q.x, y = q.y, z = c.z }, sty, 34, 0.16, rnd(8, 120), rnd(8, 120)) end
                    elseif not sty.spike and ZombRand(4) == 0 then FX.pillar(q.x, q.y, c.z, 50, 230, 0.6, sty) end
                end
            end
            while nd <= t do
                nd = nd + 0.35
                local a, b = pts[1], pts[#pts]
                for _, o in ipairs(Z.line(a.x, a.y, b.x, b.y, c.z, 0.95)) do
                    local side = ((o.x - c.tx) * cos(c.dir) + (o.y - c.ty) * sin(c.dir)) >= 0 and 1 or -1
                    Z.hurt(o.z, s.dps * 0.35 * c.w, { src = { x = o.x - cos(c.dir) * side, y = o.y - sin(c.dir) * side }, push = 0.9, st = s.st, sec = s.stSec, pow = c.w, c = sty.k })
                end
            end
        end)
    end,
    txt = function(s, w) return _L("\229\156\168\233\188\160\230\168\153\232\153\149\229\141\135\232\181\183\228\184\128\233\129\147 ", 2850) .. N(s.len * 1.24) .. _L(" \230\160\188\233\149\183\231\154\132\231\137\134\239\188\140\230\147\139 ", 2851) .. N(s.sec) .. _L(" \231\167\146\239\188\140\231\162\176\229\136\176\231\154\132\232\162\171\233\160\130\233\150\139\239\188\140\230\175\143\231\167\146\229\130\183\229\174\179 ", 2852) .. D(s, w, "dps") .. stText(s) end,
}
K.spikes = {
    cast = function(c)
        local s, sty = c.s, c.S
        castPose(c, true)
        local once = {}
        local function pop(x, y, h) FX.spike(x, y, c.z, sty, { h = h, hold = s.hold or 0.8 }); area(c, x, y, s.width or 1.1, s.dmg, { once = once, down = true, push = 1.2, up = true }); if (s.t or 4) >= 6 then crash(c, x, y, 1) end end
        if s.ring then
            local r = s.r * c.rg
            for k = 1, floor(r) do ES.after(k * 0.09, function()
                local n = floor(4 + k * 3)
                for i = 1, n do local a = i * TAU / n + k; pop(c.x + cos(a) * k, c.y + sin(a) * k, 95 + k * 9) end
                FX.shake(3 + k * 0.6, 0.2); FX.sound(sty.s[2])
            end) end
            FX.decal("crack", c.x, c.y, c.z, r, 5, sty.c, rint(4) - 1, true)
        else
            local n = floor(s.range * c.rg)
            for i = 1, n do ES.after(i * 0.045, function()
                local x, y = c.x + cos(c.dir) * (i + 0.4), c.y + sin(c.dir) * (i + 0.4)
                if Z.wall(c.x, c.y, x, y, c.z) then if (s.t or 4) >= 6 then crash(c, x, y, 1.5) else return end end
                pop(x + rnd(-0.2, 0.2), y + rnd(-0.2, 0.2), 115 + i * 5)
                if (s.width or 1.1) > 1.3 then for _, q in ipairs({ -1, 1 }) do FX.spike(x - sin(c.dir) * q * 0.9, y + cos(c.dir) * q * 0.9, c.z, sty, { h = 95 + i * 3, hold = s.hold or 0.7, bits = 2, lean = q * 0.12 }) end end
                if i % 2 == 0 then FX.decal("crack", x, y, c.z, 1.1, 4, sty.c, rint(4) - 1, true) end
                if i % 3 == 1 then FX.sound(sty.s[2], x, y, c.z); FX.shake(3.5, 0.2) end
            end) end
        end
    end,
    txt = function(s, w)
        local nm = { crystal = _L("\229\134\176\230\153\182", 2853), rock = _L("\229\183\150\229\136\186", 2854), thorn = _L("\232\141\138\230\163\152", 2855), bone = _L("\233\170\168\229\136\186", 2856) }
        return (s.ring and _L("\228\187\165\232\135\170\229\183\177\231\130\186\228\184\173\229\191\131\239\188\140", 2857) .. N(s.r) .. _L(" \230\160\188\229\133\167\228\184\128\229\156\136\229\156\136\231\136\134\229\135\186", 2858) or _L("\230\156\157\233\188\160\230\168\153\230\150\185\229\144\145\228\184\128\232\183\175\231\136\134\229\135\186 ", 2859) .. N(s.range) .. _L(" \230\160\188", 5884)) .. (s.lookName or nm[S[s.sty].spike] or _L("\229\176\150\229\136\186", 2860)) .. _L("\239\188\140\229\130\183\229\174\179 ", 2861) .. D(s, w) .. _L("\239\188\140\233\160\130\231\191\187\230\174\173\229\177\141", 2862) .. stText(s)
    end,
}

-- =====================================================================
-- 11 \232\161\157\229\136\186\230\150\172 / 12 \231\158\172\231\167\187
-- =====================================================================
-- \230\156\157\233\188\160\230\168\153\232\181\176\239\188\140\230\156\128\233\129\160\232\131\189\229\136\176\229\147\170\239\188\136\228\184\141\231\169\191\231\137\134\239\188\137
local function reach(c, range, ghost)
    local d = min(range, c.dist)
    local x, y, z = c.x, c.y, floor(c.z)
    local bx, by = x, y
    local n = max(1, floor(d * 2))
    for i = 1, n do
        local qx, qy = c.x + cos(c.dir) * d * i / n, c.y + sin(c.dir) * d * i / n
        local sq = getCell():getGridSquare(floor(qx), floor(qy), z)
        if not ghost and Z.wall(bx, by, qx, qy, z) then break end
        if sq and sq:isFree(false) and sq:hasFloor() then bx, by = qx, qy elseif not ghost then break end
    end
    return bx, by
end
ES.reach = reach
-- \232\129\175\230\169\159\230\153\130\230\156\141\229\139\153\229\153\168\230\175\143\231\167\146\233\135\143\228\184\128\230\172\161\230\153\174\233\128\154\231\142\169\229\174\182\232\181\176\228\186\134\229\164\154\233\129\160\239\188\140\232\182\133\233\129\142 20 \230\160\188\229\176\177\231\149\182\229\164\150\230\142\155\232\184\162\229\135\186\229\142\187\239\188\154\228\184\128\231\167\146\229\133\167\230\156\128\229\164\154\230\140\170 16 \230\160\188\239\188\140\232\144\189\233\187\158\231\171\153\228\184\141\228\189\143\229\176\177\228\184\141\230\140\170
local steps = {}
local function near(p, x, y)
    local t = getTimestampMs()
    while steps[1] and t - steps[1][1] > 1300 do table.remove(steps, 1) end
    steps[#steps + 1] = { t, p:getX(), p:getY() }
    local ox, oy = steps[1][2], steps[1][3]
    local d = sqrt((x - ox) ^ 2 + (y - oy) ^ 2)
    if d <= 16 then return x, y end
    x, y = ox + (x - ox) * 16 / d, oy + (y - oy) * 16 / d
    local sq = getCell():getGridSquare(floor(x), floor(y), floor(p:getZ()))
    if sq and sq:isFree(false) then return x, y end
    return p:getX(), p:getY()
end
function ES.movePlayer(p, x, y)
    if ES.mp and not ES.boss() then x, y = near(p, x, y) end
    p:setX(x); p:setY(y); p:setNextX(x); p:setNextY(y); p:setLastX(x); p:setLastY(y)
    p:setCurrentSquareFromPosition()
end
K.dash = {
    cast = function(c)
        local s, sty, p = c.s, c.S, c.p
        if p:getVehicle() then ES.say(p, _L("\229\156\168\232\187\138\232\163\161\231\148\168\228\184\141\228\186\134", 2863), false); return false end
        castPose(c, true)
        local x0, y0 = c.x, c.y
        if (s.t or 4) >= 6 then for i = 1, floor(min(s.range * c.rg, c.dist) * 1.5) do local q = i / 1.5; if Z.wall(x0, y0, x0 + cos(c.dir) * q, y0 + sin(c.dir) * q, c.z) then crash(c, x0 + cos(c.dir) * q, y0 + sin(c.dir) * q, 1.4, 4) end end end
        local x1, y1 = reach(c, s.range * c.rg)
        local d = max(0.5, sqrt((x1 - x0) ^ 2 + (y1 - y0) ^ 2))
        -- \232\183\175\228\184\138\230\156\137\232\187\138\239\188\154\229\129\156\229\156\168\232\187\138\229\137\141\239\188\140\230\138\138\232\187\138\230\146\158\233\163\155
        local ram, near = nil, ES.phys and ES.phys.carAt(x0, y0, c.z)
        if ES.phys and not s.ghost then
            for i = 1, floor(d / 0.4) do
                local q = i * 0.4
                local v = ES.phys.carAt(x0 + cos(c.dir) * q, y0 + sin(c.dir) * q, c.z)
                if v and v ~= near then ram = { v = v, x = x0 + cos(c.dir) * q, y = y0 + sin(c.dir) * q }; d = max(0.3, q - 0.7); x1, y1 = x0 + cos(c.dir) * d, y0 + sin(c.dir) * d; break end
            end
        end
        local sec, once, gh, gn = 0.10 + d * 0.018, {}, 0, 0
        ES.safeFor(sec + 0.3)
        FX.sound("whoosh"); FX.sound(s.snd or "slash")
        ES.during(sec, function(dt, t, k)
            local x, y = x0 + (x1 - x0) * k, y0 + (y1 - y0) * k
            ES.movePlayer(p, x, y)
            if t >= gh then gh = t + 0.022; gn = gn + 1; FX.ghost(x, y, c.z, 0.45, sty.c, 1, cos(c.dir) - sin(c.dir) < 0, 0.8, gn % 2 == 1); FX.bits(x, y, c.z, sty, { n = 2, sp = 1, vz = 60, up = 60, size = 15, life = 0.4 }) end
        end, function()
            FX.add({ life = 0.42, w1 = function(o, k)
                local ax, ay = at(x0, y0, c.z, 66); local bx, by = at(x1, y1, c.z, 66)
                band(T.beam, ax, ay, bx, by, 110 * (1 - k), sty.c[1], sty.c[2], sty.c[3], 1 - k, 0); band(T.beamcore, ax, ay, bx, by, 46 * (1 - k), sty.k[1], sty.k[2], sty.k[3], 1 - k, 0)
            end })
            for i, o in ipairs(Z.line(x0, y0, x1, y1, c.z, s.width or 1.3)) do
                if not once[o.z] then once[o.z] = true; ES.after(0.04 + i * 0.015, function()
                    FX.slash(o.x, o.y, c.z, c.dir + rnd(-0.8, 0.8), 190, sty, { life = 0.22, flip = i % 2 == 0 }); FX.bits(o.x, o.y, c.z, S.blood, { n = 4, sp = 2.5, up = 66, size = 12, life = 0.5 })
                    Z.hurt(o.z, s.dmg * c.w, { src = { x = x0, y = y0 }, push = s.push or 0.8, down = true, st = s.st, sec = s.stSec, pow = c.w, c = sty.k })
                end) end
            end
            if s.r then nova(c, x1, y1, s.r * c.rg, s.dmg * 0.7) end
            if ram then
                ES.phys.hitCar(ram.v, ram.x, ram.y, cos(c.dir), sin(c.dir), 1.2 + (s.t or 4) * 0.4, s.t or c.lv)
                FX.sound("slam", ram.x, ram.y, c.z); FX.shake(8, 0.3); FX.ring(ram.x, ram.y, c.z, 0.1, 2.2, 0.35, sty.k, 0, 0.9); FX.sparks(ram.x, ram.y, c.z, { c = { 1, 0.75, 0.35 }, k = { 1, 0.95, 0.8 } }, 12, 2)
            end
        end)
    end,
    txt = function(s, w) return _L("\231\158\172\233\150\147\232\161\157\229\136\176\233\188\160\230\168\153\230\150\185\229\144\145\239\188\136\230\156\128\233\129\160 ", 2864) .. N(s.range) .. _L(" \230\160\188\239\188\137\239\188\140\230\150\172\233\129\142\232\183\175\228\184\138\230\137\128\230\156\137\230\174\173\229\177\141\239\188\140\229\130\183\229\174\179 ", 2865) .. D(s, w) .. (s.r and _L("\239\188\140\232\144\189\233\187\158\229\134\141\233\156\135\228\184\128\229\156\136", 2866) or "") .. stText(s) end,
}
K.blink = {
    cast = function(c)
        local s, sty, p = c.s, c.S, c.p
        if p:getVehicle() then ES.say(p, _L("\229\156\168\232\187\138\232\163\161\231\148\168\228\184\141\228\186\134", 2863), false); return false end
        local x1, y1 = reach(c, s.range * c.rg, s.ghost)
        if (x1 - c.x) ^ 2 + (y1 - c.y) ^ 2 < 0.6 then ES.say(p, _L("\233\130\163\232\163\161\233\129\142\228\184\141\229\142\187", 2867), false); return false end
        FX.portal(c.x, c.y, c.z, 170, 0.6, sty); FX.ghost(c.x, c.y, c.z, 0.6, sty.c, 0, false, 0.7, true); FX.sound("portal")
        if s.dmg then nova(c, c.x, c.y, (s.r or 2.5) * c.rg, s.dmg) end
        ES.safeFor(0.8)
        ES.after(0.12, function()
            ES.movePlayer(p, x1, y1); FX.portal(x1, y1, c.z, 190, 0.65, sty); FX.ring(x1, y1, c.z, 0.2, 2.4, 0.45, sty.c, 2, 0.9)
            if s.dmg then nova(c, x1, y1, (s.r or 2.5) * c.rg, s.dmg) end
        end)
    end,
    txt = function(s, w) return _L("\231\158\172\233\150\147\231\167\187\229\139\149\229\136\176\233\188\160\230\168\153\232\153\149\239\188\140\230\156\128\233\129\160 ", 2868) .. N(s.range) .. _L(" \230\160\188", 612) .. (s.ghost and _L("\239\188\140\232\131\189\231\169\191\231\137\134", 2869) or "") .. (s.dmg and _L("\239\188\140\232\181\183\233\187\158\229\146\140\232\144\189\233\187\158\229\144\132\231\136\134\231\153\188\228\184\128\230\172\161\239\188\140", 2870) .. N(s.r or 2.5) .. _L(" \230\160\188\229\133\167\229\130\183\229\174\179 ", 2818) .. D(s, w) or "") end,
}

-- =====================================================================
-- 13 \229\188\183\229\140\150 / 14 \232\173\183\231\155\190 / 15 \230\178\187\231\153\130
-- =====================================================================
K.buff = {
    cast = function(c)
        local s, sty = c.s, c.S
        local sec = s.sec * c.tm
        FX.sound(s.snd or "buff"); FX.aura(c.p, sec, sty, { h = s.big and 330 or 260 }); if s.big then FX.sound("roar") end
        FX.skin(c.p, sty, sec, s.big and 0.95 or 0.72, { inn = 0.2, out = 0.8, wave = 5 })          -- \229\162\158\231\155\138\230\156\159\233\150\147\232\186\171\228\184\138\228\184\128\231\155\180\232\163\185\232\145\151\233\128\153\231\168\174\229\133\131\231\180\160\231\154\132\229\133\137
        FX.ring(c.x, c.y, c.z, 0.2, 3, 0.5, sty.c, 1, 0.9); FX.ring(c.x, c.y, c.z, 0.2, 3.4, 0.55, sty.k, 0, 0.9); FX.burst(c.x, c.y, c.z, 66, 260, sty.k, 0.35); FX.shake(3, 0.25); FX.light(c.x, c.y, c.z, sty.c, 7, 0.35)
        ES.addBuff(s.id, sec, s.stats, c.w, s.name)
    end,
    txt = function(s, w) return N(s.sec) .. _L(" \231\167\146\229\133\167\239\188\154", 2871) .. ES.statText(s.stats, w) end,
}
K.shield = {
    cast = function(c)
        local s, sty = c.s, c.S
        local sec = s.sec * c.tm
        FX.sound("shield")
        local dome = FX.dome(c.p, s.size or 250, sec, sty, s.look or 0)
        FX.ring(c.x, c.y, c.z, 0.2, 2.6, 0.4, sty.c, 0, 1); FX.light(c.x, c.y, c.z, sty.c, 5, min(sec, 5))
        ES.safeFor(sec)
        local nd = 0
        ES.during(sec, function(dt, t)
            if t < nd then return end
            nd = t + 0.2
            local x, y = c.p:getX(), c.p:getY()
            for _, o in ipairs(Z.near(x, y, c.p:getZ(), 1.7, nil, true)) do
                dome.hit = 0.6
                FX.burst(x + (o.x - x) * 0.7, y + (o.y - y) * 0.7, c.p:getZ(), 66, 90, sty.k, 0.18)
                if s.dmg then Z.hurt(o.z, s.dmg * c.w, { src = { x = x, y = y }, push = 2, down = true, st = s.st, sec = s.stSec, pow = c.w, c = sty.k }) else Z.down(o.z, { x = x, y = y }, 1.8) end
            end
        end)
    end,
    txt = function(s, w) return _L("\229\188\181\233\150\139\232\173\183\231\189\169 ", 2872) .. N(s.sec) .. _L(" \231\167\146\239\188\140\230\156\159\233\150\147\228\184\141\230\156\131\229\143\151\229\130\183\239\188\140\233\157\160\232\191\145\231\154\132\230\174\173\229\177\141\232\162\171\229\189\136\233\150\139", 2873) .. (s.dmg and _L("\228\184\166\229\143\151\229\136\176 ", 2874) .. D(s, w) .. _L(" \229\130\183\229\174\179", 2875) or "") .. stText(s) end,
}
K.heal = {
    cast = function(c)
        local s, sty = c.s, c.S
        FX.sound("heal"); FX.sound("sparkle"); FX.pillar(c.x, c.y, c.z, 110, 420, 1.1, sty, { follow = c.p }); FX.ring(c.x, c.y, c.z, 0.2, 2.6, 0.6, sty.c, 1, 0.7)
        for i = 1, 16 do ES.after(i * 0.05, function() local a = rnd(0, TAU); FX.p(col({ tex = T.bits, f = sty.bits[rint(#sty.bits)], x = c.p:getX() + cos(a) * 0.6, y = c.p:getY() + sin(a) * 0.6, z = c.z, up = rnd(0, 50), vz = rnd(80, 160), life = 1, s0 = 20, s1 = 10, fin = 0.2 }, sty.k)) end) end
        ES.healPlayer(c.p, s.amount * c.w, false, s.cure)
        if s.team and ES.healTeam then ES.healTeam(c.p, s.amount * c.w, s.team) end
    end,
    txt = function(s, w) return _L("\233\166\172\228\184\138\230\129\162\229\190\169 ", 2876) .. N(min(100, s.amount * w)) .. _L(" \233\187\158\231\148\159\229\145\189\239\188\140\230\173\162\232\161\128", 2877) .. ((s.cure or 0) >= 2 and _L("\239\188\140\230\142\165\229\165\189\233\170\168\230\138\152\227\128\129\230\139\148\229\135\186\229\189\136\231\137\135\231\142\187\231\146\131", 2878) or "") .. ((s.cure or 0) >= 3 and _L("\239\188\140\233\128\163\230\174\173\229\177\141\230\132\159\230\159\147\228\185\159\232\131\189\230\178\187\229\165\189", 2879) or "") .. (s.team and _L("\239\188\140\233\153\132\232\191\145\233\154\138\229\143\139\228\184\128\232\181\183\230\129\162\229\190\169", 2880) or "") end,
}

-- =====================================================================
-- 16 \233\187\145\230\180\158 / 17 \233\190\141\229\141\183\233\162\168\239\188\154\230\138\138\230\174\173\229\177\141\229\144\184\232\181\183\228\190\134
-- =====================================================================
K.hole = {
    cast = function(c)
        local s, sty = c.s, c.S
        castPose(c, true)
        local x, y, r, sec = c.tx, c.ty, s.r * c.rg, s.sec * c.tm
        FX.hole(x, y, c.z, r * 0.45, sec, sty, 90); FX.circle(x, y, c.z, r, sec, sty, { a = 0.6, spin = -2 }); FX.sound("hole", x, y, c.z); FX.light(x, y, c.z, sty.c, r + 2, min(sec, 5))
        local got, nd, nb, nh = {}, 0, 0, 0.15
        if ES.phys then ES.phys.pull(x, y, c.z, r * 1.5, sec, 24 + r * 2) end
        ES.during(sec, function(dt, t)
            if t >= nh and ES.phys then                       -- \232\182\138\229\144\184\232\182\138\231\139\160\239\188\154\229\133\136\230\152\175\229\156\176\228\184\138\231\154\132\230\157\177\232\165\191\239\188\140\229\134\141\230\152\175\229\174\182\229\133\183\227\128\129\231\137\134
                nh = t + 0.32
                local k = min(1, t / sec + 0.25)
                ES.phys.suck = true
                dent(c, x, y, r * (0.45 + 0.55 * k), 0.30 + 0.35 * k)
                ES.phys.suck = nil
                ES.phys.cars(x, y, c.z, r, -0.9, 0.25, s.t or c.lv)
                if t < sec * 0.5 then ES.phys.items(x, y, c.z, r * 0.8, -1.2) end
            end
            if t >= nd then
                nd = t + 0.25
                for _, o in ipairs(Z.near(x, y, c.z, r)) do if not got[o.z] then got[o.z] = { a = atan2(o.y - y, o.x - x), d = sqrt(o.d), h = 0, w = rnd(0.7, 1.3) } end end
                for z in pairs(got) do if not z:isDead() then Z.hold(z, 0.6, 0); Z.hurt(z, s.dps * 0.25 * c.w, { dot = true, quiet = ZombRand(2) == 0, c = sty.k }) end end
            end
            if t >= nb then
                nb = t + 0.03
                local a, d = rnd(0, TAU), r * rnd(0.7, 1.2)
                FX.p(col({ tex = T.bits, f = sty.bits[rint(#sty.bits)], x0 = x + cos(a) * d, y0 = y + sin(a) * d, x = x, y = y, z = c.z, home = { getX = function() return x end, getY = function() return y end }, up = rnd(0, 60), vz = 60, life = 0.6, s0 = 24, s1 = 4, rot = rnd(0, TAU), vr = 9, fin = 0.3 }, sty.c))
            end
            for z, g in pairs(got) do
                if not z:isDead() then
                    g.a = g.a + dt * (1.4 + 5 / (g.d + 0.8)) * g.w
                    g.d = max(0.25, g.d - dt * (1.1 + 2.4 / (g.d + 0.5)))
                    g.h = min(0.42, g.h + dt * 0.5)
                    Z.put(z, x + cos(g.a) * g.d, y + sin(g.a) * g.d, floor(c.z) + g.h)
                    z:setDirectionAngle((g.a * 57.3 * 2) % 360)
                end
            end
        end, function()
            for z in pairs(got) do if not z:isDead() then z:setZ(floor(c.z)); Z.free(z) end end
            FX.boom(x, y, c.z, r * 0.62, sty, {}); FX.flash(sty.c, 0.25, 0.25)
            area(c, x, y, r, s.dmg, { push = 5, down = true }); crash(c, x, y, r * 0.7, 6); FX.sound("deep", x, y, c.z)
        end)
    end,
    txt = function(s, w) return _L("\229\156\168\233\188\160\230\168\153\232\153\149\232\163\189\233\128\160\233\187\145\230\180\158\239\188\140\230\138\138 ", 2881) .. N(s.r) .. _L(" \230\160\188\229\133\167\231\154\132\230\174\173\229\177\141\229\133\168\233\131\168\229\144\184\229\136\176\229\141\138\231\169\186\231\181\158 ", 2882) .. N(s.sec) .. _L(" \231\167\146\239\188\136\230\175\143\231\167\146 ", 2883) .. D(s, w, "dps") .. _L("\239\188\137\239\188\140\230\156\128\229\190\140\229\157\141\231\184\174\231\136\134\231\130\184\239\188\140\229\130\183\229\174\179 ", 2884) .. D(s, w) .. stText(s) end,
}
K.tornado = {
    cast = function(c)
        local s, sty = c.s, c.S
        castPose(c, true)
        local n = s.n or 1
        for i = 1, n do
            local dir = c.dir + (i - (n + 1) / 2) * 0.55
            local x, y, r, sec = c.x + cos(dir) * 1.4, c.y + sin(dir) * 1.4, s.r * c.rg, s.sec * c.tm
            local spd, H = s.spd or 2.6, 330 + s.r * 70
            local seed = rnd(0, 9)
            FX.add({ life = sec, w0 = sty.solid and function(o, k, t) local sx, sy = at(x, y, c.z, -14); local q = fade(o, 0.4, 0.4); spr(T.tornado, sx, sy, H * 0.62, H * q, 0, sty.solid[1], sty.solid[2], sty.solid[3], 0.85 * q, floor(t * 22) % 16, 1) end or nil, w1 = function(o, k, t)
                local q = fade(o, 0.4, 0.4)
                local sx, sy = at(x, y, c.z, -14)
                local f = floor(t * 22 + seed) % 16
                spr(T.tornado, sx, sy, H * 0.62, H * q, 0, sty.c[1], sty.c[2], sty.c[3], 0.95 * q, f, 1); spr(T.tornado, sx, sy, H * 0.5, H * 0.92 * q, 0, sty.k[1], sty.k[2], sty.k[3], 0.35 * q, (f + 8) % 16, 1)
                spr(T.tornadocore, sx, sy, H * 0.62, H * q, 0, sty.k[1], sty.k[2], sty.k[3], 0.7 * q, f, 1)
                if sty.flame then FX.cycle(T.flame, sx, sy, H * 0.62, H * 1.0 * q, 0, sty.c[1], sty.c[2], sty.c[3], 0.9 * q, t * 30, 1); FX.cycle(T.flamecore, sx, sy, H * 0.5, H * 0.86 * q, 0, sty.k[1], sty.k[2], sty.k[3], 0.7 * q, t * 30, 1) end
            end, g1 = function(o, k, t) flat(T.swirl, x, y, c.z, r * 1.2, -t * 7, sty.c[1], sty.c[2], sty.c[3], 0.65 * fade(o, 0.4, 0.4), 0) end })
            FX.sound("tornado", x, y, c.z)
            local got, nd, nb, nk = {}, 0, 0, 0.3
            local eddy = ES.phys and ES.phys.swirl(x, y, c.z, r * 1.5, sec, 9 + (s.t or 4) * 0.4)          -- \231\162\142\229\161\138\232\183\159\232\145\151\233\190\141\229\141\183\233\162\168\230\137\147\232\189\137
            ES.during(sec, function(dt, t)
                if eddy then eddy.x, eddy.y = x, y end
                dir = dir + sin(t * 1.7 + seed) * dt * 0.8
                local nx, ny = x + cos(dir) * spd * dt, y + sin(dir) * spd * dt
                if Z.wall(x, y, nx, ny, c.z) then dir = dir + pi * 0.6 else x, y = nx, ny end
                if t >= nk then nk = t + 0.35; crash(c, x, y, r * 0.55, 3); if ES.phys then ES.phys.cars(x, y, c.z, r * 0.8, 1.6, 1.4, s.t or c.lv) end end
                if t >= nd then
                    nd = t + 0.25
                    for _, o in ipairs(Z.near(x, y, c.z, r)) do if not got[o.z] and not Z.isHeld(o.z) then got[o.z] = { a = atan2(o.y - y, o.x - x), d = sqrt(o.d), h = 0, w = rnd(0.8, 1.25), top = rnd(0.25, 0.85) } end end
                    for z in pairs(got) do if not z:isDead() then Z.hold(z, 0.6, 0); Z.hurt(z, s.dps * 0.25 * c.w, { dot = true, quiet = ZombRand(2) == 0, st = s.st ~= "push" and s.st or nil, sec = s.stSec, pow = c.w, c = sty.k }) end end
                end
                if t >= nb then nb = t + 0.04; local a = rnd(0, TAU); FX.bits(x + cos(a) * r * 0.6, y + sin(a) * r * 0.6, c.z, sty, { n = 1, sp = 3, vz = 260, g = 60, up = 5, size = 18, life = 0.9 }); if ZombRand(3) == 0 then FX.mist(x + cos(a) * r * 0.5, y + sin(a) * r * 0.5, c.z, sty.mist or { 0.6, 0.58, 0.5 }, 150, 0.8, 0.4) end end
                for z, g in pairs(got) do
                    if not z:isDead() then
                        g.a = g.a + dt * 6.5 * g.w; g.d = g.d + (0.5 + g.h * 1.1 - g.d) * min(1, dt * 2.5); g.h = min(g.top, g.h + dt * 0.55)
                        Z.put(z, x + cos(g.a) * g.d, y + sin(g.a) * g.d, floor(c.z) + g.h); z:setDirectionAngle((g.a * 57.3 + 90) % 360)
                    end
                end
            end, function()
                for z, g in pairs(got) do if not z:isDead() then
                    z:setZ(floor(c.z)); Z.free(z)
                    Z.hurt(z, s.dmg * c.w, { src = { x = x, y = y }, push = 4.5, down = true, up = ZombRand(2) == 0, c = sty.k })
                end end
                FX.ring(x, y, c.z, 0.3, r * 1.6, 0.5, sty.c, 1, 0.8); FX.shake(5, 0.3)
            end)
        end
    end,
    txt = function(s, w) return _L("\230\148\190\229\135\186", 2765) .. ((s.n or 1) > 1 and " " .. s.n .. _L(" \232\130\161", 2885) or _L("\228\184\128\232\130\161", 2886)) .. _L("\233\190\141\229\141\183\233\162\168\229\144\145\229\137\141\232\181\176 ", 2887) .. N(s.sec) .. _L(" \231\167\146\239\188\140\230\138\138 ", 2888) .. N(s.r) .. _L(" \230\160\188\229\133\167\231\154\132\230\174\173\229\177\141\229\141\183\228\184\138\229\164\169\239\188\140\230\175\143\231\167\146\229\130\183\229\174\179 ", 2889) .. D(s, w, "dps") .. _L("\239\188\140\230\156\128\229\190\140\231\148\169\233\163\155\230\145\148\229\130\183 ", 2890) .. D(s, w) .. stText(s) end,
}

-- =====================================================================
-- 18 \230\181\170\230\189\174\239\188\154\228\184\128\230\149\180\230\142\146\230\142\168\233\129\142\229\142\187
-- =====================================================================
K.wave = {
    cast = function(c)
        local s, sty = c.s, c.S
        castPose(c, true)
        local rg, half, spd = s.range * c.rg, s.width * 0.5, s.spd or 9
        local dx, dy = cos(c.dir), sin(c.dir)
        local nx, ny = -dy, dx
        local x0, y0 = c.x + dx, c.y + dy
        local once, pos, snd, nk = {}, 0, 0, 0
        local n = floor(s.width * 1.7)
        if sty.water then FX.sound("tsunami") end
        local tall = sty.water or sty == S.sand or sty == S.blood or sty == S.lava or sty == S.dark or sty == S.poison or sty == S.acid
        local tint = sty.solid or sty.c
        local a = { life = rg / spd }
        local cols = {}
        for i = 0, n do cols[i] = { o = (i / n * 2 - 1) * half, f = rint(8) - 1, h = rnd(0.85, 1.15) } end
        if tall then
            a.w0 = function(o, k, t)
                local up = min(1, t / 0.2) * min(1, (o.life - t) / 0.3)
                for i = 0, n do local q = cols[i]; local px, py = x0 + dx * pos + nx * q.o, y0 + dy * pos + ny * q.o
                    local edge = 1 - (q.o / half) ^ 4 * 0.5
                    local sx, sy = at(px, py, c.z, -14)
                    local f, H = (q.f + floor(t * 9)) % 8, 250 * q.h * up * edge * (s.tall or 1)
                    spr(T.wall, sx, sy, 168, H, dx * 0.1, tint[1] * 0.75 + 0.1, tint[2] * 0.75 + 0.12, tint[3] * 0.75 + 0.14, 0.92, f, 1)
                    spr(T.foam, sx, sy + 4, 168, H * 1.02, dx * 0.1, sty.k[1], sty.k[2], sty.k[3], 0.85, f, 1) end
            end
        end
        a.w1 = function(o, k, t)
            local up = min(1, t / 0.15) * min(1, (o.life - t) / 0.25)
            if tall then for i = 0, n, 2 do local q = cols[i]; local sx, sy = at(x0 + dx * pos + nx * q.o, y0 + dy * pos + ny * q.o, c.z, 60); spr(T.glow, sx, sy, 210, 230 * up, 0, sty.c[1], sty.c[2], sty.c[3], 0.30) end
            else
                local r = sang(dx, dy)
                local sx, sy = at(x0 + dx * pos, y0 + dy * pos, c.z, 46)
                local w = s.width * 74
                spr(T.slash, sx, sy, w * 0.5, w, r, sty.c[1], sty.c[2], sty.c[3], up, 0); spr(T.slash, sx, sy, w * 0.6, w * 1.05, r, sty.c[1], sty.c[2], sty.c[3], up * 0.6, 1); spr(T.slashcore, sx, sy, w * 0.5, w, r, sty.k[1], sty.k[2], sty.k[3], up, 0)
            end
        end
        a.step = function(o, dt)
            local p0 = pos
            pos = pos + spd * dt
            local t = o.t
            if t >= snd then snd = t + 0.5; if not (tall and sty.water) then FX.sound(sty.s[2], x0 + dx * pos, y0 + dy * pos, c.z) end; FX.shake(4, 0.4) end
            if t >= nk then
                nk = t + 0.16
                for i = -1, 1 do local q = i * half * 0.72; crash(c, x0 + dx * (pos + 0.6) + nx * q, y0 + dy * (pos + 0.6) + ny * q, half * 0.62, 3.4) end
            end
            for _ = 1, 3 do local q = rnd(-half, half); local px, py = x0 + dx * pos + nx * q, y0 + dy * pos + ny * q; FX.bits(px, py, c.z, sty, { n = 1, sp = 2, vz = 230, g = 420, up = tall and 120 or 20, size = 18, life = 0.7 }); if sty.mist and ZombRand(3) == 0 then FX.mist(px, py, c.z, sty.mist, 170, 0.9, 0.45) end; if sty.flame and ZombRand(2) == 0 then FX.flame(px, py, c.z, sty, rnd(110, 170), 0.6) end; if sty.spike and not tall and ZombRand(2) == 0 then FX.spike(px, py, c.z, sty, { h = rnd(90, 150), hold = 0.3, bits = 1 }) end end
            for _, z in ipairs(Z.line(x0 + dx * pos - nx * half, y0 + dy * pos - ny * half, x0 + dx * pos + nx * half, y0 + dy * pos + ny * half, c.z, 0.9 + (pos - p0))) do
                if not once[z.z] then once[z.z] = true; Z.hurt(z.z, s.dmg * c.w, { src = { x = z.x - dx, y = z.y - dy }, push = s.push or 4, down = true, st = s.st, sec = s.stSec, pow = c.w, c = sty.k }) end
            end
        end
        FX.add(a)
    end,
    txt = function(s, w) return _L("\230\142\128\232\181\183\228\184\128\233\129\147 ", 2891) .. N(s.width) .. _L(" \230\160\188\229\175\172\231\154\132", 2892) .. (s.lookName or _L("\230\181\170\230\189\174", 2893)) .. _L("\239\188\140\229\144\145\229\137\141\230\142\168 ", 2894) .. N(s.range) .. _L(" \230\160\188\239\188\140\229\130\183\229\174\179 ", 2895) .. D(s, w) .. _L("\239\188\140\230\138\138\230\174\173\229\177\141\230\149\180\230\142\146\232\161\157\232\181\176", 2896) .. stText(s) end,
}

-- =====================================================================
-- 19 \229\191\181\229\138\155\239\188\154\230\138\147\232\181\183\228\190\134\231\160\184 / \230\137\148\229\135\186\229\142\187
-- =====================================================================
K.grab = {
    cast = function(c)
        local s, sty = c.s, c.S
        castPose(c, true)
        local x, y, r = c.tx, c.ty, s.r * c.rg
        local list = Z.near(x, y, c.z, r, s.n or 20)
        FX.circle(x, y, c.z, r, 1.7, sty, { spin = 1.5 }); FX.sound("mind", x, y, c.z)
        if s.hand then                                     -- \229\141\138\231\169\186\228\184\128\233\154\187\229\164\167\230\137\139\239\188\140\230\138\147\232\145\151\229\174\131\229\128\145\230\143\144\232\181\183\228\190\134\229\134\141\230\145\148\228\184\139\229\142\187
            local function grip(o, t, light) local sx, sy = at(x, y, c.z, 190 + min(1, t / 0.6) * 150 - max(0, t - 1.05) * 900); hand(sx, sy, 340, 0, sty, fade(o, 0.2, 0.3) * (light and 0.8 or 0.92), light) end
            FX.add({ life = 1.5, w0 = function(o, k, t) grip(o, t) end, w1 = function(o, k, t) grip(o, t, true) end })
        end
        for _, o in ipairs(list) do Z.hold(o.z, 1.6, 0) end
        local lift = 0.75
        ES.during(1.1, function(dt, t)
            local h = lift * min(1, t / 0.55) * (2 - min(1, t / 0.55))
            for i, o in ipairs(list) do if not o.z:isDead() then
                Z.put(o.z, o.x + sin(t * 5 + i) * 0.05, o.y + cos(t * 4 + i) * 0.05, floor(c.z) + h); o.z:setDirectionAngle((i * 60 + t * 90) % 360)
                if ZombRand(12) == 0 then FX.bits(o.x, o.y, c.z, sty, { n = 1, sp = 0.4, vz = 90, up = 20, size = 15 }) end
            end end
        end, function()
            local tx, ty, dir = ES.aimNow(c)
            local n = 0
            ES.during(0.14, function(dt, t, k)
                for _, o in ipairs(list) do if not o.z:isDead() then
                    if s.throw then Z.put(o.z, o.x + cos(dir) * s.throw * k, o.y + sin(dir) * s.throw * k, floor(c.z) + lift * (1 - k)) else o.z:setZ(floor(c.z) + lift * (1 - k)) end
                end end
            end, function()
                for i, o in ipairs(list) do if not o.z:isDead() then
                    o.z:setZ(floor(c.z)); Z.free(o.z)
                    local zx, zy = o.z:getX(), o.z:getY()
                    if i <= 10 then FX.decal("crack", zx, zy, c.z, 0.9, 4, sty.c, rint(4) - 1, true); FX.ring(zx, zy, c.z, 0.1, 1.3, 0.35, sty.c, 1, 0.8); FX.bits(zx, zy, c.z, S.earth, { n = 4, sp = 2.5, vz = 170, g = 480, up = 5, size = 14 }) end
                    Z.hurt(o.z, s.dmg * c.w, { src = src(c), down = true, push = s.throw and 4 or 0.9, up = not s.throw, st = s.st, sec = s.stSec, pow = c.w, c = sty.k })
                end end
                FX.shake(9, 0.4); FX.sound("rock", x, y, c.z); FX.sound("impact", x, y, c.z)
            end)
        end)
    end,
    txt = function(s, w) return _L("\230\138\138\233\188\160\230\168\153\232\153\149 ", 2897) .. N(s.r) .. _L(" \230\160\188\229\133\167\231\154\132\230\174\173\229\177\141\239\188\136\230\156\128\229\164\154 ", 2898) .. (s.n or 20) .. _L(" \233\154\187\239\188\137\230\143\144\229\136\176\229\141\138\231\169\186\239\188\140\229\134\141", 2899) .. (s.throw and _L("\230\156\157\233\188\160\230\168\153\230\150\185\229\144\145\230\137\148\229\135\186\229\142\187", 2900) or _L("\231\139\160\231\139\160\231\160\184\229\156\168\229\156\176\228\184\138", 2901)) .. _L("\239\188\140\229\130\183\229\174\179 ", 2861) .. D(s, w) .. stText(s) end,
}
-- 20 \231\178\190\231\165\158\230\142\167\229\136\182
K.mind = {
    cast = function(c)
        local s, sty = c.s, c.S
        castPose(c, true)
        local x, y, r = c.tx, c.ty, s.r * c.rg
        if s.self then x, y = c.x, c.y end
        FX.circle(x, y, c.z, r, 1.6, sty, { spin = 2 }); FX.sound(s.mode == "freeze" and "freeze" or s.mode == "root" and "chains" or s.mode == "fear" and "roar" or s.mode == "mark" and "heart" or sty.s[1], x, y, c.z)
        for i = 0, 2 do ES.after(i * 0.16, function() FX.ring(x, y, c.z, 0.2, r * 1.1, 0.7, i == 1 and sty.k or sty.c, i == 1 and 0 or 2, 0.8) end) end
        local list = Z.near(x, y, c.z, r, s.n or 60)
        for i, o in ipairs(list) do ES.after(i * 0.01, function()
            Z.give(o.z, s.mode, s.sec * c.tm, c.w)
            if s.dmg then Z.hurt(o.z, s.dmg * c.w, { dot = true, c = sty.k }) end
            if i <= 24 then FX.bits(o.x, o.y, c.z, sty, { n = 3, sp = 0.6, vz = 60, g = 0, up = 120, size = 17, life = 0.9 }) end
        end) end
    end,
    txt = function(s, w)
        local m = { sleep = _L("\233\153\183\229\133\165\230\178\137\231\157\161\239\188\140\228\184\128\229\139\149\228\184\141\229\139\149", 2902), fear = _L("\229\154\135\229\190\151\230\142\137\233\160\173\229\176\177\232\183\145", 2903), charm = _L("\229\128\146\230\136\136\239\188\140\229\142\187\229\146\172\232\135\170\229\183\177\231\154\132\229\144\140\233\161\158", 2904), stun = _L("\230\154\136\229\156\168\229\142\159\229\156\176", 2905), freeze = _L("\229\135\141\230\136\144\229\134\176\233\155\149", 2906), slow = _L("\229\139\149\228\189\156\232\174\138\229\190\151\230\165\181\230\133\162", 2907), root = _L("\232\162\171\231\186\143\229\156\168\229\142\159\229\156\176", 2908), mark = _L("\232\162\171\230\173\187\228\186\161\230\168\153\232\168\152\239\188\140\229\143\151\229\136\176\231\154\132\229\130\183\229\174\179\229\138\160\228\186\148\230\136\144", 2909) }
        return (s.self and "" or _L("\233\188\160\230\168\153\232\153\149 ", 2910)) .. N(s.r) .. _L(" \230\160\188\229\133\167\231\154\132\230\174\173\229\177\141", 2911) .. (s.n and _L("\239\188\136\230\156\128\229\164\154 ", 2912) .. s.n .. _L(" \233\154\187\239\188\137", 5885) or "") .. (m[s.mode] or "") .. _L("\239\188\140\230\140\129\231\186\140 ", 2913) .. N(s.sec) .. _L(" \231\167\146", 2757) .. (s.dmg and _L("\239\188\140\229\143\166\229\143\151 ", 2914) .. D(s, w) .. _L(" \229\130\183\229\174\179", 2875) or "")
    end,
}

-- =====================================================================
-- 21 \230\153\130\233\150\147\229\129\156\230\173\162 / 22 \230\153\130\233\150\147\230\184\155\233\128\159 / 23 \230\153\130\229\133\137\229\128\146\230\181\129
-- =====================================================================
-- \230\149\180\229\128\139\231\149\171\233\157\162\229\142\187\232\137\178\239\188\154on 0\239\189\1581\239\188\140dark \229\163\147\230\154\151\229\164\154\229\176\145\239\188\140edge \233\130\138\231\183\163\233\129\142\230\184\161\229\185\190\230\160\188
local function gray(on, dark, edge)
    local sm = getSearchMode()
    if on then
        sm:setOverride(0, true); sm:setEnabled(0, true)
        sm:getDesat(0):setAll(on); sm:getBlur(0):setAll(0); sm:getDarkness(0):setAll(dark or 0.12); sm:getGradientWidth(0):setAll(edge or 6); sm:getRadius(0):setAll(40)
    else sm:setEnabled(0, false); sm:setOverride(0, false) end
end
ES.gray = gray
-- =====================================================================
-- \230\153\130\233\150\147\229\129\156\228\189\143\228\187\165\229\190\140\239\188\140\231\169\186\232\149\169\232\149\169\231\154\132\228\184\150\231\149\140\232\163\161\229\143\170\229\137\169\228\184\128\233\154\187\229\164\167\233\144\152\239\188\154\230\187\180\227\128\129\231\173\148\227\128\129\230\187\180\227\128\129\231\173\148\239\188\140\231\167\146\233\135\157\228\184\128\230\160\188\228\184\128\230\160\188\232\183\179
-- o\239\188\154sec \229\164\154\228\185\133\239\188\136nil = \231\155\180\229\136\176 stop() \232\191\148\229\155\158 true\239\188\137, gap \229\185\190\231\167\146\233\159\191\228\184\128\228\184\139, sty \229\133\131\231\180\160, drag \230\133\162\229\139\149\228\189\156\239\188\136\233\144\152\233\157\162\230\155\180\230\183\161\227\128\129\232\129\178\233\159\179\230\155\180\230\130\182\239\188\137
-- =====================================================================
local clockOn = nil
function ES.clockwork(o)
    if clockOn then clockOn.dead = true end                    -- \229\144\140\230\153\130\229\143\170\230\156\137\228\184\128\233\154\187\233\144\152
    local me = { t = 0, n = 0, jump = 9, hum = 0 }
    clockOn = me
    local sty, sec, base = o.sty or S.time, o.sec or 1e9, o.gap or 0.5
    local nt = o.wait or 0.6
    local p = o.at or ES.me()                                     -- at\239\188\154\233\144\152\230\148\190\229\156\168\232\170\176\232\133\179\228\184\139\239\188\136\229\136\165\228\186\186\229\129\156\231\154\132\230\153\130\233\150\147\239\188\140\233\144\152\229\156\168\228\187\150\233\130\163\233\130\138\239\188\137
    local x, y, z = p:getX(), p:getY(), p:getZ()
    local a0 = -0.7854
    local function live() return clockOn == me and not me.dead end
    me.task = ES.during(sec, function(dt, t)
        if not live() or o.stop and o.stop() then me.dead = true; return true end          -- \230\140\137\228\186\134\231\185\188\231\186\140\239\188\154\233\144\152\233\157\162\232\183\159\232\145\151\230\148\182\230\142\137
        me.t, me.jump = t, me.jump + dt
        if t >= me.hum then me.hum = t + 4.2; if sec - t > 2.5 then FX.sound("timehum") end end
        if t < nt or t > sec - 0.45 then return end
        local left = sec - t
        me.n, me.jump = me.n + 1, 0
        FX.sound(me.n % 2 == 1 and "tick1" or "tock1")
        nt = t + (o.drag and base or left < 1.5 and base * 0.36 or left < 3.2 and base * 0.64 or base)          -- \229\191\171\229\136\176\230\153\130\233\150\147\228\186\134\239\188\140\232\182\138\232\181\176\232\182\138\230\128\165
        if left < 3.2 and me.n % 4 == 1 and not o.drag then FX.sound("heart") end
        -- \230\175\143\233\159\191\228\184\128\228\184\139\239\188\140\228\184\128\229\156\136\229\190\136\230\183\161\231\154\132\230\179\162\231\180\139\229\190\158\232\133\179\228\184\139\232\149\169\229\135\186\229\142\187
        local q = o.at or ES.me()
        if me.n % 2 == 1 then FX.ring(q:getX(), q:getY(), q:getZ(), 0.4, 5.5, 0.8, sty.c, 0, 0.30) end
        FX.shot(0.16, function(F, k) F.zoom = F.zoom + 0.006 * (1 - k); F.exp = F.exp + 0.025 * (1 - k) end)
    end)
    FX.add({ life = sec == 1e9 and 1e9 or sec + 0.3, g1 = function(e, k, t)
        if not live() then e.fadeT = e.fadeT or t; if t - e.fadeT > 0.4 then e.dead = true; return end end
        local v = (e.fadeT and 1 - (t - e.fadeT) / 0.4 or 1) * min(1, t / 0.6) * (sec - t < 0.4 and max(0, (sec - t) / 0.4) or 1) * (o.drag and 0.45 or 0.8)
        if v <= 0 then return end
        -- \231\167\146\233\135\157\239\188\154\231\140\155\229\156\176\232\183\179\228\184\128\230\160\188\239\188\140\233\129\142\233\160\173\228\184\128\233\187\158\229\134\141\229\189\136\229\155\158\228\190\134
        local j = min(1, me.jump / 0.22)
        local e2 = 1 - (1 - j) ^ 3 + 0.35 * sin(j * pi) * (1 - j)
        local ang = a0 + (me.n - 1 + e2) * TAU / 60 * 5
        local r = 3.6
        flat(T.clockface, x, y, z, r, a0, sty.c[1], sty.c[2], sty.c[3], 0.46 * v, 0); flat(T.clockface, x, y, z, r * 1.16, t * 0.06, sty.c[1], sty.c[2], sty.c[3], 0.34 * v, 3)
        flat(T.clockface, x, y, z, r * 0.98, ang, sty.k[1], sty.k[2], sty.k[3], 0.95 * v, 2); flat(T.clockface, x, y, z, r * 0.98, a0 + (ang - a0) / 12, sty.k[1], sty.k[2], sty.k[3], 0.7 * v, 1)
        if me.jump < 0.3 then flat(T.clockface, x, y, z, r * 1.02, a0, sty.k[1], sty.k[2], sty.k[3], 0.5 * v * (1 - me.jump / 0.3), 0) end
    end })
    return me
end
function ES.clockStop() if clockOn then clockOn.dead = true; clockOn = nil end end
K.timestop = {
    cast = function(c)
        local s, sty = c.s, c.S
        local sec = s.sec * c.tm
        FX.sound("timestop"); FX.sound("deep")
        for i = 0, 4 do ES.after(i * 0.08, function() FX.ring(c.x, c.y, c.z, 0.2, 20, 1.0, i % 2 == 0 and sty.c or sty.k, i % 2, 0.8) end) end
        FX.burst(c.x, c.y, c.z, 66, 520, sty.k, 0.45); FX.shake(10, 0.6); FX.flash(sty.k, 0.45, 0.35)
        FX.circle(c.x, c.y, c.z, 7, sec + 0.4, sty, { spin = -0.18, a = 0.75 })
        -- \231\129\176\231\153\189\229\190\158\231\149\171\233\157\162\229\155\155\229\145\168\229\190\128\228\184\173\233\150\147\230\148\182\239\188\140\230\156\128\229\190\140\229\143\170\229\137\169\228\189\160\232\135\170\229\183\177\233\130\132\230\156\137\233\161\143\232\137\178
        gray(1, 0.06, 5)
        FX.veil({ 0.93, 0.95, 1 }, 0.17, 0.7)
        ES.during(0.75, function(dt, t, k) getSearchMode():getRadius(0):setAll(0.9 + 30 * (1 - k) ^ 1.6) end, function() getSearchMode():getRadius(0):setAll(0.9) end)
        Z.stopWorld(sec)
        -- \229\129\156\229\156\168\229\141\138\231\169\186\231\154\132\233\144\152\227\128\129\233\189\146\232\188\170\229\146\140\231\129\176\229\161\181
        for i = 1, 18 do local a, d, u, q = rnd(0, TAU), rnd(2, 11), rnd(30, 190), rnd(26, 52); FX.add({ life = sec, w1 = function(o, k, t) local sx, sy = at(c.x + cos(a) * d, c.y + sin(a) * d, c.z, u); spr(T.bits, sx, sy, q, q, a, sty.c[1], sty.c[2], sty.c[3], fade(o, 0.4, 0.3) * 0.7, i % 2 == 0 and 42 or 40) end }) end
        local motes = {}
        for i = 1, 46 do motes[i] = { x = c.x + rnd(-11, 11), y = c.y + rnd(-11, 11), u = rnd(6, 260), s = rnd(4, 11) } end
        FX.add({ life = sec, w1 = function(o, k, t) local v = fade(o, 0.5, 0.2) * 0.8; for i = 1, #motes do local m = motes[i]; local sx, sy = at(m.x, m.y, c.z, m.u); spr(T.glow, sx, sy, m.s, m.s, 0, 1, 1, 1, v) end end })
        ES.clockwork({ sec = sec, sty = sty })
        ES.after(max(0.1, sec - 0.55), function() FX.sound("timego") end)
        ES.onTimeGo = function()
            local p = ES.me()
            FX.veil(nil, 0, 0.45)
            ES.during(0.7, function(dt, t, k) getSearchMode():getRadius(0):setAll(38 * k * k) end, function() gray(false) end)      -- \233\161\143\232\137\178\229\190\158\228\189\160\232\133\179\228\184\139\229\190\128\229\164\150\233\139\170\229\155\158\229\142\187
            FX.flash(sty.k, 0.4, 0.3); FX.shake(9, 0.4)
            for i = 0, 2 do ES.after(i * 0.07, function() FX.ring(p:getX(), p:getY(), c.z, 0.2, 18, 0.7, sty.k, 0, 0.8) end) end
        end
    end,
    txt = function(s) return _L("\232\174\147\230\149\180\229\128\139\228\184\150\231\149\140\229\129\156\228\184\139 ", 2915) .. N(s.sec) .. _L(" \231\167\146\239\188\140\231\149\171\233\157\162\232\174\138\230\136\144\231\129\176\231\153\189\239\188\140\229\143\170\230\156\137\228\189\160\232\131\189\229\139\149\227\128\130\230\156\159\233\150\147\230\137\147\229\135\186\231\154\132\229\130\183\229\174\179\229\133\168\233\131\168\232\168\152\232\145\151\239\188\140\230\153\130\233\150\147\230\129\162\229\190\169\231\154\132\233\130\163\228\184\128\229\136\187\228\184\128\232\181\183\231\148\159\230\149\136\239\188\140\230\174\173\229\177\141\229\144\140\230\153\130\233\163\155\229\135\186\229\142\187", 2916) end,
}
K.slow = {
    cast = function(c)
        local s, sty = c.s, c.S
        local sec, r = s.sec * c.tm, s.r * c.rg
        FX.sound("timestop"); FX.circle(c.x, c.y, c.z, r * 0.7, sec, sty, { follow = c.p, spin = 0.2 })
        ES.clockwork({ sec = sec, sty = sty, gap = 1.05, drag = true })          -- \230\153\130\233\150\147\232\174\138\230\133\162\239\188\154\233\144\152\228\185\159\232\181\176\229\190\151\229\143\136\230\133\162\229\143\136\230\178\137
        gray(0.62, 0.05, 6); FX.veil({ 0.85, 0.92, 1 }, 0.08, 0.6)
        ES.during(0.6, function(dt, t, k) getSearchMode():getRadius(0):setAll(26 * (1 - k)) end)
        ES.after(sec - 0.1, function() FX.sound("timego"); FX.veil(nil, 0, 0.5); ES.during(0.6, function(dt, t, k) getSearchMode():getRadius(0):setAll(38 * k * k) end, function() gray(false) end) end)
        FX.add({ life = sec, w1 = function(o, k, t) local sx, sy = at(c.p:getX(), c.p:getY(), c.z, 60); local q = r * 128 * min(1, t / 0.5); spr(T.dome, sx, sy, q, q * 0.62, 0, sty.c[1], sty.c[2], sty.c[3], fade(o, 0.3, 0.4) * 0.5, 1) end })
        local nd = 0
        ES.during(sec, function(dt, t) if t >= nd then nd = t + 0.4; for _, o in ipairs(Z.near(c.p:getX(), c.p:getY(), c.z, r)) do Z.give(o.z, "slow", 0.9, 1.5) end end end)
        if s.stats then ES.addBuff(s.id, sec, s.stats, c.w) end
    end,
    txt = function(s, w) return N(s.sec) .. _L(" \231\167\146\229\133\167\239\188\140\232\186\171\233\130\138 ", 2917) .. N(s.r) .. _L(" \230\160\188\231\154\132\230\174\173\229\177\141\230\133\162\229\190\151\229\131\143\232\157\184\231\137\155", 2918) .. (s.stats and _L("\239\188\140\229\144\140\230\153\130\228\189\160", 2919) .. ES.statText(s.stats, w) or "") end,
}
K.rewind = {
    can = function(c)
        if c.p:getVehicle() then ES.say(c.p, _L("\229\156\168\232\187\138\232\163\161\231\148\168\228\184\141\228\186\134", 2863), false); return false end
        if not ES.history(c.p, c.s.sec) then ES.say(c.p, _L("\233\130\132\230\178\146\230\156\137\229\143\175\228\187\165\229\155\158\229\142\187\231\154\132\230\153\130\233\150\147", 2920), false); return false end
    end,
    cast = function(c)
        local s, sty, p = c.s, c.S, c.p
        local h = ES.history(p, s.sec)
        if not h then return false end
        ES.every(0.065, 9, function(i) FX.sound(i % 2 == 0 and "tick1" or "tock1") end)          -- \230\140\135\233\135\157\233\163\155\229\191\171\229\156\176\229\190\128\229\155\158\230\146\165
        FX.sound("timego"); FX.circle(c.x, c.y, c.z, 2.6, 1.2, sty, { spin = -6 }); FX.portal(c.x, c.y, c.z, 180, 0.6, sty)
        for i, q in ipairs(h.path) do ES.after(i * 0.03, function() FX.ghost(q[1], q[2], c.z, 0.7, sty.c, 1, false, 0.75, i % 3 == 1) end) end
        ES.safeFor(1.5); gray(0.7, 0.05)
        ES.after(0.45, function()
            ES.movePlayer(p, h.x, h.y); ES.restoreBody(p, h); gray(false)
            ES.phys.repair(s.sec)
            FX.circle(h.x, h.y, c.z, 2.6, 1.2, sty, { spin = 6 }); FX.portal(h.x, h.y, c.z, 190, 0.7, sty); FX.flash(sty.k, 0.25, 0.3)
            if s.dmg then nova(c, h.x, h.y, (s.r or 4) * c.rg, s.dmg) end
        end)
    end,
    txt = function(s, w) return _L("\229\155\158\229\136\176 ", 2921) .. N(s.sec) .. _L(" \231\167\146\229\137\141\231\154\132\228\189\141\231\189\174\229\146\140\232\186\171\233\171\148\231\139\128\230\133\139\239\188\140\233\128\153\230\174\181\230\153\130\233\150\147\229\143\151\231\154\132\229\130\183\227\128\129\232\162\171\229\146\172\231\154\132\229\130\183\229\143\163\233\131\189\231\149\182\230\178\146\231\153\188\231\148\159\239\188\140\230\137\147\231\162\142\231\154\132\231\137\134\228\185\159\230\156\131\229\190\169\229\142\159", 2922) .. (s.dmg and _L("\239\188\140\232\144\189\233\187\158\231\136\134\231\153\188 ", 2923) .. D(s, w) .. _L(" \229\130\183\229\174\179", 2875) or "") end,
}

-- =====================================================================
-- 24 \229\136\134\232\186\171 / 25 \229\143\172\229\150\154\239\188\136\233\163\155\229\138\141\227\128\129\233\157\136\233\171\148\227\128\129\231\132\161\228\186\186\230\169\159\239\188\137/ 26 \229\156\150\233\168\176 / 27 \229\156\176\233\155\183
-- =====================================================================
K.clone = {
    cast = function(c)
        local s, sty = c.s, c.S
        FX.sound(sty.s[1]); FX.ring(c.x, c.y, c.z, 0.2, 3, 0.5, sty.c, 2, 0.9)
        local sec, n = s.sec * c.tm, s.n
        for i = 1, n do
            local a = c.dir + (i - (n + 1) / 2) * (TAU / max(4, n))
            local x, y = c.x + cos(a) * 3.2, c.y + sin(a) * 3.2
            local ox, oy, f, flip = c.x, c.y, rint(3) - 1, rint(2) == 1
            -- \229\190\158\228\189\160\232\186\171\228\184\138\232\183\145\229\135\186\228\190\134\231\154\132\231\156\159\228\186\186\229\136\134\232\186\171\239\188\140\229\139\149\228\189\156\229\146\140\228\189\160\229\144\140\230\173\165\239\188\155\232\186\171\228\184\138\231\189\169\228\184\128\229\177\164\233\161\143\232\137\178\239\188\140\229\165\189\229\146\140\230\156\172\228\186\186\229\136\134\233\150\139
            ES.after(0.02, function() FX.mist(x, y, c.z, { 0.55 + sty.c[1] * 0.3, 0.55 + sty.c[2] * 0.3, 0.55 + sty.c[3] * 0.3 }, 150, 0.7, 0.6, 30) end)
            FX.add({ life = sec, g0 = function(o, k, t)
                local q = min(1, t / 0.3)
                FX.body(ox + (x - ox) * q, oy + (y - oy) * q, c.z)
            end, w1 = function(o, k, t)
                local q = min(1, t / 0.3)
                local sx, sy = at(ox + (x - ox) * q, oy + (y - oy) * q, c.z, -8)
                local v = fade(o, 0.1, 0.3)
                spr(T.human, sx, sy, 76 * (flip and -1 or 1), 150, 0, sty.c[1], sty.c[2], sty.c[3], v * (0.10 + 0.05 * sin(t * 9 + i) + max(0, 0.5 - t)), 0, 1)
                spr(T.glow, sx, sy - 66, 150, 210, 0, sty.c[1], sty.c[2], sty.c[3], v * 0.30)
            end })
            local nd = 0
            ES.during(sec, function(dt, t)
                if t < nd then return end
                nd = t + 0.6
                for _, o in ipairs(Z.near(x, y, c.z, 11, 16)) do
                    o.z:setTarget(nil)
                    if o.d > 1.3 then o.z:pathToLocationF(x, y, floor(c.z)) elseif s.dmg and ZombRand(2) == 0 then FX.slash(o.x, o.y, c.z, atan2(o.y - y, o.x - x), 150, sty, { life = 0.2 }); Z.hurt(o.z, s.dmg * 0.4 * c.w, { src = { x = x, y = y }, c = sty.k }) end
                end
            end, function() if s.dmg then impact(c, x, y, s.r or 2.4, true); area(c, x, y, (s.r or 2.4) * c.rg, s.dmg, { push = 2, down = true }) else FX.bits(x, y, c.z, sty, { n = 14, sp = 2, up = 70, size = 18 }) end end)
        end
        ES.addBuff(s.id, min(3, sec), { hide = 1 }, 1)
    end,
    txt = function(s, w) return _L("\229\136\134\229\135\186 ", 2924) .. s.n .. _L(" \229\128\139\229\136\134\232\186\171\239\188\140", 2925) .. N(s.sec) .. _L(" \231\167\146\229\133\167\230\138\138\233\153\132\232\191\145\231\154\132\230\174\173\229\177\141\233\131\189\229\188\149\233\129\142\229\142\187", 2926) .. (s.dmg and _L("\239\188\140\229\136\134\232\186\171\230\156\131\233\130\132\230\137\139\239\188\140\230\182\136\229\164\177\230\153\130\231\136\134\231\130\184\239\188\140", 2927) .. N(s.r or 2.4) .. _L(" \230\160\188\229\133\167\229\130\183\229\174\179 ", 2818) .. D(s, w) or "") end,
}
K.summon = {
    cast = function(c)
        local s, sty = c.s, c.S
        FX.sound(s.snd or (s.look == "sword" and "swords" or s.look == "gear" and "machine" or s.look == "ghost" and "ghost" or s.look == "bat" and "wings" or "summon"))
        local sec, n, list = s.sec * c.tm, s.n, {}
        for i = 1, n do list[i] = { ready = 0.5 + i * 0.12 } end
        local f = ({ sword = 0, spear = 2, dagger = 7, scythe = 4 })[s.look]
        local g = ({ orb = -1, bat = 44, ghost = 48, star = 11, skull = 15, butterfly = 62, eye = 43, gear = 40 })[s.look or "orb"]
        FX.add({ life = sec, w1 = function(o, k, t)
            local a0 = fade(o, 0.4, 0.4)
            local x, y, z = c.p:getX(), c.p:getY(), c.p:getZ()
            for i = 1, n do
                local q = list[i]
                local a = t * 2.1 + i * TAU / n
                q.x, q.y, q.up = x + cos(a) * 1.25, y + sin(a) * 1.25, 100 + sin(t * 3 + i * 1.7) * 14
                local on = t >= q.ready and 1 or 0.35
                local sx, sy = at(q.x, q.y, z, q.up)
                spr(T.glow, sx, sy, 80, 80, 0, sty.c[1], sty.c[2], sty.c[3], a0 * 0.7 * on)
                if f then spr(T.arms, sx, sy, 34, 68, 0.12 * sin(t * 4 + i), 0.55 + sty.c[1] * 0.45, 0.55 + sty.c[2] * 0.45, 0.55 + sty.c[3] * 0.45, a0 * on, f)
                elseif g and g >= 0 then spr(T.bits, sx, sy, 42, 42, sin(t * 6 + i) * 0.3, sty.k[1], sty.k[2], sty.k[3], a0 * on, g) else spr(T.glow, sx, sy, 34, 34, 0, 1, 1, 1, a0 * on); spr(T.flare, sx, sy, 70, 70, t * 2, sty.k[1], sty.k[2], sty.k[3], a0 * on * 0.8) end
            end
        end })
        ES.during(sec, function(dt, t)
            for i = 1, n do
                local q = list[i]
                if q.x and t >= q.ready then
                    local tg = Z.near(c.p:getX(), c.p:getY(), c.p:getZ(), (s.range or 9) * c.rg, 5, true)
                    local o = tg[#tg > 0 and rint(#tg) or 1]
                    if o then
                        q.ready = t + (s.gap or 1.2) * rnd(0.85, 1.15)
                        shoot(c, q.x, q.y, atan2(o.y - q.y, o.x - q.x), { look = f and s.look or ({ bat = "skull", ghost = "ghosthead", skull = "ghosthead", star = "star" })[s.look] or "orb", spd = 19, range = 12, size = s.size or 17, dmg = s.dmg, homing = true, up = q.up, r = s.r })
                    end
                end
            end
            return c.p:isDead()
        end)
    end,
    txt = function(s, w)
        local nm = { sword = _L("\233\163\155\229\138\141", 2794), spear = _L("\229\133\137\230\167\141", 2928), dagger = _L("\233\163\155\229\136\128", 2797), scythe = _L("\230\173\187\233\144\174", 2929), orb = _L("\229\133\137\231\144\131", 2930), bat = _L("\232\161\128\232\157\160", 2931), ghost = _L("\230\128\168\233\157\136", 2805), star = _L("\230\152\159\232\190\176", 2932), skull = _L("\233\170\183\233\171\143", 2933), butterfly = _L("\233\157\136\232\157\182", 2934), eye = _L("\233\173\148\231\156\188", 2935), gear = _L("\230\169\159\233\151\156", 2936) }
        return _L("\229\143\172\228\190\134 ", 2937) .. s.n .. _L(" \229\128\139", 5883) .. (s.lookName or nm[s.look or "orb"]) .. _L("\231\185\158\232\145\151\228\189\160\232\189\137 ", 2938) .. N(s.sec) .. _L(" \231\167\146\239\188\140\232\135\170\229\139\149\230\148\187\230\147\138 ", 2939) .. N(s.range or 9) .. _L(" \230\160\188\229\133\167\231\154\132\230\174\173\229\177\141\239\188\140\230\175\143\230\172\161\229\130\183\229\174\179 ", 2940) .. D(s, w) .. stText(s)
    end,
}
K.turret = {
    cast = function(c)
        local s, sty = c.s, c.S
        castPose(c)
        local x, y, sec = c.tx, c.ty, s.sec * c.tm
        FX.circle(x, y, c.z, 1.5, sec, sty, {}); FX.sound(sty == S.system and "machine" or "summon", x, y, c.z); FX.light(x, y, c.z, sty.c, 6, min(sec, 5))
        FX.add({ life = sec, w0 = function(o, k, t) local q = min(1, t / 0.25) * min(1, (o.life - t) / 0.3); local sx, sy = at(x, y, c.z, 14 + sin(t * 2) * 6); local b = sty.solid or { 0.6 + sty.c[1] * 0.4, 0.6 + sty.c[2] * 0.4, 0.6 + sty.c[3] * 0.4 }; spr(T.crystal, sx, sy, 74 * q, 150 * q, 0, b[1], b[2], b[3], 1, 1, 1) end,
            w1 = function(o, k, t) local sx, sy = at(x, y, c.z, 150 + sin(t * 2) * 6); spr(T.glow, sx, sy, 150, 150, 0, sty.c[1], sty.c[2], sty.c[3], 0.8 * fade(o, 0.3, 0.3)); spr(T.flare, sx, sy, 110, 110, t * 2, sty.k[1], sty.k[2], sty.k[3], fade(o, 0.3, 0.3)) end })
        local nd = 0.4
        ES.during(sec, function(dt, t)
            if t < nd then return end
            nd = t + (s.gap or 0.6)
            local tg = Z.near(x, y, c.z, s.range * c.rg, 6, true)
            local o = tg[#tg > 0 and rint(#tg) or 1]
            if not o then return end
            if sty.elec then
                FX.arc({ x = x, y = y, z = c.z }, { x = o.x, y = o.y, z = c.z }, sty, 48, 0.3, 150, 62); FX.burst(o.x, o.y, c.z, 62, 100, sty.k); FX.sound("zap", x, y, c.z)
                Z.hurt(o.z, s.dmg * c.w, { src = { x = x, y = y }, st = s.st, sec = s.stSec, pow = c.w, c = sty.k })
            else shoot(c, x, y, atan2(o.y - y, o.x - x), { look = s.look or (sty.spike == "crystal" and "ice") or "orb", spd = 20, range = s.range + 2, size = 20, dmg = s.dmg, homing = true, up = 140, r = s.r, ghost = true }) end
        end)
    end,
    txt = function(s, w) return _L("\229\156\168\233\188\160\230\168\153\232\153\149\231\171\139\232\181\183\228\184\128\229\186\167", 2941) .. (s.lookName or _L("\230\176\180\230\153\182\229\161\148", 2942)) .. _L("\239\188\140", 1792) .. N(s.sec) .. _L(" \231\167\146\229\133\167\230\175\143 ", 2943) .. N(s.gap or 0.6) .. _L(" \231\167\146\232\135\170\229\139\149\230\148\187\230\147\138 ", 2944) .. N(s.range) .. _L(" \230\160\188\229\133\167\231\154\132\230\174\173\229\177\141\239\188\140\230\175\143\230\172\161\229\130\183\229\174\179 ", 2940) .. D(s, w) .. stText(s) end,
}
K.trap = {
    cast = function(c)
        local s, sty = c.s, c.S
        castPose(c)
        for i = 1, s.n do
            local a = i * TAU / s.n
            local x, y = c.tx + (s.n > 1 and cos(a) * 1.5 or 0), c.ty + (s.n > 1 and sin(a) * 1.5 or 0)
            local ring = FX.circle(x, y, c.z, 0.85, s.sec, sty, { spin = 1.4 })
            ES.after(0.4, function() ES.during(s.sec - 0.5, function()
                if #Z.near(x, y, c.z, 1.15, 1) > 0 then impact(c, x, y, s.r, true); area(c, x, y, s.r * c.rg, s.dmg, { push = 2.6, down = true }); crash(c, x, y, s.r); FX.stop(ring, 0.1); return true end
            end) end)
        end
        FX.sound("charge", c.tx, c.ty, c.z)
    end,
    txt = function(s, w) return _L("\229\156\168\233\188\160\230\168\153\232\153\149\229\159\139\228\184\139 ", 2945) .. s.n .. _L(" \229\128\139\230\179\149\233\153\163\233\153\183\233\152\177\239\188\140\230\174\173\229\177\141\232\184\169\228\184\138\229\176\177\231\136\134\239\188\140", 2946) .. N(s.r) .. _L(" \230\160\188\229\133\167\229\130\183\229\174\179 ", 2818) .. D(s, w) .. _L("\239\188\140", 1792) .. N(s.sec) .. _L(" \231\167\146\229\190\140\229\164\177\230\149\136", 2947) .. stText(s) end,
}

-- =====================================================================
-- 28 \230\151\139\229\136\131 / 29 \232\187\140\233\129\147\231\130\174 / 30 \229\156\176\233\156\135
-- =====================================================================
K.spin = {
    cast = function(c)
        local s, sty = c.s, c.S
        local sec, r = s.sec * c.tm, s.r * c.rg
        FX.sound("swords")
        local f = ({ sword = 0, axe = 5, scythe = 4, spear = 2, hammer = 6 })[s.look or "sword"]
        local n = s.n or 4
        FX.add({ life = sec, w1 = function(o, k, t)
            local v = fade(o, 0.15, 0.25)
            local x, y, z = c.p:getX(), c.p:getY(), c.p:getZ()
            for i = 1, n do
                local a = t * 11 + i * TAU / n
                local sx, sy = at(x + cos(a) * r * 0.8, y + sin(a) * r * 0.8, z, 62)
                local d = sang(-sin(a), cos(a))
                spr(T.arms, sx, sy, r * 26, r * 52, d + pi / 2, 0.6 + sty.c[1] * 0.4, 0.6 + sty.c[2] * 0.4, 0.6 + sty.c[3] * 0.4, v, f); spr(T.glow, sx, sy, r * 60, r * 60, 0, sty.c[1], sty.c[2], sty.c[3], v * 0.5)
            end
        end, g1 = function(o, k, t)
            local v = fade(o, 0.15, 0.25)
            local x, y, z = c.p:getX(), c.p:getY(), c.p:getZ()
            for i = 0, 1 do flat(T.slash, x, y, z, r * 1.15, t * 11 + i * pi, sty.c[1], sty.c[2], sty.c[3], v, 3, 60); flat(T.slashcore, x, y, z, r * 1.15, t * 11 + i * pi, sty.k[1], sty.k[2], sty.k[3], v, 3, 60) end
        end })
        local nd = 0
        ES.during(sec, function(dt, t)
            if t < nd then return end
            nd = t + 0.22
            local x, y, z = c.p:getX(), c.p:getY(), c.p:getZ()
            for _, o in ipairs(Z.near(x, y, z, r)) do Z.hurt(o.z, s.dps * 0.22 * c.w, { src = { x = x, y = y }, push = 0.7, st = s.st, sec = s.stSec, pow = c.w, c = sty.k }); if ZombRand(2) == 0 then FX.bits(o.x, o.y, z, S.blood, { n = 2, sp = 2.5, up = 66, size = 12, life = 0.45 }) end end
            if ZombRand(3) == 0 then FX.sound("slash") end
            dent(c, x, y, r * 0.9, 0.3)
            return c.p:isDead()
        end)
    end,
    txt = function(s, w) return N(s.sec) .. _L(" \231\167\146\229\133\167\229\136\128\229\136\131\231\185\158\232\186\171\231\139\130\232\189\137\239\188\140", 2948) .. N(s.r) .. _L(" \230\160\188\229\133\167\230\175\143\231\167\146\229\130\183\229\174\179 ", 2949) .. D(s, w, "dps") .. _L("\239\188\140\229\143\175\228\187\165\233\130\138\232\181\176\233\130\138\232\189\137", 2950) .. stText(s) end,
}
K.sat = {
    cast = function(c)
        local s, sty = c.s, c.S
        castPose(c, true)
        local x, y, sec, r = c.tx, c.ty, s.sec * c.tm, s.r * c.rg
        FX.circle(x, y, c.z, r * 1.4, 0.9, sty, {}); FX.sound("charge", x, y, c.z)
        ES.after(0.6, function()
            FX.flash(sty.k, 0.3, 0.25); FX.sound("bigboom", x, y, c.z)
            FX.add({ life = sec, w1 = function(o, k, t)
                local v = fade(o, 0.1, 0.25)
                local bx, by = at(x, y, c.z, -6)
                local w = r * 150 * v * (1 + sin(t * 37) * 0.05)
                flow(T.beam, bx, by - 1500, bx, by, w * 2, sty.c[1], sty.c[2], sty.c[3], v * 0.6, 0, t, 5); flow(T.beam, bx, by - 1500, bx, by, w, sty.c[1], sty.c[2], sty.c[3], v, 0, t, 7); flow(T.beam, bx, by - 1500, bx, by, w * 1.25, sty.c[1], sty.c[2], sty.c[3], v, 1, t, 9); flow(T.beamcore, bx, by - 1500, bx, by, w * 0.8, sty.k[1], sty.k[2], sty.k[3], v, 0, t, 8)
                spr(T.glow, bx, by, w * 4, w * 2.2, 0, sty.c[1], sty.c[2], sty.c[3], v); spr(T.flare, bx, by - 10, w * 3, w * 1.8, 0, sty.k[1], sty.k[2], sty.k[3], v)
            end, g1 = function(o, k, t) flat(T.rings, x, y, c.z, r * (1 + (t * 2.4) % 1), t, sty.c[1], sty.c[2], sty.c[3], 1 - (t * 2.4) % 1, 2) end })
            local nd, nm = 0, 0
            ES.during(sec, function(dt, t)
                local tx, ty = ES.aimNow(c)
                local dx, dy = tx - x, ty - y
                local L = sqrt(dx * dx + dy * dy)
                local mv = min(L, (s.spd or 5) * dt)
                if L > 0.05 then x, y = x + dx / L * mv, y + dy / L * mv end
                FX.bits(x, y, c.z, sty, { n = 1, r = r * 0.5, sp = 6, vz = 260, g = 420, up = 8, size = 20, life = 0.7 })
                if t >= nm then nm = t + 0.16; FX.decal("scorch", x, y, c.z, r, 7, { 1, 1, 1, 0.7 }, rint(2) - 1); FX.shake(5, 0.25); FX.sound("laser", x, y, c.z); crash(c, x, y, r, 4) end
                while nd <= t do nd = nd + 0.15; area(c, x, y, r, s.dps * 0.15, { dot = true }) end
            end)
        end)
    end,
    txt = function(s, w) return _L("\229\190\158\229\164\169\228\184\138\229\176\132\228\184\139\228\184\128\233\129\147\229\183\168\229\164\167\229\133\137\230\159\177\239\188\140\232\183\159\232\145\151\233\188\160\230\168\153\231\135\146 ", 2951) .. N(s.sec) .. _L(" \231\167\146\239\188\140", 2952) .. N(s.r) .. _L(" \230\160\188\229\133\167\230\175\143\231\167\146\229\130\183\229\174\179 ", 2949) .. D(s, w, "dps") .. stText(s) end,
}
K.quake = {
    cast = function(c)
        local s, sty = c.s, c.S
        castPose(c, true)
        local sec, r = s.sec * c.tm, s.r * c.rg
        local x, y = c.x, c.y
        local ck = { sty.c[1], sty.c[2], sty.c[3], 0.5 }
        FX.decal("crack", x, y, c.z, r, sec + 5, { 0.05, 0.04, 0.03, 0.9 }, rint(4) - 1); FX.decal("crack", x, y, c.z, r, sec + 2, ck, rint(4) - 1, true); FX.circle(x, y, c.z, r * 0.8, sec, sty, { a = 0.7, inner = false }); FX.sound("quake")
        local nd, nv = 0, 0
        ES.during(sec, function(dt, t)
            FX.shake(5, 0.25)
            while nv <= t do
                nv = nv + 0.07
                local a, d = rnd(0, TAU), sqrt(ZombRandFloat(0, 1)) * r
                local px, py = x + cos(a) * d, y + sin(a) * d
                FX.spike(px, py, c.z, sty, { h = rnd(70, 150), hold = 0.35, bits = 2, kind = sty.spike or "rock" }); FX.mist(px, py, c.z, sty.mist or { 0.6, 0.52, 0.42 }, 170, 0.9, 0.45)
                if sty.flame then FX.flame(px, py, c.z, sty, rnd(110, 170), 0.6) end
            end
            while nd <= t do
                nd = nd + 0.45
                area(c, x, y, r, s.dps * 0.45, { down = true, push = 0.9, up = ZombRand(3) == 0 }); FX.sound("rock", x + rnd(-3, 3), y + rnd(-3, 3), c.z)
                local a, d = rnd(0, TAU), r * rnd(0.3, 0.95)
                crash(c, x + cos(a) * d, y + sin(a) * d, 1.8, 2.4)
            end
        end)
    end,
    txt = function(s, w) return _L("\229\164\167\229\156\176\233\156\135\232\163\130 ", 2953) .. N(s.sec) .. _L(" \231\167\146\239\188\140", 2952) .. N(s.r) .. _L(" \230\160\188\229\133\167\231\154\132\230\174\173\229\177\141\231\171\153\233\131\189\231\171\153\228\184\141\231\169\169\239\188\140\230\175\143\231\167\146\229\130\183\229\174\179 ", 2954) .. D(s, w, "dps") .. stText(s) end,
}

-- =====================================================================
-- 31 \229\144\184\229\143\150 / 32 \230\148\182\229\137\178\239\188\136\232\153\149\230\177\186\239\188\137/ 33 \230\148\190\233\128\144 / 34 \229\175\169\229\136\164
-- =====================================================================
K.drain = {
    cast = function(c)
        local s, sty = c.s, c.S
        castPose(c, true)
        local r = s.r * c.rg
        FX.circle(c.x, c.y, c.z, r, 1.2, sty, { follow = c.p, spin = -2 }); FX.sound("drain")
        local n = 0
        for i, o in ipairs(Z.near(c.x, c.y, c.z, r, s.n or 30)) do n = n + 1; ES.after(i * 0.02, function()
            FX.drain(o.x, o.y, c.z, c.p, sty, i <= 14 and 5 or 2); if i <= 10 then FX.arc({ x = o.x, y = o.y, z = c.z }, c.p, sty, 22, 0.35, 62, 70) end
            Z.hurt(o.z, s.dmg * c.w, { src = src(c), dot = true, st = s.st, sec = s.stSec, pow = c.w, c = sty.k })
        end) end
        if n > 0 then ES.after(0.5, function() ES.healPlayer(c.p, min(s.maxHeal or 60, n * (s.heal or 4)) * c.w) end) end
    end,
    txt = function(s, w) return _L("\230\138\189\232\181\176 ", 2955) .. N(s.r) .. _L(" \230\160\188\229\133\167\230\137\128\230\156\137\230\174\173\229\177\141\231\154\132\231\148\159\229\145\189\239\188\140\230\175\143\229\143\170\229\130\183\229\174\179 ", 2956) .. D(s, w) .. _L("\239\188\140\230\175\143\229\143\170\230\129\162\229\190\169\228\189\160 ", 2957) .. N((s.heal or 4) * w) .. _L(" \233\187\158\231\148\159\229\145\189", 2768) .. stText(s) end,
}
K.reap = {
    cast = function(c)
        local s, sty = c.s, c.S
        castPose(c, true)
        local x, y, r = c.tx, c.ty, s.r * c.rg
        if s.self then x, y = c.x, c.y end
        FX.circle(x, y, c.z, r, 1.3, sty, { spin = 2 }); FX.sound(sty.s[1], x, y, c.z); FX.flash(sty.black and { 0, 0, 0 } or sty.c, 0.15, 0.3)
        for i, o in ipairs(Z.near(x, y, c.z, r, s.n or 12)) do ES.after(0.25 + i * 0.05, function()
            if o.z:isDead() then return end
            local zx, zy, zz = o.z:getX(), o.z:getY(), o.z:getZ()
            local a = rnd(0, TAU)
            FX.add({ life = 0.34, w1 = function(q, k) local sx, sy = at(zx, zy, zz, 88); spr(T.arms, sx, sy, 90, 180, -1.7 + k * 3.2, 0.6 + sty.c[1] * 0.4, 0.6 + sty.c[2] * 0.4, 0.6 + sty.c[3] * 0.4, 1 - k * k, 4) end })
            FX.slash(zx, zy, zz, a, 250, sty, { life = 0.3 }); FX.drain(zx, zy, zz, c.p, S.soul, 4)
            if i % 2 == 1 then FX.sound("slash", zx, zy, zz) end
            if o.z:getHealth() <= (s.exec or 1) * c.w then FX.text(zx, zy, zz, _L("\230\148\182\229\137\178", 2958), { 1, 0.3, 0.3 }, true); Z.hurt(o.z, 999, { raw = true, quiet = true, src = { x = x, y = y } })
            else Z.hurt(o.z, s.dmg * c.w, { src = { x = x, y = y }, st = s.st, sec = s.stSec, pow = c.w, c = sty.k }) end
        end) end
    end,
    txt = function(s, w) return _L("\230\173\187\233\144\174\230\142\160\233\129\142 ", 2959) .. N(s.r) .. _L(" \230\160\188\229\133\167\230\156\128\229\164\154 ", 2960) .. (s.n or 12) .. _L(" \233\154\187\230\174\173\229\177\141\239\188\140\232\161\128\233\135\143\228\189\142\230\150\188 ", 2961) .. floor((s.exec or 1) * w * 100 + 0.5) .. _L(" \231\154\132\231\155\180\230\142\165\232\153\149\230\177\186\239\188\140\229\133\182\233\164\152\229\130\183\229\174\179 ", 2962) .. D(s, w) .. stText(s) end,
}
K.banish = {
    cast = function(c)
        local s, sty = c.s, c.S
        castPose(c, true)
        local x, y, r = c.tx, c.ty, s.r * c.rg
        FX.circle(x, y, c.z, r, 1.4, sty, { spin = 3 }); FX.sound("portal", x, y, c.z)
        for i, o in ipairs(Z.near(x, y, c.z, r, s.n or 15)) do ES.after(0.2 + i * 0.05, function()
            if o.z:isDead() then return end
            local z = o.z
            Z.hold(z, 1, 0)
            local zx, zy, lv = z:getX(), z:getY(), floor(z:getZ())
            FX.portal(zx, zy, lv, 130, 0.7, sty, 60)
            ES.during(0.4, function(dt, t, k) if not z:isDead() then z:setZ(lv + 0.35 * k); z:setDirectionAngle((k * 1000) % 360); z:setAlphaAndTarget(0, 1 - k) end end, function()
                if z:isDead() then return end
                z:setZ(lv); Z.free(z); z:removeFromWorld(); z:removeFromSquare()
                c.p:setZombieKills(c.p:getZombieKills() + 1)
                if ES.onKill then ES.onKill(z, { banish = true }) end
                FX.burst(zx, zy, lv, 70, 150, sty.k, 0.25); FX.bits(zx, zy, lv, sty, { n = 6, sp = 2.5, up = 70, size = 17 })
            end)
        end) end
    end,
    txt = function(s) return _L("\230\138\138\233\188\160\230\168\153\232\153\149 ", 5886) .. N(s.r) .. _L(" \230\160\188\229\133\167\230\156\128\229\164\154 ", 2960) .. (s.n or 15) .. _L(" \233\154\187\230\174\173\229\177\141\228\184\159\233\128\178", 2963) .. (s.lookName or _L("\231\149\176\230\172\161\229\133\131", 2964)) .. _L("\239\188\140\231\155\180\230\142\165\230\182\136\229\164\177\239\188\140\228\184\141\231\174\161\229\164\154\229\176\145\232\161\128\239\188\136\228\184\141\231\149\153\229\177\141\233\171\148\239\188\137", 2965) end,
}
K.judge = {
    cast = function(c)
        local s, sty = c.s, c.S
        castPose(c, true)
        local x, y, r = c.x, c.y, s.r * c.rg
        FX.circle(x, y, c.z, min(r, 8), 2, sty, { follow = c.p }); FX.sound("bell"); FX.flash(sty.c, 0.2, 0.5)
        for i, o in ipairs(Z.near(x, y, c.z, r, s.n or 20)) do ES.after(0.35 + i * 0.045, function()
            if o.z:isDead() then return end
            local zx, zy, zz = o.z:getX(), o.z:getY(), o.z:getZ()
            if sty.elec then FX.strike(zx, zy, zz, sty, 0.8, i % 4 ~= 1) else FX.pillar(zx, zy, zz, 74, 900, 0.5, sty); FX.ring(zx, zy, zz, 0.1, 1.5, 0.4, sty.c, 2, 0.9); FX.bits(zx, zy, zz, sty, { n = 4, sp = 2, vz = 190, size = 17 }); if i % 4 == 1 then FX.sound(sty.s[2], zx, zy, zz) end end
            FX.shake(2.5, 0.15)
            Z.hurt(o.z, s.dmg * c.w, { src = { x = zx + rnd(-1, 1), y = zy + rnd(-1, 1) }, down = true, push = 1.6, up = true, st = s.st, sec = s.stSec, pow = c.w, c = sty.k })
            if i <= 12 then dent(c, zx, zy, 1.3, 0.7) end
        end) end
    end,
    txt = function(s, w) return _L("\229\145\168\229\156\141 ", 2966) .. N(s.r) .. _L(" \230\160\188\229\133\167\230\156\128\229\164\154 ", 2960) .. (s.n or 20) .. _L(" \233\154\187\230\174\173\229\177\141\239\188\140\230\175\143\229\143\170\233\160\173\228\184\138\232\144\189\228\184\139\228\184\128\233\129\147", 2967) .. (S[s.sty].elec and _L("\231\165\158\233\155\183", 2968) or _L("\229\175\169\229\136\164\228\185\139\229\133\137", 2969)) .. _L("\239\188\140\229\130\183\229\174\179 ", 2861) .. D(s, w) .. stText(s) end,
}

-- =====================================================================
-- 35 \233\135\141\229\138\155\231\162\190\229\163\147 / 36 \232\166\143\229\137\135 / 37 \229\137\181\233\128\160 / 38 \229\145\189\233\129\139 / 39 \228\186\161\233\157\136\229\190\169\231\148\159 / 40 \229\133\168\232\186\171\231\136\134\231\153\188\239\188\136\229\164\167\230\139\155\239\188\137
-- =====================================================================
K.press = {
    cast = function(c)
        local s, sty = c.s, c.S
        castPose(c, true)
        local x, y, r, sec = c.tx, c.ty, s.r * c.rg, s.sec * c.tm
        FX.circle(x, y, c.z, r, sec, sty, { spin = -1 }); FX.sound("hole", x, y, c.z); FX.decal("crack", x, y, c.z, r, sec + 3, sty.c, rint(4) - 1, true)
        local nd, nv = 0, 0
        ES.during(sec, function(dt, t)
            while nv <= t do
                nv = nv + 0.05
                local a, d = rnd(0, TAU), sqrt(ZombRandFloat(0, 1)) * r
                local px, py = x + cos(a) * d, y + sin(a) * d
                FX.p(col({ tex = T.bits, f = 57, x = px, y = py, z = c.z, up = 260, vz = -620, life = 0.42, s0 = 20, s1 = 14, w = 0.5, h = 3.2, a = 0.9 }, sty.c))
            end
            while nd <= t do
                nd = nd + 0.4
                FX.ring(x, y, c.z, r, r * 0.3, 0.4, sty.c, 0, 0.7); FX.shake(4, 0.25)
                dent(c, x, y, r * 0.9, 0.5); if ES.phys then ES.phys.slam(x, y, c.z, r, 0.42, 5) end
                for _, o in ipairs(Z.near(x, y, c.z, r)) do Z.hurt(o.z, s.dps * 0.4 * c.w, { dot = true, c = sty.k }); if not o.z:isDead() then if not o.z:isOnFloor() and not o.z:isKnockedDown() then o.z:knockDown(false) elseif o.z:isOnFloor() then Z.hold(o.z, 0.7, 0) end end end
            end
        end)
    end,
    txt = function(s, w) return _L("\233\188\160\230\168\153\232\153\149 ", 2910) .. N(s.r) .. _L(" \230\160\188\229\133\167\233\135\141\229\138\155\230\154\180\229\162\158 ", 2970) .. N(s.sec) .. _L(" \231\167\146\239\188\140\230\174\173\229\177\141\229\133\168\232\162\171\229\163\147\232\182\180\229\156\168\229\156\176\228\184\138\229\139\149\228\184\141\228\186\134\239\188\140\230\175\143\231\167\146\229\130\183\229\174\179 ", 2971) .. D(s, w, "dps") end,
}
local RULE = {
    nomove = _L("\231\166\129\230\173\162\231\167\187\229\139\149", 2972), noattack = _L("\231\166\129\230\173\162\229\130\183\228\186\186", 2973), die = _L("\230\173\187\228\186\161", 1338), weak = _L("\232\132\134\229\188\177", 2974), heal = _L("\231\151\138\231\153\146", 2975), silence = _L("\229\175\130\233\157\156", 2976),
}
ES.RuleName = RULE
K.rule = {
    cast = function(c)
        local s, sty = c.s, c.S
        local x, y, r, sec = c.x, c.y, s.r * c.rg, s.sec * c.tm
        FX.sound("rule"); FX.circle(x, y, c.z, r, sec, sty, { spin = 0.15 }); FX.flash(sty.k, 0.25, 0.4); FX.shake(6, 0.5)
        for i = 0, 2 do ES.after(i * 0.12, function() FX.ring(x, y, c.z, 0.2, r * 1.05, 0.8, sty.k, 0, 0.9) end) end
        FX.add({ life = sec, w1 = function(o, k, t)       -- \233\130\138\231\149\140\228\184\138\231\183\169\231\183\169\228\184\138\229\141\135\231\154\132\231\172\166\230\150\135
            local v = fade(o, 0.5, 0.5)
            for i = 0, 17 do local a = i * TAU / 18 + t * 0.12; local sx, sy = at(x + cos(a) * r, y + sin(a) * r, c.z, 30 + ((t * 22 + i * 17) % 90)); spr(T.bits, sx, sy, 34, 34, 0, sty.c[1], sty.c[2], sty.c[3], v * (1 - ((t * 22 + i * 17) % 90) / 90), 16 + i) end
        end })
        FX.text(x, y, c.z, _L("\232\166\143\229\137\135\239\188\154", 2977) .. s.word, { sty.c[1], sty.c[2], sty.c[3] }, true)
        local has = {}
        for _, k in ipairs(s.rules) do has[k] = true end
        local nd = 0
        ES.during(sec, function(dt, t)
            local dx, dy = c.p:getX() - x, c.p:getY() - y
            local inside = dx * dx + dy * dy <= r * r
            if inside and (has.noattack or has.nomove) then ES.safeFor(0.35) end
            if t < nd then return end
            nd = t + 0.5
            if inside and has.heal then ES.healPlayer(c.p, 6 * c.w, true) end
            local l = Z.near(x, y, c.z, r)
            for i, o in ipairs(l) do
                if has.nomove then Z.hold(o.z, 0.8, 0) end
                if has.weak then Z.give(o.z, "mark", 0.9, 1) end
                if has.silence then o.z:setTarget(nil) end
            end
            if has.die then
                for i = 1, min(#l, s.kill or 3) do local o = l[rint(#l)]; if o and not o.z:isDead() then FX.pillar(o.x, o.y, c.z, 60, 420, 0.45, sty); FX.bits(o.x, o.y, c.z, sty, { n = 6, sp = 1.5, vz = 160, up = 40, size = 20 }); FX.text(o.x, o.y, c.z, _L("\230\173\187", 2978), { 1, 0.95, 0.8 }, true); Z.hurt(o.z, 999, { raw = true, quiet = true }) end end
                FX.sound("impact", x, y, c.z)
            end
        end)
    end,
    txt = function(s, w)
        local t = {}
        for _, k in ipairs(s.rules) do
            t[#t + 1] = ({ nomove = _L("\230\174\173\229\177\141\228\184\141\230\186\150\229\139\149", 2979), noattack = _L("\228\189\160\228\184\141\230\156\131\229\143\151\229\130\183", 2980), die = _L("\230\175\143\229\141\138\231\167\146\230\156\137 ", 2981) .. (s.kill or 3) .. _L(" \233\154\187\230\174\173\229\177\141\229\191\133\233\160\136\230\173\187", 2982), weak = _L("\230\174\173\229\177\141\229\143\151\229\136\176\231\154\132\229\130\183\229\174\179\229\138\160\228\186\148\230\136\144", 2983), heal = _L("\228\189\160\230\175\143\231\167\146\230\129\162\229\190\169 ", 2984) .. N(12 * w) .. _L(" \231\148\159\229\145\189", 2849), silence = _L("\230\174\173\229\177\141\231\156\139\228\184\141\232\166\139\228\189\160", 2744) })[k]
        end
        return _L("\228\187\165\232\135\170\229\183\177\231\130\186\228\184\173\229\191\131\229\175\171\228\184\139 ", 2985) .. N(s.r) .. _L(" \230\160\188\231\154\132\232\166\143\229\137\135\233\160\152\229\159\159\227\128\140", 2986) .. s.word .. _L("\227\128\141\239\188\140\230\140\129\231\186\140 ", 2987) .. N(s.sec) .. _L(" \231\167\146\239\188\154", 2988) .. table.concat(t, _L("\239\188\155", 634))
    end,
}
K.create = {
    cast = function(c)
        local s, sty = c.s, c.S
        FX.sound("system"); FX.sound("sparkle"); FX.pillar(c.x, c.y, c.z, 80, 300, 0.8, sty); FX.bits(c.x, c.y, c.z, sty, { n = 14, sp = 1.5, vz = 200, up = 20, size = 20 })
        return ES.createThings(c.p, s.make, c.w)
    end,
    txt = function(s)
        local m = { ammo = _L("\230\134\145\231\169\186\233\128\160\229\135\186\230\137\139\228\184\138\233\128\153\230\138\138\230\167\141\231\154\132\229\189\136\232\151\165\228\184\166\232\163\157\230\187\191\229\189\136\229\140\163", 2989), repair = _L("\230\138\138\230\137\139\228\184\138\231\154\132\230\173\166\229\153\168\229\146\140\232\186\171\228\184\138\231\154\132\232\161\163\230\156\141\230\129\162\229\190\169\230\136\144\229\133\168\230\150\176", 2990), food = _L("\232\174\138\229\135\186\230\150\176\233\174\174\231\154\132\233\163\159\231\137\169\229\146\140\228\185\190\230\183\168\231\154\132\230\176\180", 2991), medical = _L("\232\174\138\229\135\186\228\184\128\229\165\151\233\134\171\231\153\130\231\148\168\229\147\129", 2992), all = _L("\228\191\174\229\165\189\229\133\168\233\131\168\232\163\157\229\130\153\239\188\140\232\163\156\230\187\191\229\189\136\232\151\165\239\188\140\232\174\138\229\135\186\233\163\159\231\137\169\227\128\129\230\176\180\229\146\140\233\134\171\231\153\130\229\147\129", 2993), weapon = _L("\233\128\160\229\135\186\228\184\128\230\138\138\233\171\152\229\147\129\232\179\170\231\154\132\230\173\166\229\153\168", 2994) }
        return m[s.make] or ""
    end,
}
K.dice = {
    cast = function(c)
        local s = c.s
        local pool = s.pool
        local k = rint(6)
        local id = pool[min(#pool, k)]
        FX.add({ life = 1.1, w1 = function(o, q, t) local sx, sy = at(c.p:getX(), c.p:getY(), c.z, 170 + sin(min(1, t / 0.5) * pi) * 60); spr(T.glyph, sx, sy, 74, 74, t < 0.6 and t * 20 or 0, c.S.c[1], c.S.c[2], c.S.c[3], fade(o, 0.1, 0.3), FX.Glyph.dice) end })
        FX.sound("dice")
        ES.after(0.65, function() FX.text(c.p:getX(), c.p:getY(), c.z, _L("\229\145\189\233\129\139\233\170\176\239\188\154", 2995) .. k, { 1, 0.85, 0.3 }, true); ES.castById(id, c.p, c.w * (0.8 + k * 0.12)) end)
    end,
    txt = function(s) return _L("\230\147\178\229\135\186\229\145\189\233\129\139\228\185\139\233\170\176\239\188\140\233\187\158\230\149\184\230\177\186\229\174\154\229\190\158\229\133\173\231\168\174\230\175\128\230\187\133\230\128\167\229\138\155\233\135\143\232\163\161\232\167\184\231\153\188\229\147\170\228\184\128\231\168\174\239\188\140\233\187\158\230\149\184\232\182\138\229\164\167\229\168\129\229\138\155\232\182\138\229\188\183", 2996) end,
}
K.raise = {
    cast = function(c)
        local s, sty = c.s, c.S
        local x, y, r = c.x, c.y, s.r * c.rg
        FX.circle(x, y, c.z, r, 2, sty, { spin = -1.5 }); FX.sound("dark")
        local n = ES.raiseDead(c, x, y, r, s.n, s.sec * c.tm)
        if n == 0 then ES.say(c.p, _L("\233\153\132\232\191\145\230\178\146\230\156\137\229\177\141\233\171\148\229\143\175\228\187\165\229\150\154\233\134\146", 2997), false); return false end
        ES.say(c.p, _L("\229\150\154\233\134\146\228\186\134 ", 2998) .. n .. _L(" \229\133\183\229\177\141\233\171\148\231\130\186\228\189\160\228\189\156\230\136\176", 2999))
    end,
    txt = function(s) return _L("\229\150\154\233\134\146 ", 3000) .. N(s.r) .. _L(" \230\160\188\229\133\167\230\156\128\229\164\154 ", 2960) .. s.n .. _L(" \229\133\183\229\177\141\233\171\148\239\188\140", 3001) .. N(s.sec) .. _L(" \231\167\146\229\133\167\230\155\191\228\189\160\229\146\172\229\136\165\231\154\132\230\174\173\229\177\141", 3002) end,
}
-- \229\164\167\230\139\155\239\188\154\232\147\132\229\138\155\229\190\140\233\128\163\231\146\176\231\136\134\231\153\188\239\188\140\229\185\190\231\168\174\230\149\136\230\158\156\231\150\138\229\156\168\228\184\128\232\181\183
K.ultimate = {
    cast = function(c)
        local s, sty = c.s, c.S
        local x, y, r = c.tx, c.ty, s.r * c.rg
        if s.self then x, y = c.x, c.y end
        FX.circle(x, y, c.z, r, 2.6, sty, { spin = 0.6 }); FX.circle(x, y, c.z, r * 0.6, 2.6, sty, { spin = -1.2, f = 15 }); FX.sound("charge", x, y, c.z)
        gray(0.55, 0.22)
        ES.during(1.05, function(dt, t)
            for _ = 1, 2 do local a, d = rnd(0, TAU), r * rnd(0.8, 1.2); FX.p(col({ tex = T.bits, f = 56, x = x, y = y, z = c.z, x0 = x + cos(a) * d, y0 = y + sin(a) * d, home = { getX = function() return x end, getY = function() return y end }, up = rnd(0, 40), vz = 150, life = 0.6, s0 = 26, s1 = 8, fin = 0.3 }, sty.c)) end
            FX.shake(2 + t * 5, 0.2)
        end, function()
            gray(false)
            FX.flash(sty.k, 0.75, 0.55); FX.shake(22, 0.9); FX.sound("bigboom", x, y, c.z); FX.sound("deep", x, y, c.z)
            crash(c, x, y, r, 7); ES.after(0.25, function() crash(c, x, y, r, 5) end)
            FX.pillar(x, y, c.z, r * 90, 1500, 1.2, sty); FX.boom(x, y, c.z, r * 0.8, sty, { sound = false }); FX.light(x, y, c.z, sty.c, 16, 0.8); FX.decal("crack", x, y, c.z, r * 1.1, 14, sty.c, rint(4) - 1, true); FX.decal("scorch", x, y, c.z, r, 20, { 1, 1, 1, 0.9 }, 0)
            for i = 1, 4 do ES.after(i * 0.13, function()
                FX.ring(x, y, c.z, 0.2, r * (0.8 + i * 0.25), 0.7, i % 2 == 0 and sty.k or sty.c, i % 3, 1)
                local a = rnd(0, TAU); local px, py = x + cos(a) * r * 0.55, y + sin(a) * r * 0.55; FX.boom(px, py, c.z, r * 0.36, sty, { sound = i % 2 == 0, decal = false }); flourish(x, y, c.z, r * i / 4, sty, 6 + i * 2)
            end) end
            for _, t in ipairs(Z.near(x, y, c.z, r)) do ES.after(sqrt(t.d) / r * 0.3, function() Z.hurt(t.z, s.dmg * c.w, { src = { x = x, y = y }, push = 5, down = true, st = s.st, sec = s.stSec, pow = c.w, c = sty.k }) end) end
        end)
    end,
    txt = function(s, w) return _L("\232\147\132\229\138\155 1 \231\167\146\229\190\140\229\188\149\231\136\134\230\175\128\230\187\133\232\161\157\230\147\138\239\188\140", 3003) .. (s.self and _L("\232\135\170\229\183\177\229\145\168\229\156\141 ", 3004) or _L("\233\188\160\230\168\153\232\153\149 ", 5887)) .. N(s.r) .. _L(" \230\160\188\229\133\167\229\130\183\229\174\179 ", 2818) .. D(s, w) .. _L("\239\188\140\231\149\171\233\157\162\233\131\189\230\156\131\232\174\138\232\137\178", 3005) .. stText(s) end,
}
-- \228\184\128\230\172\161\230\148\190\229\165\189\229\185\190\229\128\139\230\138\128\232\131\189
K.combo = {
    cast = function(c) for i, q in ipairs(c.s.list) do ES.after((i - 1) * (c.s.gap or 0.35), function() ES.castDef(q, c.p, c.w, { plain = true }) end) end end,
    txt = function(s, w) local t = {}; for i, q in ipairs(s.list) do t[i] = i .. _L("\227\128\129", 5888) .. K[q.kind].txt(q, w) end; return (s.lead or _L("\233\128\163\231\186\140\230\148\190\229\135\186\239\188\154", 3006)) .. table.concat(t, _L("\239\188\155", 634)) end,
}

-- =====================================================================
-- \231\153\188\229\139\149
-- =====================================================================
-- \233\188\160\230\168\153\230\140\135\232\145\151\231\154\132\229\156\176\230\150\185\239\188\155range \230\156\128\233\129\160\229\185\190\230\160\188
function ES.aimAt(p, range)
    local z = p:getZ()
    local mx, my = getMouseX(), getMouseY()
    local tx, ty = screenToIsoX(0, mx, my, z), screenToIsoY(0, mx, my, z)
    if ES.aimOverride then tx, ty = ES.aimOverride(p) end
    local x, y = p:getX(), p:getY()
    local dx, dy = tx - x, ty - y
    local d = sqrt(dx * dx + dy * dy)
    if d < 0.05 then local a = p:getDirectionAngle() / 57.29578; dx, dy, d = cos(a), sin(a), 1 end
    local dir = atan2(dy, dx)
    if range and d > range then d = range; tx, ty = x + cos(dir) * d, y + sin(dir) * d end
    return tx, ty, dir, d
end
function ES.aimNow(c)
    if not c.auto then return ES.aimAt(c.p, c.reach) end
    local x, y = c.p:getX(), c.p:getY()
    local o = Z.near(c.tx, c.ty, c.z, 9, 1, true)[1]
    if o then c.tx, c.ty = o.x, o.y end
    return c.tx, c.ty, atan2(c.ty - y, c.tx - x), sqrt((c.tx - x) ^ 2 + (c.ty - y) ^ 2)
end
-- \230\148\190\228\184\128\229\128\139\230\138\128\232\131\189\239\188\140w = \229\168\129\229\138\155\229\128\141\231\142\135\227\128\130\232\191\148\229\155\158 false \232\161\168\231\164\186\230\178\146\230\148\190\230\136\144\239\188\136\228\184\141\233\128\178\229\134\183\229\141\187\239\188\137
-- o.held\239\188\154\230\173\163\231\185\131\232\145\151\232\147\132\229\138\155\231\154\132\229\167\191\229\139\162\239\188\140\231\155\180\230\142\165\229\190\158\233\130\163\232\163\161\230\137\147\229\135\186\229\142\187\239\188\155o.charge\239\188\154\232\147\132\228\186\134\229\164\154\229\176\145\239\188\1360\239\189\1581\239\188\137\239\188\140\232\147\132\230\187\191\229\168\129\229\138\155 \195\1511.5\227\128\129\231\175\132\229\156\141 \195\1511.15\227\128\129\230\140\129\231\186\140 \195\1511.25
-- o\239\188\154{ x, y, auto } \231\155\180\230\142\165\230\140\135\229\174\154\228\189\141\231\189\174\239\188\136\232\167\184\231\153\188\230\138\128\231\148\168\239\188\137\239\188\155\228\184\141\231\181\166\229\176\177\230\152\175\233\188\160\230\168\153\230\140\135\231\154\132\229\156\176\230\150\185
local function fire(k, c)
    local g0 = FX.G
    FX.G = c.lv
    if ES.mp and not c.auto and ES.tellCast then ES.tellCast(c.s, c) end
    local ok, r = pcall(k.cast, c)
    FX.G = g0
    if not ok then print(_L("[\232\182\133\232\131\189\229\138\155] ", 2645) .. tostring(c.s.name) .. _L(" \229\135\186\233\140\175: ", 12) .. tostring(r)); return false end
    return r ~= false
end
function ES.castDef(s, p, w, o)
    local k = K[s.kind]
    if not k then print(_L("[\232\182\133\232\131\189\229\138\155] \230\178\146\230\156\137\233\128\153\231\168\174\229\139\149\228\189\156 ", 3007) .. tostring(s.kind)); return false end
    if ES.stuck and ES.stuck() then return false end               -- \232\162\171\229\136\165\228\186\186\229\174\154\228\189\143\227\128\129\230\153\130\233\150\147\232\162\171\229\136\165\228\186\186\229\129\156\228\189\143\239\188\154\228\187\128\233\186\188\233\131\189\230\148\190\228\184\141\228\186\134
    if ES.mp and ES.soloOnly[s.kind] then ES.say(p, _L("\227\128\140", 53) .. s.name .. _L("\227\128\141\229\143\170\232\131\189\229\156\168\229\150\174\230\169\159\231\148\168", 3008), false); return false end
    local g = ES.conf()
    local ch = o and o.charge or 0
    local held = o and o.held and cast ~= nil and cast.ph == 0
    local c = { s = s, p = p, S = S[s.sty] or S.force, w = (w or 1) * (1 + 0.5 * ch), rg = g.range * (1 + 0.15 * ch), tm = g.time * (1 + 0.25 * ch), charge = ch, x = p:getX(), y = p:getY(), z = p:getZ() }
    c.reach = (s.aim or max(s.range or 0, 14)) * c.rg
    if o and o.x then
        c.auto, c.tx, c.ty = o.auto, o.x, o.y
        c.dir, c.dist = atan2(o.y - c.y, o.x - c.x), sqrt((o.x - c.x) ^ 2 + (o.y - c.y) ^ 2)
    else c.tx, c.ty, c.dir, c.dist = ES.aimAt(p, c.reach) end
    c.lv = s.t or o and o.lv or 4
    if c.auto or o and o.plain then return fire(k, c) end
    if k.can and k.can(c) == false then return false end            -- \230\148\190\228\184\141\228\186\134\231\154\132\239\188\136\230\178\146\230\156\137\229\177\141\233\171\148\227\128\129\230\178\146\230\156\137\229\143\175\228\187\165\229\155\158\229\142\187\231\154\132\230\153\130\233\150\147\239\188\137\233\166\172\228\184\138\232\170\170\239\188\140\228\184\141\229\129\154\229\139\149\228\189\156
    local mv = moveOf(s)
    c.keep = (KEEP[s.kind] or s.keep) and (type(KEEP[s.kind]) == "function" and KEEP[s.kind](s) or (s.sec or 0)) * c.tm or nil          -- \230\140\129\231\186\140\230\138\128\232\131\189\239\188\154\229\167\191\229\139\162\228\184\128\231\155\180\228\191\157\230\140\129\229\136\176\230\148\190\229\174\140
    if NOW[s.kind] then                                              -- \231\170\129\233\128\178\227\128\129\233\150\131\231\143\190\227\128\129\232\173\183\231\155\190\239\188\154\233\166\172\228\184\138\231\148\159\230\149\136\239\188\140\229\139\149\228\189\156\229\144\140\230\153\130\229\129\154
        if not fire(k, c) then return false end
        if held then ES.unleash(s.self and p:getDirectionAngle() / 57.29578 or c.dir) elseif mv then playMove(p, mv, c.dir, c.S, c.lv) end
        if cast and not cast.glow then handGlow(cast) end
        castCircle(c)
        if FX.sceneRelease and c.lv > 4 then local hx, hy, hu = ES.palm(p, c.dir); FX.sceneRelease(p, hx, hy, c.z, hu, c.S, min(c.lv, 7), c.dir, false) end
        return true
    end
    -- \232\181\183\230\137\139
    local face = c.dist > 0.4 and not s.self and c.dir or p:getDirectionAngle() / 57.29578
    local rel = held and ES.unleash(face, c.keep) or not held and mv and playMove(p, mv, face, c.S, c.lv, c.keep) or 0
    if cast and cast.name and not cast.glow then handGlow(cast) end
    castCircle(c)
    local me = cast
    if rel < 0.05 and not held then return fire(k, c) end
    local big
    if c.lv <= 4 then big = nil elseif held then big = FX.sceneHeld and FX.sceneHeld(p, c.S, c.lv, ch) else big = FX.sceneCast and FX.sceneCast(p, c.S, c.lv, rel, c.dir) end
    ES.after(rel, function()
        if p:isDead() then return end
        c.x, c.y, c.z = p:getX(), p:getY(), p:getZ()
        c.tx, c.ty, c.dir, c.dist = ES.aimAt(p, c.reach)
        c.posed = true
        if me and me == cast then
            me.dir = c.dist > 0.4 and not s.self and c.dir or me.dir
            if not me.act and c.dist > 0.4 and not s.self then p:setTargetAndCurrentDirection(cos(c.dir), sin(c.dir)) end
            local hx, hy, up = ES.palm(p, c.dir)
            c.hx, c.hy, c.hup = hx, hy, up
            local lv, sty = c.lv, c.S
            FX.G = lv
            if lv > 4 or sty.flame or sty.elec or sty.spike or sty.water then
            FX.burst(hx, hy, c.z, up, 46 + lv * 5, sty.k, 0.12); FX.burst(hx, hy, c.z, up, 70 + lv * 7, sty.c, 0.18)
            FX.bits(hx, hy, c.z, sty, { n = 5 + lv, sp = 2.6, vz = 70, g = 160, up = up, size = 15, life = 0.4 })
            FX.wave(hx, hy, c.z, 0.7 + lv * 0.13, 0.3, 0.35 + lv * 0.05, false, up)
            if FX.sceneRelease and lv > 4 then FX.sceneRelease(p, hx, hy, c.z, up, sty, lv, c.dir, big) end
            end
        end
        FX.sound(c.S.s[1])
        if not fire(k, c) and ES.refund then ES.refund(s.id); ES.release() end          -- \230\178\146\230\148\190\230\136\144\229\176\177\230\138\138\229\134\183\229\141\187\233\130\132\229\155\158\228\190\134
    end)
    return true
end
-- \229\147\170\228\186\155\229\139\149\228\189\156\230\156\131\231\160\180\229\163\158\230\157\177\232\165\191
local CR = { charm = true, shatter = true, train = true, palmfall = true, airstrike = true, nuke = true, domain = true, inkslash = true, inkdragon = true, chess = true, clock = true, skydragon = true, swordgate = true, bell = true, gravity0 = true, overflow = true, popup = true, missing = true, lob = true, nova = true, bolt = true, rain = true, beam = true, hole = true, tornado = true, wave = true, sat = true, quake = true, ultimate = true, trap = true, combo = true }
-- \232\135\170\229\183\177\231\154\132\232\170\170\230\152\142\232\163\161\229\183\178\231\182\147\229\175\171\228\186\134\230\156\131\230\137\147\229\163\158\228\187\128\233\186\188\227\128\129\230\136\150\232\128\133\230\156\172\228\190\134\229\176\177\228\184\141\231\162\176\230\157\177\232\165\191\231\154\132
local QUIET = { punch = true, charge = true, stomp = true, blow = true, hurl = true, shove = true, throw = true, leap = true, snipe = true, volley = true, magnet = true, riff = true, hammer = true, slice = true, drone = true, mind = true, clone = true, web = true, bubble = true, heal = true, buff = true, crows = true, turret = true, trap = true }
-- \232\139\177\230\150\135\232\163\161\229\143\170\230\156\137\228\184\128\229\128\139\231\154\132\230\153\130\229\128\153\228\184\141\231\148\168\229\190\169\230\149\184
local ONE = { { "clones", "clone" }, { "magic traps", "magic trap" }, { "lightning bolts", "lightning bolt" }, { "pillars of light", "pillar of light" }, { "zombies", "zombie" }, { "times", "time" }, { "tiles", "tile" }, { "corpses", "corpse" }, { "bombs", "bomb" }, { "crows", "crow" } }
local function singular(t)
    for _, q in ipairs(ONE) do t = t:gsub("([^%d%.])1 " .. q[1], "%11 " .. q[2]) end
    return t
end
function ES.skillText(s, w)
    local k = K[s.kind]
    if not k then return "" end
    local t = k.txt(s, w or 1)
    if EndLang.en then t = singular(t) end
    local lv = s.t or 0
    if lv >= 3 and (CR[s.kind] or ((s.dmg or 0) >= 0.6 or (s.dps or 0) >= 1) and not QUIET[s.kind]) then
        t = t .. (lv >= 9 and _L("\227\128\130\230\149\180\230\163\159\230\168\147\233\131\189\230\156\131\229\161\140\239\188\140\230\177\189\232\187\138\230\156\131\231\135\146\230\136\144\231\169\186\230\174\188", 3009) or lv >= 6 and _L("\227\128\130\232\131\189\230\137\147\229\161\140\231\137\134\229\146\140\229\177\139\233\160\130\239\188\140\231\130\184\230\175\128\230\177\189\232\187\138", 3010) or lv == 5 and _L("\227\128\130\232\131\189\230\137\147\231\162\142\231\137\134\227\128\129\229\174\182\229\133\183\229\146\140\230\168\185\239\188\140\230\137\147\229\163\158\230\177\189\232\187\138", 3011) or _L("\227\128\130\232\131\189\230\137\147\231\162\142\233\150\128\231\170\151\229\174\182\229\133\183\239\188\140\231\137\134\229\164\154\230\137\147\229\185\190\228\184\139\228\185\159\230\156\131\232\163\130\233\150\139", 3012))
    end
    return t
end
