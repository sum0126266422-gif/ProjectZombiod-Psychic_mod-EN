-- =====================================================================
--  \232\182\133\232\131\189\229\138\155 \194\183 \233\155\187\229\189\177\229\177\164\239\188\154\233\143\161\233\160\173\230\142\168\230\139\137\230\144\150\227\128\129\230\153\175\230\183\177\227\128\129\233\171\148\231\169\141\229\133\137\227\128\129\233\143\161\233\160\173\230\139\137\231\181\178\227\128\129\232\137\178\232\170\191\227\128\129\229\174\154\230\160\188\227\128\129\229\175\172\233\138\128\229\185\149\233\187\145\233\130\138\227\128\129\230\133\162\229\139\149\228\189\156\239\188\140
--  \233\130\132\230\156\137\232\178\188\232\145\151\232\186\171\233\171\148\232\188\170\229\187\147\231\135\131\231\135\146\231\154\132\229\133\137\230\149\136\239\188\136\232\145\151\232\137\178\229\153\168 media/shaders/aim_outline_*.frag\239\188\140\231\148\168\228\186\186\231\137\169\232\135\170\229\183\177\231\154\132\229\137\170\229\189\177\231\174\151\229\135\186\228\190\134\239\188\140\230\137\139\232\133\179\232\161\163\230\156\141\230\128\142\233\186\188\229\139\149\229\174\131\229\176\177\230\128\142\233\186\188\229\139\149\239\188\137
--  Project Zomboid B42 -- \229\150\174\230\169\159\227\128\129\232\129\175\230\169\159\233\131\189\232\131\189\231\148\168
-- =====================================================================
local ES = Esper
if not ES or not ES.fx then return end
local FX = ES.fx
local floor, sin, cos, sqrt, abs, max, min, exp, pi = math.floor, math.sin, math.cos, math.sqrt, math.abs, math.max, math.min, math.exp, math.pi
local TAU = pi * 2
local T, S = FX.T, FX.S
local spr, at, fade, rnd = FX.spr, FX.at, FX.fade, FX.rnd
local function sm(k) k = max(0, min(1, k)); return k * k * (3 - 2 * k) end
local function out3(k) k = 1 - max(0, min(1, k)); return 1 - k * k * k end
FX.sm = sm

-- =====================================================================
-- \232\178\188\232\186\171\229\133\137\230\149\136
-- =====================================================================
-- \233\160\134\229\186\143\229\146\140 S \232\161\168\232\163\161\229\133\131\231\180\160\231\154\132\229\133\136\229\190\140\228\184\128\232\135\180\239\188\140esper/shaders/gen.js \230\140\137\229\144\140\230\168\163\231\154\132\233\160\134\229\186\143\230\138\138\233\161\143\232\137\178\229\175\171\233\128\178\232\145\151\232\137\178\229\153\168
local ORDER = { "fire", "ice", "thunder", "wind", "earth", "water", "light", "dark", "wood", "metal", "poison", "blood", "time", "space", "rule", "soul", "chaos", "system", "mind", "sonic", "lava", "sand", "crystal",
    "gravity", "star", "bone", "acid", "plasma", "holyfire", "hellfire", "force", "magnet", "life", "ink", "sakura", "moon", "gold", "void" }
local ID = {}
for i, k in ipairs(ORDER) do ID[k] = i - 1; if S[k] then S[k].skin = i - 1 end end
FX.SkinId = ID
-- \230\175\143\229\128\139\231\173\137\231\180\154\231\154\132\233\161\143\232\137\178\230\156\128\230\142\165\232\191\145\229\147\170\231\168\174\229\133\131\231\180\160\231\154\132\232\178\188\232\186\171\229\133\137\239\188\136\232\151\165\229\138\145\227\128\129\229\141\183\232\187\184\227\128\129\229\141\135\231\180\154\231\148\168\239\188\137
local TSK = { "metal", "wind", "wood", "water", "space", "light", "blood", "sakura", "force", "gold", "system" }
function FX.tierSkin(t) return ID[TSK[t]] or 0 end
local skins = {}
-- \231\181\166 who \232\163\185\228\184\138\228\184\128\229\177\164 sty \229\133\131\231\180\160\231\154\132\229\133\137\239\188\140\230\140\129\231\186\140 life \231\167\146\239\188\140pw \229\188\183\229\186\166 0\239\189\1581\227\128\130o\239\188\154inn \230\183\161\229\133\165\231\167\146 out \230\183\161\229\135\186\231\167\146 solid \230\149\180\229\128\139\232\186\171\233\171\148\233\131\189\232\162\171\232\147\139\228\189\143\239\188\136\229\134\176\229\135\141\227\128\129\231\159\179\229\140\150\239\188\137
-- \229\144\140\228\184\128\229\128\139\228\186\186\229\143\170\231\149\153\230\156\128\229\188\183\231\154\132\228\184\128\229\177\164\239\188\155\232\191\148\229\155\158\231\154\132\230\157\177\232\165\191\229\143\175\228\187\165\228\186\164\231\181\166 FX.unskin \230\143\144\229\137\141\230\148\182\230\142\137
function FX.skin(who, sty, life, pw, o)
    if FX.low() then pw = (pw or 0.75) * 0.34 end
    if FX.noSkin or not who then return nil end
    if type(who) == "table" then who = who.n end          -- \230\149\181\229\176\141\231\154\132\228\186\186\229\164\150\233\157\162\229\165\151\232\145\151\228\184\128\229\177\164\230\174\188\239\188\140\231\149\171\229\156\168\228\187\150\230\156\172\228\186\186\232\186\171\228\184\138
    if not who then return nil end
    o = o or {}
    local id = type(sty) == "string" and ID[sty] or type(sty) == "table" and sty.skin or 0
    local q = { who = who, id = id, life = life or 1, pw = pw or 0.75, t = 0, inn = o.inn or 0.15, out = o.out or 0.4, solid = o.solid, wave = o.wave }
    skins[#skins + 1] = q
    if #skins > 40 then table.remove(skins, 1) end
    return q
end
function FX.unskin(q, sec) if q and q.life - q.t > (sec or 0.3) then q.life = q.t + (sec or 0.3); q.out = sec or 0.3 end end
function FX.skinCount() return #skins end
local clock = 0
local function skinTick(dt)
    clock = (clock + dt) % 8
    local n = #skins
    if n == 0 then return end
    local best = {}
    local j = 0
    for i = 1, n do
        local q = skins[i]
        q.t = q.t + dt
        local w = q.who
        local ok = q.t < q.life and w:getCurrentSquare() ~= nil
        if ok and q.t > 0.05 and instanceof(w, "IsoGameCharacter") and w:isDead() and not q.dead then ok = false end
        if ok then
            local a = q.pw * min(1, q.t / q.inn) * min(1, (q.life - q.t) / q.out)
            if q.wave then a = a * (0.8 + 0.2 * sin(q.t * q.wave)) end
            q.now = a
            local b = best[w]
            if not b or a > b.now then best[w] = q end
            j = j + 1
            if j ~= i then skins[j] = q end
        end
    end
    for i = j + 1, n do skins[i] = nil end
    local u = clock * 32
    local lo = floor(u)
    local fr = floor((u - lo) * 16)
    -- \230\175\143\229\164\154\228\184\128\231\168\174\233\161\143\232\137\178\233\161\175\229\141\161\229\176\177\232\166\129\229\164\154\231\149\171\228\184\137\233\129\141\229\133\168\229\177\143\239\188\140\230\137\128\228\187\165\239\188\154\228\189\160\232\135\170\229\183\177\228\184\128\231\168\174\239\188\140\230\174\173\229\177\141\229\146\140\229\136\165\228\186\186\229\143\170\231\149\171\228\186\186\230\149\184\230\156\128\229\164\154\231\154\132\233\130\163\228\184\128\231\168\174\239\188\136\229\188\183\229\186\166\231\181\177\228\184\128\239\188\140\232\131\189\228\184\128\230\172\161\231\149\171\229\174\140\239\188\137
    local me = getSpecificPlayer(0)
    local num, top, topN, power = {}, nil, 0, 0
    for w, q in pairs(best) do if w ~= me then local k = q.id * 2 + (q.solid and 1 or 0); num[k] = (num[k] or 0) + 1; if num[k] > topN then top, topN = k, num[k] end end end
    for w, q in pairs(best) do if w ~= me and q.id * 2 + (q.solid and 1 or 0) == top and q.now > power then power = q.now end end
    -- \228\189\160\232\135\170\229\183\177\229\146\140\228\187\150\229\128\145\230\152\175\229\144\140\228\184\128\231\168\174\229\133\137\239\188\154\231\148\168\229\144\140\228\184\128\229\128\139\229\188\183\229\186\166\239\188\140\233\161\175\229\141\161\228\184\128\233\129\141\229\176\177\231\149\171\229\174\140\239\188\140\228\184\141\231\148\168\229\136\134\230\136\144\229\165\189\229\185\190\233\129\141
    local mine = best[me]
    local same = mine ~= nil and mine.id * 2 + (mine.solid and 1 or 0) == top
    if same and mine.now > power then power = mine.now end
    -- \228\184\141\230\152\175\229\144\140\228\184\128\231\168\174\239\188\140\232\128\140\228\189\160\232\135\170\229\183\177\231\154\132\229\133\137\229\183\178\231\182\147\229\190\136\230\183\161\239\188\154\229\133\136\232\174\147\231\181\166\228\187\150\229\128\145
    if mine and top and not same and mine.now < 0.12 then best[me] = nil end
    for w, q in pairs(best) do
        local k = q.id * 2 + (q.solid and 1 or 0)
        if w == me or k == top or FX.skinAll then
            w:setOutlineHighlight(0, true)
            w:setOutlineHighlightCol(0, (q.id + 0.5) / 255, (floor(min(1, (w == me and not same or k ~= top) and q.now or power) * 255) + 0.5) / 255, (lo % 256 + 0.5) / 255, (8 + fr + (q.solid and 16 or 0) + 0.5) / 255)
        end
    end
end

-- =====================================================================
-- \230\133\162\229\139\149\228\189\156\239\188\154\230\149\180\229\128\139\228\184\150\231\149\140\229\146\140\231\137\185\230\149\136\228\184\128\232\181\183\230\133\162\228\184\139\228\190\134\239\188\140\229\134\141\230\133\162\230\133\162\229\138\160\229\155\158\229\142\187
-- =====================================================================
local slow = nil
FX.ts = 1
-- k \233\128\159\229\186\166\229\128\141\231\142\135\239\188\140hold \228\191\157\230\140\129\229\185\190\231\167\146\239\188\136\231\156\159\229\175\166\230\153\130\233\150\147\239\188\137\239\188\140back \229\185\190\231\167\146\230\129\162\229\190\169
function FX.slow(k, hold, back)
    if FX.noSlow or FX.low() or getGameSpeed() ~= 1 or isGamePaused() or isClient() then return end          -- \232\129\175\230\169\159\230\153\130\229\164\167\229\174\182\231\154\132\230\153\130\233\150\147\230\152\175\228\184\128\232\181\183\232\181\176\231\154\132\239\188\140\228\184\141\232\131\189\229\143\170\230\133\162\228\184\128\229\128\139\228\186\186
    if slow and slow.k < k and slow.t < slow.hold then return end
    slow = { k = k, hold = hold or 0.25, back = back or 0.35, t = 0, from = FX.ts }
end
local function endSlow(quiet) if slow or FX.ts ~= 1 then slow = nil; FX.ts = 1; if not quiet and getGameSpeed() == 1 then getGameTime():setMultiplier(1) end end end
FX.endSlow = endSlow
local function slowTick(dt)
    if not slow then return end
    if getGameSpeed() ~= 1 then endSlow(true); return end          -- \231\142\169\229\174\182\232\135\170\229\183\177\230\140\137\228\186\134\229\191\171\233\128\178\230\136\150\230\154\171\229\129\156\239\188\154\232\129\189\228\187\150\231\154\132
    slow.t = slow.t + dt
    local t, k = slow.t, nil
    if t < 0.06 then k = slow.from + (slow.k - slow.from) * (t / 0.06)
    elseif t < slow.hold then k = slow.k
    else k = slow.k + (1 - slow.k) * sm((t - slow.hold) / slow.back) end
    if t >= slow.hold + slow.back then endSlow(); return end
    FX.ts = k
    getGameTime():setMultiplier(k)
end

-- =====================================================================
-- \233\143\161\233\160\173
-- =====================================================================
local F = FX.F
local shots = {}
-- fn(F, k, t)\239\188\154\230\175\143\229\185\128\229\156\168 F \228\184\138\231\180\175\229\138\160\239\188\155k = 0 -> 1
function FX.shot(life, fn, name)
    if FX.noPost or FX.noFilm or FX.low() and name ~= "charge" then return end
    if name then for i = #shots, 1, -1 do if shots[i].name == name then table.remove(shots, i) end end end
    local o = { t = 0, life = life, fn = fn, name = name }
    shots[#shots + 1] = o
    return o
end
local function env(t, life, a, b) return sm(t / a) * sm((life - t) / b) end
-- \233\143\161\233\160\173\229\176\141\230\186\150\229\147\170\232\163\161\239\188\154\228\184\150\231\149\140\229\157\144\230\168\153\230\136\150\232\128\133\228\184\128\229\128\139\230\156\131\229\139\149\231\154\132\228\186\186
local function look(o, up)
    if o and o.getX then return FX.frac(o:getX(), o:getY(), o:getZ(), up or 70) end
    return FX.frac(o.x, o.y, o.z, o.up or up or 40)
end
local function focus(x, y, w) F.fw = F.fw + w; F.fxs = F.fxs + x * w; F.fys = F.fys + y * w end
-- \230\142\168\232\191\145\239\188\154who \230\152\175\228\186\186\230\136\150\232\128\133 { x, y, z }\239\188\140zoom \230\148\190\229\164\167\229\136\176\229\185\190\229\128\141\239\188\140in \229\185\190\231\167\146\230\142\168\229\136\176\228\189\141\239\188\140out \229\185\190\231\167\146\233\128\128\229\155\158
function FX.push(who, zoom, life, inn, out, tilt)
    return FX.shot(life, function(f, k, t)
        local e = env(t, life, inn or 0.25, out or 0.4)
        f.zoom = f.zoom + (zoom - 1) * e
        f.tilt = f.tilt + (tilt or 0) * e
        local x, y = look(who)
        focus(x, y, e + 0.001)
    end)
end
-- \232\162\171\232\161\157\230\147\138\230\179\162\229\190\128\228\184\128\229\128\139\230\150\185\229\144\145\230\146\158\228\184\128\228\184\139\239\188\140\229\189\136\231\176\167\228\184\128\230\168\163\230\153\131\229\155\158\228\190\134\227\128\130dx, dy \228\184\150\231\149\140\230\150\185\229\144\145
local kick = { x = 0, y = 0, vx = 0, vy = 0, r = 0, vr = 0 }
function FX.kick(dx, dy, power)
    if FX.noPost or FX.noFilm or FX.noShake then return end
    local sx, sy = (dx - dy) * 0.9, (dx + dy) * 0.45
    kick.vx, kick.vy, kick.vr = kick.vx - sx * power * 0.085, kick.vy - sy * power * 0.085, kick.vr + rnd(-1, 1) * power * 0.10
end
local function kickTick(dt)
    local n = max(1, floor(dt / 0.008))
    local h = dt / n
    for _ = 1, n do
        kick.vx = kick.vx + (-kick.x * 260 - kick.vx * 17) * h; kick.x = kick.x + kick.vx * h
        kick.vy = kick.vy + (-kick.y * 260 - kick.vy * 17) * h; kick.y = kick.y + kick.vy * h
        kick.vr = kick.vr + (-kick.r * 210 - kick.vr * 15) * h; kick.r = kick.r + kick.vr * h
    end
end
-- \229\175\172\233\138\128\229\185\149\233\187\145\233\130\138 / \230\153\175\230\183\177 / \233\171\148\231\169\141\229\133\137 / \230\139\137\231\181\178 / \229\174\154\230\160\188 / \230\155\157\229\133\137
function FX.bars(life, a, b) return FX.shot(life, function(f, k, t) f.bars = max(f.bars, env(t, life, a or 0.25, b or 0.35)) end, "bars") end
function FX.dof(who, life, power, r, a, b) return FX.shot(life, function(f, k, t) local e = env(t, life, a or 0.25, b or 0.4); f.dof = max(f.dof, power * e); f.dofr = r or 0.16; local x, y = look(who); focus(x, y, e * 0.5 + 0.001) end) end
function FX.rays(who, life, power, a, b, up) return FX.shot(life, function(f, k, t) local e = power * env(t, life, a or 0.08, b or 0.5); if e > f.rays then f.rays = e; f.rx, f.ry = look(who, up) end end) end
function FX.streak(life, power, a, b) return FX.shot(life, function(f, k, t) f.streak = max(f.streak, power * env(t, life, a or 0.05, b or 0.4)) end) end
function FX.expose(life, v) return FX.shot(life, function(f, k) f.exp = f.exp + v * (1 - k) * (1 - k) end) end          -- \230\173\163\230\149\184\232\174\138\228\186\174\239\188\140\232\178\160\230\149\184\232\174\138\230\154\151
function FX.dim(life, v, a, b) return FX.shot(life, function(f, k, t) f.exp = f.exp - v * env(t, life, a or 0.2, b or 0.35) end) end
function FX.impactFrame(life, c, lines)
    if FX.noFlash then return end
    return FX.shot(life or 0.09, function(f, k) f.imp = k < 0.75 and 1 or (1 - k) * 4; f.impT = k < 0.4 and 0.30 or 0.62; f.impL = lines or 1; f.gb = c or f.gb end)
end
function FX.smear(dx, dy, life, power) return FX.shot(life or 0.2, function(f, k) local sx, sy = (dx - dy), (dx + dy) * 0.5; local l = sqrt(sx * sx + sy * sy) + 0.001; f.mx, f.my = sx / l * 0.5, sy / l * 0.5; f.mb = max(f.mb, (power or 0.7) * (1 - k) * (1 - k)) end) end
-- \232\137\178\232\170\191\239\188\154\230\154\151\233\131\168\229\146\140\228\186\174\233\131\168\229\144\132\230\142\168\229\144\145\228\184\128\231\168\174\233\161\143\232\137\178\227\128\130\228\184\141\231\181\166\229\176\177\231\148\168\229\133\131\231\180\160\232\135\170\229\183\177\231\154\132\233\161\143\232\137\178
function FX.grade(sty, life, amount, a, b)
    local c = sty.c
    local m = max(c[1], c[2], c[3], 0.01)
    local lo = { 0.42 - 0.10 * c[1] / m, 0.42 - 0.10 * c[2] / m, 0.50 - 0.10 * c[3] / m }
    local hi = { 0.50 + 0.15 * c[1] / m, 0.50 + 0.12 * c[2] / m, 0.48 + 0.14 * c[3] / m }
    return FX.shot(life, function(f, k, t)
        local e = env(t, life, a or 0.2, b or 0.6) * (amount or 0.8)
        if e > f.gm then f.gm, f.ga, f.gb = e, lo, hi; f.gc, f.gs = 0.30, 0.56 end
        f.grain = max(f.grain, e * 0.40)
    end)
end

-- \230\156\128\228\186\174\231\154\132\229\156\176\230\150\185\230\159\147\228\184\138\229\133\131\231\180\160\231\154\132\233\161\143\232\137\178\239\188\154\231\136\134\231\130\184\228\184\173\229\191\131\230\152\175\233\135\145\230\169\153\227\128\129\229\134\176\232\151\141\227\128\129\231\180\171\231\153\189\239\188\140\228\184\141\230\152\175\230\173\187\231\153\189
function FX.tint(sty, life, amount)
    local c, k = sty.c, sty.k
    local r, g, b = c[1] * 0.55 + k[1] * 0.45, c[2] * 0.55 + k[2] * 0.45, c[3] * 0.55 + k[3] * 0.45
    local m = max(r, g, b, 0.01)
    local v = { 0.34 + 0.66 * r / m, 0.34 + 0.66 * g / m, 0.34 + 0.66 * b / m }
    return FX.shot(life, function(f, q, t) local e = (amount or 0.8) * 0.72 * min(1, t / 0.03) * (1 - q * q); if e > f.tw then f.tw, f.tc = e, v end end)
end

-- \233\143\161\233\160\173\229\133\137\230\154\136\239\188\154\228\184\128\229\128\139\228\186\174\233\187\158\239\188\140\228\184\128\230\162\157\230\169\171\232\178\171\231\149\171\233\157\162\231\154\132\232\151\141\231\183\154\239\188\140\229\185\190\229\128\139\233\160\134\232\145\151\227\128\140\228\186\174\233\187\158 -> \231\149\171\233\157\162\228\184\173\229\191\131\227\128\141\230\142\146\233\150\139\231\154\132\229\133\137\230\150\145
function FX.flare(x, y, z, up, size, sty, life, o)
    if FX.noFlash then return end
    o = o or {}
    return FX.add({ life = life or 0.5, w1 = function(q, k, t)
        local e = min(1, t / 0.05) * (1 - k) * (1 - k) * min(1, 1.45 / (sty.c[1] + sty.c[2] + sty.c[3]))          -- \230\183\186\232\137\178\231\154\132\229\133\137\230\154\136\230\148\182\228\184\128\233\187\158\239\188\140\228\184\141\231\132\182\228\184\128\231\137\135\231\153\189
        local px, py, pu = x, y, up
        if o.at then px, py, pu = o.at() end
        local sx, sy = at(px, py, z, pu)
        local W, H = FX.size()
        local c, h = sty.c, sty.k
        spr(T.glow, sx, sy, size * 3.4 * e, size * 3.4 * e, 0, c[1], c[2], c[3], 0.30 * e)
        spr(T.flare, sx, sy, size * 3.0, size * 3.0, 0.4 + k * 0.5, h[1], h[2], h[3], 0.60 * e)
        spr(T.bits, sx, sy, size * 0.62, size * 17 * (0.55 + 0.45 * e), pi / 2, 0.55 + c[1] * 0.3, 0.66 + c[2] * 0.25, 1, 0.75 * e, 57)
        spr(T.bits, sx, sy, size * 0.22, size * 24 * (0.5 + 0.5 * e), pi / 2, 1, 1, 1, 0.65 * e, 57)
        spr(T.bits, sx, sy, size * 0.40, size * 5.5, 0, h[1], h[2], h[3], 0.40 * e, 57)
        local dx, dy = W / 2 - sx, H / 2 - sy
        for i = 1, 5 do
            local m = ({ 0.45, 0.8, 1.35, 1.7, 2.1 })[i]
            local g = ({ 0.55, 0.30, 0.95, 0.42, 1.5 })[i] * size
            spr(T.rings, sx + dx * m, sy + dy * m, g, g, 0, c[1] * 0.6 + 0.25, c[2] * 0.6 + 0.25, c[3] * 0.6 + 0.35, 0.16 * e, 0)
            spr(T.glow, sx + dx * m, sy + dy * m, g * 0.9, g * 0.9, 0, h[1], h[2], h[3], 0.10 * e)
        end
    end })
end

-- =====================================================================
-- \230\175\143\229\185\128
-- =====================================================================
local W1, W2 = { 0.42, 0.44, 0.50 }, { 0.53, 0.51, 0.48 }
local ft = 0
function FX.filmTick(dt)
    ft = ft + dt
    F.zoom, F.tilt, F.fw, F.fxs, F.fys, F.ox, F.oy = 1, 0, 0, 0, 0, 0, 0
    F.rays, F.dof, F.dofr, F.grain, F.streak, F.gm, F.gc, F.gs, F.ga, F.gb = 0, 0, 0.2, 0, 0, 0, 0, 0.5, W1, W2
    F.mb, F.mx, F.my, F.imp, F.impT, F.impL, F.bars, F.exp, F.tw, F.tc = 0, 0, 0, 0, 0.45, 1, 0, 0.5, 0, nil
    local n, j = #shots, 0
    for i = 1, n do
        local o = shots[i]
        o.t = o.t + dt
        if o.t < o.life and not o.dead then o.fn(F, o.t / o.life, o.t, o); j = j + 1; if j ~= i then shots[j] = o end end
    end
    for i = j + 1, n do shots[i] = nil end
    if FX.noFilm then F.fl = 0 elseif F.fl > 0.002 and F.fc then local c = F.fc; F.tc = F.tc or { 0.5 + 0.5 * c[1], 0.5 + 0.5 * c[2], 0.5 + 0.5 * c[3] }; F.tw = max(F.tw, min(0.6, F.fl * 1.4)) end
    kickTick(dt)
    local q = FX.noFilm and 0 or FX.shakeNow and FX.shakeNow() or 0
    if q > 0.01 or abs(kick.x) + abs(kick.y) + abs(kick.r) > 0.0002 then
        -- \229\185\179\230\187\145\231\154\132\230\153\131\229\139\149\239\188\140\228\184\141\230\152\175\228\186\130\232\183\179\239\188\154\229\185\190\230\162\157\228\184\141\229\144\140\230\173\165\231\154\132\230\173\163\229\188\166\231\150\138\229\156\168\228\184\128\232\181\183
        local a = min(0.045, q * 0.0011)
        local nx = sin(ft * 41.3) + 0.6 * sin(ft * 67.1 + 1.3) + 0.4 * sin(ft * 97.7 + 4.1)
        local ny = sin(ft * 37.9 + 2.2) + 0.6 * sin(ft * 71.3 + 0.4) + 0.4 * sin(ft * 103.1 + 5.2)
        F.ox, F.oy = F.ox + nx * a * 0.55 + kick.x, F.oy + ny * a * 0.75 + kick.y
        F.tilt = F.tilt + sin(ft * 33.1 + 1.1) * a * 0.55 + kick.r * 0.35
    end
    F.ox, F.oy = max(-0.075, min(0.075, F.ox)), max(-0.075, min(0.075, F.oy))
    F.tilt = max(-0.30, min(0.30, F.tilt))
    if F.fw > 0 then F.fx, F.fy = F.fxs / F.fw, F.fys / F.fw else F.fx, F.fy = 0.5, 0.5 end
    F.fx, F.fy = max(0.12, min(0.88, F.fx)), max(0.12, min(0.88, F.fy))
    -- \230\153\131\229\139\149\229\146\140\229\130\190\230\150\156\230\153\130\230\138\138\231\149\171\233\157\162\230\148\190\229\164\167\228\184\128\233\187\158\233\187\158\239\188\140\233\130\138\231\183\163\230\137\141\228\184\141\230\156\131\233\156\178\229\135\186\228\190\134
    F.zoom = F.zoom + 2.05 * max(abs(F.ox), abs(F.oy)) + abs(F.tilt) * 0.95
    F.zoom = min(1.95, F.zoom)
    F.on = F.zoom > 1.0008 or F.rays > 0.004 or F.dof > 0.004 or F.grain > 0.004 or F.streak > 0.004 or F.gm > 0.004 or F.mb > 0.004 or F.imp > 0.004 or F.bars > 0.002 or abs(F.exp - 0.5) > 0.004 or F.fl > 0.002 or F.tw > 0.01
    return F.on
end
function FX.clearFilm()
    for i = #shots, 1, -1 do shots[i] = nil end
    for i = #skins, 1, -1 do skins[i] = nil end
    kick.x, kick.y, kick.vx, kick.vy, kick.r, kick.vr = 0, 0, 0, 0, 0, 0
    F.on = false
    endSlow()
end

-- =====================================================================
-- \231\143\190\230\136\144\231\154\132\229\185\190\229\165\151\233\143\161\233\160\173\227\128\130lv = \230\138\128\232\131\189\231\173\137\231\180\154\239\188\1367 = S\239\188\1408 \233\157\158\229\135\161\239\188\1409 \229\130\179\232\170\170\239\188\14010 \231\165\158\239\188\14011 \231\179\187\231\181\177\239\188\137\227\128\130\229\144\140\228\184\128\229\165\151\229\164\167\233\143\161\233\160\173 7 \231\167\146\229\133\167\229\143\170\228\190\134\228\184\128\230\172\161\239\188\140\233\128\163\232\145\151\230\148\190\230\138\128\232\131\189\230\153\130\231\148\168\229\176\143\231\154\132
-- =====================================================================
local bigAt = -99
local function heavy(lv) return lv >= ES.EX and FX.filmMode ~= 1 end
-- \232\181\183\230\137\139\239\188\154\233\143\161\233\160\173\229\163\147\233\129\142\229\142\187\239\188\140\229\155\155\229\145\168\232\153\155\230\142\137\239\188\140\233\161\143\232\137\178\230\159\147\230\136\144\229\133\131\231\180\160\231\154\132\233\161\143\232\137\178
function FX.sceneCast(p, sty, lv, rel, dir)
    if FX.noFilm then return end
    local now = getTimestampMs() / 1000
    if heavy(lv) and now - bigAt > 7 and rel > 0.2 then
        bigAt = now
        local z = 1.10 + (lv - 7) * 0.045
        local L = rel + 0.55
        FX.bars(L + 0.5, 0.20, 0.35)
        FX.push(p, z, L, rel, 0.30, (cos(dir) - sin(dir)) > 0 and 0.030 or -0.030)
        FX.dof(p, L, 0.75, 0.13, rel * 0.8, 0.25)
        FX.grade(sty, L + 1.0, 0.85, 0.2, 0.8)
        FX.dim(rel + 0.12, 0.11, rel * 0.7, 0.10)
        FX.slow(0.62, rel * 0.8, 0.15)
        return true
    elseif lv >= 6 then
        FX.push(p, 1.03 + (lv - 6) * 0.012, rel + 0.30, rel, 0.22)
        FX.grade(sty, rel + 0.8, 0.45, 0.15, 0.5)
    end
    return false
end
-- \230\140\137\232\145\151\230\138\128\232\131\189\233\141\181\232\147\132\229\138\155\239\188\154\233\143\161\233\160\173\230\133\162\230\133\162\229\163\147\233\129\142\229\142\187\239\188\140\229\155\155\229\145\168\230\154\151\228\184\139\228\190\134\239\188\140\233\161\143\232\137\178\228\184\128\233\187\158\233\187\158\230\159\147\228\184\138\229\142\187\227\128\130get() \232\191\148\229\155\158\232\147\132\228\186\134\229\164\154\229\176\145\239\188\1360\239\189\1581\239\188\137\239\188\140\232\191\148\229\155\158 nil \229\176\177\230\152\175\233\172\134\230\137\139\228\186\134\239\188\140\233\143\161\233\160\173\232\135\170\229\183\177\233\128\128\229\155\158\229\142\187
function FX.chargeShot(who, sty, lv, get)
    if FX.noFilm then return end
    local e, z, c = 0, 0.035 + lv * 0.0085, sty.c
    local m = max(c[1], c[2], c[3], 0.01)
    local lo = { 0.42 - 0.10 * c[1] / m, 0.42 - 0.10 * c[2] / m, 0.50 - 0.10 * c[3] / m }
    local hi = { 0.50 + 0.15 * c[1] / m, 0.50 + 0.12 * c[2] / m, 0.48 + 0.14 * c[3] / m }
    local last = 0
    return FX.shot(60, function(f, k, t, o)
        local v = get()
        local dt = min(0.05, t - last); last = t
        if v then e = e + (sm(v) - e) * min(1, dt * 7) else e = e - dt / 0.28 end
        if e <= 0 and not v then o.dead = true; return end
        local q = max(0, e)
        f.zoom = f.zoom + z * q
        f.exp = f.exp - (0.03 + lv * 0.004) * q
        if lv >= 5 then f.dof = max(f.dof, (0.10 + (lv - 5) * 0.07) * q); f.dofr = 0.17 end
        if q > f.gm then f.gm, f.ga, f.gb = q * (0.25 + lv * 0.035), lo, hi; f.gc, f.gs = 0.30, 0.56 end
        local x, y = look(who)
        focus(x, y, q + 0.001)
    end, "charge")
end
-- \232\147\132\230\187\191\228\186\134\229\134\141\233\172\134\230\137\139\231\154\132\229\164\167\230\139\155\239\188\154\229\146\140\230\173\163\229\184\184\232\181\183\230\137\139\231\154\132\229\164\167\233\143\161\233\160\173\228\184\128\230\168\163\239\188\1407 \231\167\146\229\133\167\229\143\170\228\190\134\228\184\128\230\172\161
function FX.sceneHeld(p, sty, lv, ch)
    if FX.noFilm then return false end
    local now = getTimestampMs() / 1000
    if heavy(lv) and ch > 0.55 and now - bigAt > 7 then
        bigAt = now
        FX.bars(1.1, 0.06, 0.40); FX.grade(sty, 1.4, 0.85, 0.04, 0.9)
        return true
    end
    if lv >= 6 then FX.grade(sty, 0.8, 0.45, 0.05, 0.5) end
    return false
end
-- \229\135\186\230\137\139\231\154\132\228\184\128\228\184\139\239\188\154\230\137\139\228\184\138\231\154\132\229\133\137\230\154\136\227\128\129\233\171\148\231\169\141\229\133\137\227\128\129\229\143\141\232\161\157
function FX.sceneRelease(p, x, y, z, up, sty, lv, dir, big)
    if FX.noFilm then return end
    local dx, dy = cos(dir), sin(dir)
    FX.kick(dx, dy, 0.4 + lv * 0.16)
    if lv >= 4 then FX.tint(sty, 0.7 + lv * 0.05, 0.75) end
    if lv >= 4 then FX.flare(x, y, z, up, 40 + lv * 9, sty, 0.28 + lv * 0.03) end
    if lv >= 6 then
        local w = { x = x, y = y, z = z, up = up }
        FX.streak(0.5, 0.25 + (lv - 6) * 0.11, 0.04, 0.4); FX.rays(w, 0.6, 0.22 + (lv - 6) * 0.11, 0.05, 0.5)
        FX.smear(dx, dy, 0.16, 0.25 + (lv - 6) * 0.08)
    end
    if big then
        FX.slow(0.22, 0.16 + (lv - 8) * 0.05, 0.40); FX.expose(0.30, 0.16); FX.sound("slowin")
        if lv >= ES.LEG then FX.impactFrame(0.085, sty.k, 1); FX.sound("braam") end
    end
end
-- \231\160\184\228\184\173\231\154\132\228\184\128\228\184\139\239\188\154lv \231\173\137\231\180\154\239\188\140r \229\141\138\229\190\145\227\128\130\229\143\170\230\156\137\231\156\159\230\173\163\229\164\167\231\154\132\230\137\141\230\156\137\230\133\162\229\139\149\228\189\156\229\146\140\229\174\154\230\160\188
local hitAt = -99
function FX.sceneHit(x, y, z, r, sty, lv)
    if FX.noFilm then return end
    local now = getTimestampMs() / 1000
    local w = { x = x, y = y, z = z, up = 40 }
    if r >= 2.5 then FX.tint(sty, 1.1 + r * 0.06, 0.85) end
    if r >= 3 or lv >= 7 then FX.streak(0.55, min(0.9, 0.18 + r * 0.05 + lv * 0.03), 0.03, 0.45); FX.rays(w, 0.8, min(1, 0.20 + r * 0.06 + lv * 0.03), 0.04, 0.65) end
    if heavy(lv) and r >= 3 and now - hitAt > 2.5 then
        hitAt = now
        FX.slow(0.28, 0.14, 0.32); FX.expose(0.35, 0.20); FX.sound("subdrop")
        FX.push(w, 1.07, 0.5, 0.05, 0.40)
        FX.flare(x, y, z, 50, 60 + r * 14, sty, 0.7)
    end
end

-- \230\175\143\229\185\128\239\188\154\230\133\162\229\139\149\228\189\156\227\128\129\232\178\188\232\186\171\229\133\137\227\128\130\230\154\171\229\129\156\231\154\132\230\153\130\229\128\153\229\133\137\228\185\159\231\185\188\231\186\140\229\139\149
local lastT = 0
local function tick()
    local t = getTimestampMs()
    local dt = min(0.05, max(0, (t - lastT) / 1000))
    lastT = t
    slowTick(dt)
    skinTick(isGamePaused() and dt * 0.35 or dt * FX.ts)
end
if ES.cineHooks then for ev, fn in pairs(ES.cineHooks) do Events[ev].Remove(fn) end end
ES.cineHooks = { OnTickEvenPaused = ES.guard(_L("\233\155\187\229\189\177\229\177\164", 2652), tick), OnPlayerDeath = ES.guard(_L("\233\155\187\229\189\177\229\177\164\230\148\182\229\176\190", 2653), function(who) if who == getSpecificPlayer(0) then endSlow() end end) }
for ev, fn in pairs(ES.cineHooks) do Events[ev].Add(fn) end
