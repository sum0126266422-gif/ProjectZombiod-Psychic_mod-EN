-- =====================================================================
--  \232\182\133\232\131\189\229\138\155 \194\183 \230\160\184\229\191\131\239\188\154\231\173\137\231\180\154\227\128\129\229\173\152\230\170\148\230\149\184\230\147\154\227\128\129\229\176\141\230\174\173\229\177\141\231\154\132\229\130\183\229\174\179\229\146\140\229\144\132\231\168\174\231\139\128\230\133\139\227\128\129\229\174\154\230\153\130\228\187\187\229\139\153
--  Project Zomboid B42 -- \229\150\174\230\169\159\227\128\129\232\129\175\230\169\159\233\131\189\232\131\189\231\148\168
-- =====================================================================
Esper = Esper or {}
local ES = Esper
ES.VER = 2
local floor, sin, cos, sqrt, abs, max, min, atan2, pi = math.floor, math.sin, math.cos, math.sqrt, math.abs, math.max, math.min, math.atan2, math.pi
local function rnd(a, b) return a + (b - a) * ZombRandFloat(0, 1) end
function ES.now() return getTimestampMs() end
function ES.me() return getSpecificPlayer(0) end
function ES.clamp(v, a, b) if v < a then return a elseif v > b then return b end return v end
function ES.say(p, s, good)
    local c = good == false and { 255, 120, 100 } or { 150, 235, 255 }
    p:setHaloNote(s, c[1], c[2], c[3], 320)
end
local guard = ES.guard or function(what, fn)
    return function(...)
        local ok, err = pcall(fn, ...)
        if not ok then print(_L("[\232\182\133\232\131\189\229\138\155] ", 2645) .. what .. _L(" \229\135\186\233\140\175: ", 12) .. tostring(err)) end
    end
end
ES.guard = guard

-- =====================================================================
-- \231\173\137\231\180\154\239\188\154\229\141\129\228\184\128\229\128\139\229\164\167\231\180\154\239\188\136F E D C B A S \233\157\158\229\135\161 \229\130\179\232\170\170 \231\165\158\231\180\154 \231\179\187\231\181\177\231\180\154\239\188\137\239\188\140\230\175\143\231\180\154\229\136\134 - / \230\153\174\233\128\154 / +
-- =====================================================================
ES.Tiers = {
    { id = "F", name = _L("F\231\180\154", 2654), c = { 0.66, 0.68, 0.70 } }, { id = "E", name = _L("E\231\180\154", 2655), c = { 0.80, 0.90, 0.80 } }, { id = "D", name = _L("D\231\180\154", 2656), c = { 0.42, 0.88, 0.42 } },
    { id = "C", name = _L("C\231\180\154", 2657), c = { 0.35, 0.68, 1 } }, { id = "B", name = _L("B\231\180\154", 2658), c = { 0.70, 0.46, 1 } }, { id = "A", name = _L("A\231\180\154", 2659), c = { 0.95, 0.92, 0.28 } },
    { id = "S", name = _L("S\231\180\154", 2660), c = { 1, 0.28, 0.28 } }, { id = "N", name = _L("\233\157\158\229\135\161\231\180\154", 2661), c = { 1, 0.42, 0.84 } }, { id = "L", name = _L("\229\130\179\232\170\170\231\180\154", 2662), c = { 1, 0.54, 0.14 } },
    { id = "G", name = _L("\231\165\158\231\180\154", 2663), c = { 1, 0.84, 0.38 } }, { id = "X", name = _L("\231\179\187\231\181\177\231\180\154", 2664), c = { 0.15, 0.96, 1 } },
}
ES.EX, ES.LEG, ES.GOD, ES.SYS = 8, 9, 10, 11
local SHORT = { [8] = _L("\233\157\158\229\135\161", 2665), [9] = _L("\229\130\179\232\170\170", 2666), [10] = _L("\231\165\158", 2667), [11] = _L("\231\179\187\231\181\177", 2668) }
-- \230\168\153\231\177\164\228\184\138\231\154\132\231\159\173\229\144\141\229\173\151\239\188\154F\231\180\154\227\128\129\233\157\158\229\135\161\227\128\129\231\165\158\231\180\154......
function ES.tierTab(t) return t < ES.EX and ES.Tiers[t].name or t == ES.GOD and _L("\231\165\158\231\180\154", 2663) or SHORT[t] end
ES.SubMark = { "-", "", "+" }
-- \229\176\143\231\180\154\229\189\177\233\159\191\239\188\154\229\168\129\229\138\155\227\128\129\229\134\183\229\141\187
ES.SubPower = { 0.85, 1, 1.22 }
ES.SubCool = { 1.12, 1, 0.84 }
function ES.rankName(t, s)
    local tier = ES.Tiers[t]
    if EndLang.en then return ES.rankShort(t, s) .. " Rank" end
    if t >= ES.EX then return tier.name .. ES.SubMark[s or 2] end
    return tier.id .. ES.SubMark[s or 2] .. _L("\231\180\154", 2669)
end
function ES.rankShort(t, s)
    local tier = ES.Tiers[t]
    return (SHORT[t] or tier.id) .. ES.SubMark[s or 2]
end
-- \230\156\137\229\185\190\229\128\139\228\184\187\229\139\149\227\128\129\229\185\190\229\128\139\232\162\171\229\139\149\227\128\130A- \229\146\140 A \230\152\175\229\133\169\229\128\139\228\184\187\229\139\149\239\188\140A+ \230\145\184\229\136\176 S \231\180\154\233\150\128\230\170\187\239\188\140\230\156\137\228\184\137\229\128\139\239\188\155\229\130\179\232\170\170- \233\130\132\229\183\174\228\184\128\229\143\163\230\176\163\239\188\140\228\184\137\229\128\139\239\188\140\229\130\179\232\170\170\232\181\183\229\155\155\229\128\139
function ES.slots(t, s)
    if t <= 2 then return 0, 1 elseif t <= 4 then return 1, 1 elseif t == 5 then return 2, 1
    elseif t == 6 then return s == 3 and 3 or 2, 1 elseif t == 7 then return 3, 1 elseif t == ES.EX then return 3, 2
    elseif t == ES.LEG then return s == 1 and 3 or 4, 2 elseif t == ES.GOD then return 4, 2 end
    return 8, 99
end

-- =====================================================================
-- \230\149\184\230\147\154\239\188\154\232\183\159\232\145\151\232\167\146\232\137\178\229\173\152\230\170\148
-- =====================================================================
function ES.data(p)
    local md = p:getModData()
    local d = md.Esper
    if not d then d = { v = ES.VER, sub = 2, xp = 0 }; md.Esper = d end
    if (d.v or 1) < 2 then d.v = 2; ES.upgradePots(d.pot) end
    return d
end
-- \232\136\138\229\173\152\230\170\148\239\188\154\228\187\165\229\137\141\229\143\170\230\156\137\228\185\157\231\180\154\239\188\140\231\165\158\231\180\154\230\142\146\231\172\172 8\239\188\155\231\143\190\229\156\168\228\184\173\233\150\147\229\164\154\228\186\134\233\157\158\229\135\161\229\146\140\229\130\179\232\170\170\239\188\140\231\165\158\231\180\154\230\142\146\231\172\172 10\227\128\130\229\150\157\233\129\142\231\154\132\231\165\158\231\180\154\232\151\165\229\138\145\232\183\159\232\145\151\230\140\170\233\129\142\229\142\187
function ES.upgradePots(b)
    if not b then return end
    for s = 1, 3 do local a, k = b["8_" .. s], "10_" .. s; if a then b[k] = (b[k] or 0) + a; b["8_" .. s] = nil end end
end
-- \229\133\168\229\177\128\233\129\184\233\160\133\239\188\136\228\191\174\230\148\185\229\153\168\233\160\129\233\157\162\227\128\129\232\168\173\231\189\174\231\170\151\232\163\161\230\148\185\239\188\137\239\188\154\229\173\152\229\156\168\233\128\153\229\128\139\229\173\152\230\170\148\231\154\132\228\184\150\231\149\140\230\149\184\230\147\154\232\163\161
local spare = {}
function ES.conf()
    local g
    if isClient() then                                 -- \232\129\175\230\169\159\239\188\154\230\175\143\229\128\139\228\186\186\231\154\132\232\168\173\231\189\174\232\183\159\232\145\151\232\135\170\229\183\177\231\154\132\232\167\146\232\137\178
        local p = getSpecificPlayer(0)
        if not p then g = spare else local md = p:getModData(); if not md.EsperConf then md.EsperConf = {} end g = md.EsperConf end
    else g = ModData.getOrCreate("EsperConf") end
    if not g.v then
        g.v = 1
        g.dmg, g.cool, g.range, g.time = 1, 1, 1, 1      -- \229\128\141\231\142\135
        g.keys = { 44, 20, 34, 21 }                       -- Z T G Y
        g.numbers, g.shake, g.flash, g.light, g.bar = true, true, true, true, true
        g.loud = true
        g.quality = 1
        g.weapons, g.weaponLuck = true, 1
        g.growth = true
        g.keep = true
    end
    -- \232\129\175\230\169\159\230\153\130\229\143\170\230\156\137\230\156\141\228\184\187\232\131\189\230\148\185\229\128\141\231\142\135\227\128\129\233\151\156\230\142\137\229\143\151\229\130\183\233\128\153\228\186\155\239\188\155\229\133\182\228\187\150\231\142\169\229\174\182\228\184\128\229\190\139\230\140\137\232\166\143\231\159\169\228\190\134
    if g ~= spare and isClient() and ES.boss and not ES.boss() then
        g.dmg, g.cool, g.range, g.time, g.potMul, g.potLuck, g.scrLuck, g.riskMul = 1, 1, 1, 1, nil, nil, nil, nil
        g.nocd, g.noHurt, g.potFree, g.washSafe, g.realFire = nil, nil, nil, nil, nil
    end
    return g
end

-- =====================================================================
-- \229\174\154\230\153\130\228\187\187\229\139\153\239\188\136\233\129\138\230\136\178\230\154\171\229\129\156\230\153\130\228\184\128\232\181\183\229\129\156\239\188\137
-- =====================================================================
local tasks = {}
local clock, lastMs, DT = 0, 0, 0
function ES.clock() return clock end
function ES.dt() return DT end
-- fn(dt, \229\183\178\231\182\147\233\129\142\228\186\134\229\185\190\231\167\146, \232\181\176\229\174\140\231\154\132\230\175\148\228\190\139)\239\188\140\232\191\148\229\155\158 true \230\143\144\229\137\141\231\181\144\230\157\159
function ES.during(sec, fn, done)
    local o = { t = 0, sec = sec, fn = fn, done = done, G = ES.fx and ES.fx.G, R = ES.fx and ES.fx.R }
    tasks[#tasks + 1] = o
    return o
end
function ES.after(sec, fn) return ES.during(sec, nil, fn) end
-- \230\175\143\233\154\148 gap \231\167\146\229\129\154\228\184\128\230\172\161\239\188\140\229\133\177 n \230\172\161\239\188\136\231\172\172\228\184\128\230\172\161\233\166\172\228\184\138\229\129\154\239\188\137
function ES.every(gap, n, fn, done)
    local i, next = 0, 0
    return ES.during(gap * n + 0.01, function(_, t)
        while i < n and t >= next do i = i + 1; next = next + gap; if fn(i) then return true end end
        return i >= n
    end, done)
end
function ES.cancel(o) if o then o.dead = true end end
local function runTasks()
    local n, j = #tasks, 0
    for i = 1, n do
        local o = tasks[i]
        if not o.dead then
            o.t = o.t + DT
            ES.fx.G, ES.fx.R = o.G, o.R
            local stop = o.fn and o.fn(DT, o.t, min(1, o.t / o.sec))
            if stop or o.t >= o.sec then o.dead = true; if o.done then o.done(o) end end
        end
    end
    ES.fx.G, ES.fx.R = nil, nil
    local m = #tasks
    for i = 1, m do local o = tasks[i]; if not o.dead then j = j + 1; if j ~= i then tasks[j] = o end end end
    for i = j + 1, m do tasks[i] = nil end
end

-- =====================================================================
-- \230\174\173\229\177\141
-- =====================================================================
local Z = {}
ES.z = Z

-- ---------------- \228\191\174\230\148\185\229\153\168\232\163\161\230\149\181\229\176\141\231\154\132\228\186\186\239\188\136\229\188\183\231\155\156\227\128\129\230\149\181\230\150\185\229\163\171\229\133\181\239\188\137\228\185\159\231\174\151\230\149\181\228\186\186 ----------------
-- \230\138\128\232\131\189\229\133\168\230\152\175\230\140\137\230\174\173\229\177\141\229\175\171\231\154\132\239\188\140\230\137\128\228\187\165\231\181\166\228\186\186\229\165\151\228\184\128\229\177\164\230\174\188\239\188\154\228\189\141\231\189\174\227\128\129\232\161\128\233\135\143\231\133\167\229\184\184\229\149\143\228\187\150\230\156\172\228\186\186\239\188\140\230\147\138\233\163\155\227\128\129\229\135\141\228\189\143\227\128\129\230\139\191\232\181\176\230\143\155\230\136\144\228\186\186\231\154\132\229\129\154\230\179\149
local function people() local n = EndTrainer and EndTrainer.npc; return n and n.live or nil end
local MANHP = 42                                 -- \229\130\183\229\174\179 1.0 \230\137\163\228\186\186 42 \233\187\158\232\161\128\239\188\136\230\187\191\232\161\128 100\239\188\137
local OWN, Man = {}, {}
local function nothing() end
for _, k in ipairs({ "setZ", "setDirectionAngle", "setTarget", "setAlphaAndTarget", "pathToLocationF", "SetOnFire", "setHitDir", "setHitForce", "setStaggerBack", "reportEvent", "removeFromSquare", "setUseless", "getTarget", "setNoTeeth" }) do OWN[k] = nothing end
function OWN.isOnFloor() return false end
function OWN.isKnockedDown() return false end
function OWN.isOnFire() return false end
function OWN.getHealth(m) return m.n:getBodyDamage():getOverallBodyHealth() / MANHP end
function OWN.setHealth(m, v) end
Man.__index = function(m, k)
    local fn = OWN[k]
    if not fn then
        fn = function(s, ...) local q = s.n[k]; if q then return q(s.n, ...) end end           -- \228\186\186\230\178\146\230\156\137\231\154\132\230\150\185\230\179\149\229\176\177\231\149\182\230\178\146\233\128\153\229\155\158\228\186\139
        OWN[k] = fn
    end
    return fn
end
-- \232\129\175\230\169\159\230\153\130\231\154\132\229\133\182\228\187\150\231\142\169\229\174\182\228\185\159\229\165\151\233\128\153\229\177\164\230\174\188\239\188\136m.pal\239\188\137\239\188\140\231\156\159\230\173\163\229\139\149\230\137\139\231\154\132\233\131\168\229\136\134\229\156\168 Esper97Pvp
-- \230\174\188\228\184\138\230\178\146\230\156\137\229\175\171\231\154\132\229\173\151\230\174\181\239\188\140\229\149\143\229\174\131\230\156\131\229\190\151\229\136\176\228\184\128\229\128\139\229\135\189\230\149\184\239\188\136\232\189\137\229\142\187\229\149\143\230\156\172\228\186\186\239\188\137\239\188\140\230\137\128\228\187\165\231\148\168\229\190\151\229\136\176\231\154\132\233\131\189\232\166\129\229\133\136\229\175\171\228\184\138
function Z.shell(n) return setmetatable({ man = true, pal = false, n = n, q = {}, fell = -9 }, Man) end
local function stopMan(m, sec) local t = getTimestampMs() + sec * 1000; if t > (m.q.stopTill or 0) then m.q.stopTill = t end end
local function killMan(m)
    if m.pal then ES.pal.hurt(m, 999, { raw = true }); return end
    local n, p = m.n, ES.me()
    if n:isDead() then return end
    m.q.stopTill = nil
    n:setAttackedBy(p)
    n:getBodyDamage():ReduceGeneralHealth(999); n:setHealth(0)
    p:setSurvivorKills(p:getSurvivorKills() + 1)
    if ES.onKillXp then ES.onKillXp() end
end
OWN.removeFromWorld = killMan
OWN.knockDown = function(m)
    if m.pal then ES.pal.down(m); return end
    local n = m.n
    if n:isDead() or n:getVehicle() or m.fell and ES.clock() - m.fell < 2 then return end
    m.fell = ES.clock()
    m.q.stopTill = nil
    n:setBumpType("stagger"); n:setVariable("BumpDone", false); n:setVariable("BumpFall", true); n:setVariable("BumpFallType", ZombRand(2) == 0 and "pushedFront" or "pushedBehind")
end
local function hurtMan(m, dmg, o)
    if m.pal then return ES.pal.hurt(m, dmg, o) end
    local n = m.n
    if n:isDead() then return false end
    if n:isGodMod() or m.q.f and m.q.f.invul == true then if not o.quiet then ES.fx.text(n:getX(), n:getY(), n:getZ(), _L("\229\133\141\231\150\171", 2670), { 0.8, 0.8, 0.8 }) end return false end
    dmg = o.raw and dmg or dmg * ES.skillDmg * ES.conf().dmg
    if not o.quiet then ES.fx.text(n:getX(), n:getY(), n:getZ(), tostring(max(1, floor(dmg * 100))), o.c or { 1, 0.92, 0.55 }, dmg >= 5) end
    local bd = n:getBodyDamage()
    if bd:getOverallBodyHealth() - dmg * MANHP <= 0 then killMan(m); return true end
    bd:ReduceGeneralHealth(dmg * MANHP)
    if not o.dot then
        if o.down then m:knockDown() end
        if o.push and o.src then Z.push(m, n:getX() - o.src.x, n:getY() - o.src.y, o.push) end
    end
    if o.st then Z.give(m, o.st, o.sec or 4, o.pow or 1) end
    return false
end
-- \230\175\143\228\184\128\229\185\128\230\156\128\229\164\154\230\149\184\228\184\128\233\129\141\233\153\132\232\191\145\231\154\132\230\174\173\229\177\141
local snap, snapAt = {}, -1
function Z.all()
    if snapAt == clock then return snap end
    snapAt = clock
    local p = ES.me()
    local px, py, n = p:getX(), p:getY(), 0
    local l = getCell():getZombieList()
    for i = 0, l:size() - 1 do
        local z = l:get(i)
        local x, y = z:getX(), z:getY()
        if abs(x - px) < 45 and abs(y - py) < 45 and not z:isDead() then
            n = n + 1
            local o = snap[n]
            if not o then o = {}; snap[n] = o end
            o.z, o.x, o.y, o.lv, o.pal = z, x, y, z:getZ(), nil
        end
    end
    for _, q in ipairs(people() or {}) do
        local b = q.hostile and q.z
        if b and not b:isDead() and b:getCurrentSquare() then
            local x, y = b:getX(), b:getY()
            if abs(x - px) < 45 and abs(y - py) < 45 then
                if not q.esMan or q.esMan.n ~= b then q.esMan = setmetatable({ man = true, pal = false, n = b, q = q, fell = -9 }, Man) end
                n = n + 1
                local o = snap[n]
                if not o then o = {}; snap[n] = o end
                o.z, o.x, o.y, o.lv, o.pal = q.esMan, x, y, b:getZ(), nil
            end
        end
    end
    for _, m in ipairs(ES.pal and ES.pal.all() or {}) do                -- \232\129\175\230\169\159\230\153\130\231\154\132\229\133\182\228\187\150\231\142\169\229\174\182
        local x, y = m.n:getX(), m.n:getY()
        if abs(x - px) < 45 and abs(y - py) < 45 then
            n = n + 1
            local o = snap[n]
            if not o then o = {}; snap[n] = o end
            o.z, o.x, o.y, o.lv, o.pal = m, x, y, m.n:getZ(), true
        end
    end
    for i = n + 1, #snap do snap[i] = nil end
    return snap
end
-- \229\156\147\229\156\136\232\163\161\231\154\132\230\174\173\229\177\141\239\188\140\230\140\137\232\191\145\229\136\176\233\129\160\239\188\155lim \230\156\128\229\164\154\229\185\190\229\128\139\239\188\136\229\133\136\230\140\145\230\174\173\229\177\141\239\188\140\228\184\141\229\164\160\230\137\141\232\188\170\229\136\176\229\133\182\228\187\150\231\142\169\229\174\182\239\188\137
-- solo\239\188\154\228\184\141\232\166\129\229\133\182\228\187\150\231\142\169\229\174\182\227\128\130\232\135\170\229\183\177\230\156\131\230\137\190\231\155\174\230\168\153\231\154\132\230\139\155\229\188\143\227\128\129\229\133\137\231\146\176\227\128\129\232\173\183\231\189\169\231\148\168\239\188\140\228\184\141\232\191\189\232\145\151\230\156\139\229\143\139\230\137\147\239\188\155\231\156\139\229\136\165\228\186\186\230\148\190\230\138\128\232\131\189\231\154\132\233\135\141\230\188\148\239\188\136FX.R\239\188\137\228\185\159\228\184\141\232\166\129
function Z.near(x, y, lv, r, lim, solo)
    local out, r2 = {}, r * r
    local skip = solo or ES.fx.R
    for _, o in ipairs(Z.all()) do
        if abs(o.lv - lv) < 0.95 and not (skip and o.pal) and not o.z:isDead() then
            local dx, dy = o.x - x, o.y - y
            local d = dx * dx + dy * dy
            if d <= r2 then out[#out + 1] = { z = o.z, x = o.x, y = o.y, d = d, pal = o.pal } end
        end
    end
    if lim then
        table.sort(out, function(a, b) if a.pal ~= b.pal then return b.pal == true end return a.d < b.d end)
        for i = #out, lim + 1, -1 do out[i] = nil end
    end
    return out
end
-- \229\190\158 (x,y) \230\156\157 dir \230\150\185\229\144\145\231\154\132\230\137\135\229\189\162\239\188\140half = \229\141\138\232\167\146\239\188\136\229\188\167\229\186\166\239\188\137
function Z.cone(x, y, lv, dir, half, r)
    local out = {}
    for _, o in ipairs(Z.near(x, y, lv, r)) do
        local a = atan2(o.y - y, o.x - x) - dir
        while a > pi do a = a - 2 * pi end
        while a < -pi do a = a + 2 * pi end
        if abs(a) <= half or o.d < 0.6 then out[#out + 1] = o end
    end
    return out
end
-- \233\155\162\231\183\154\230\174\181\229\164\154\232\191\145
function Z.line(x1, y1, x2, y2, lv, w)
    local out = {}
    local dx, dy = x2 - x1, y2 - y1
    local L2 = max(0.01, dx * dx + dy * dy)
    local skip = ES.fx.R
    for _, o in ipairs(Z.all()) do
        if abs(o.lv - lv) < 0.95 and not (skip and o.pal) and not o.z:isDead() then
            local k = ES.clamp(((o.x - x1) * dx + (o.y - y1) * dy) / L2, 0, 1)
            local ex, ey = o.x - x1 - dx * k, o.y - y1 - dy * k
            if ex * ex + ey * ey <= w * w then out[#out + 1] = { z = o.z, x = o.x, y = o.y, k = k, d = k } end
        end
    end
    return out
end
-- \228\184\173\233\150\147\230\156\137\230\178\146\230\156\137\231\137\134\239\188\136\233\154\148\231\137\134\230\148\190\230\138\128\232\131\189\228\184\141\229\144\136\231\144\134\239\188\137
function Z.wall(x1, y1, x2, y2, lv)
    return LosUtil.lineClearCollide(floor(x2), floor(y2), floor(lv), floor(x1), floor(y1), floor(lv), false)
end

-- ---------------- \229\174\154\230\160\188\229\146\140\232\174\138\230\133\162\239\188\154\230\175\143\229\185\128\230\138\138\229\174\131\229\190\158\233\129\138\230\136\178\231\154\132\230\155\180\230\150\176\229\144\141\229\150\174\232\163\161\230\139\191\229\135\186\228\190\134 ----------------
local held = {}
ES.held = held
-- \230\148\190\229\155\158\230\155\180\230\150\176\229\144\141\229\150\174\227\128\130\232\181\176\233\129\160\228\186\134\232\162\171\233\129\138\230\136\178\230\148\182\232\181\176\231\154\132\239\188\136\229\183\178\231\182\147\228\184\141\229\156\168\228\187\187\228\189\149\230\160\188\229\173\144\228\184\138\239\188\137\228\184\141\232\131\189\230\148\190\229\155\158\229\142\187\239\188\140\228\184\141\231\132\182\230\156\131\232\174\138\230\136\144\231\156\139\228\184\141\232\166\139\231\154\132\229\185\189\233\157\136\230\174\173\229\177\141
local function back(l, z) if z:getCurrentSquare() then l:add(z) end end
local stopAll, stopUntil = false, 0
-- k = 0 \229\174\140\229\133\168\228\184\141\229\139\149\239\188\1400.5 = \228\184\128\229\141\138\233\128\159\229\186\166\239\188\155sec \231\167\146
function Z.hold(z, sec, k)
    if z.pal then ES.pal.hold(z, sec, k or 0); return {} end
    if z.man then stopMan(z, sec * (1 - (k or 0))); return {} end
    local h = held[z]
    local untilT = clock + sec
    if h and h.k <= (k or 0) and h.untilT > untilT then return h end
    h = h or { acc = 0 }
    h.k, h.untilT = k or 0, untilT
    held[z] = h
    return h
end
function Z.free(z)
    if z.pal then ES.pal.free(z); return end
    if z.man then z.q.stopTill = nil; return end
    local h = held[z]
    if not h then return end
    held[z] = nil
    if h.out then back(getCell():getObjectList(), z) end
    h.out = false
end
function Z.isHeld(z) local h = held[z]; return h and h.k == 0 end
-- \229\133\168\228\184\150\231\149\140\229\129\156\228\184\139\228\190\134\227\128\130\232\129\175\230\169\159\230\153\130\229\133\182\228\187\150\231\142\169\229\174\182\228\185\159\229\129\156\228\189\143\239\188\155quiet\239\188\154\230\152\175\229\136\165\228\186\186\229\129\156\231\154\132\239\188\140\230\136\145\233\128\153\233\130\138\229\143\170\230\152\175\232\183\159\232\145\151\229\129\156
local beasts = {}
function Z.stopWorld(sec, quiet)
    stopAll, stopUntil = true, clock + sec
    if not quiet and ES.pal then ES.pal.world(sec) end
    for _, q in ipairs(people() or {}) do q.stopTill = getTimestampMs() + sec * 1000 end       -- \228\186\186\228\185\159\229\129\156\228\189\143\239\188\140\233\154\138\229\143\139\229\146\140\230\149\181\228\186\186\228\184\128\230\168\163
    local it = getCell():getObjectList():iterator()
    while it:hasNext() do local o = it:next(); if instanceof(o, "IsoAnimal") then beasts[#beasts + 1] = o end end
end
function Z.worldStopped() return stopAll end
-- \231\143\190\229\156\168\229\176\177\230\129\162\229\190\169
function Z.goWorld()
    if not stopAll then return end
    stopUntil = clock
    for _, h in pairs(held) do if h.world or h.untilT > clock + 9999 then h.untilT = clock end end
    for _, q in ipairs(people() or {}) do q.stopTill = 0 end
end
local function takeOut()
    if isGamePaused() then return end
    local l = nil
    if stopAll then
        l = getCell():getObjectList()
        for _, o in ipairs(Z.all()) do if not held[o.z] and not o.z.man then held[o.z] = { acc = 0, k = 0, untilT = stopUntil, world = true } end end
        for _, m in ipairs(ES.pal and ES.pal.all() or {}) do if not held[m.n] and not ES.pal.moves(m) then held[m.n] = { acc = 0, k = 0, untilT = stopUntil, world = true } end end
        for i = #beasts, 1, -1 do if not held[beasts[i]] and not beasts[i]:isDead() then held[beasts[i]] = { acc = 0, k = 0, untilT = stopUntil } end; beasts[i] = nil end
    end
    for z, h in pairs(held) do
        if not h.out then
            h.acc = h.acc + h.k
            if h.acc >= 1 then h.acc = h.acc - 1
            else l = l or getCell():getObjectList(); l:remove(z); h.out = true end
        end
    end
end
local gone = {}
local function putBack()
    local l, n = nil, 0
    for z, h in pairs(held) do
        if h.out then l = l or getCell():getObjectList(); back(l, z); h.out = false end
        if clock >= h.untilT or z:isDead() or not z:getCurrentSquare() then n = n + 1; gone[n] = z end
    end
    for i = 1, n do
        local z = gone[i]
        gone[i] = nil
        local h = held[z]
        held[z] = nil
        if h.pend and not z:isDead() and z:getCurrentSquare() then Z.hurt(z, h.pend, h.pendO or {}) end       -- \230\153\130\233\150\147\230\129\162\229\190\169\239\188\140\229\129\156\228\189\143\230\153\130\230\140\168\231\154\132\230\137\147\228\184\128\232\181\183\231\174\151
        if h.done then h.done(z) end
    end
    if stopAll and clock >= stopUntil then stopAll = false; if ES.pal then ES.pal.worldEnd() end; if ES.onTimeGo then ES.onTimeGo() end end
end

-- ---------------- \230\144\172\229\139\149 ----------------
function Z.put(z, x, y, lv)
    if z.pal then ES.pal.put(z, x, y); return end
    z:setX(x); z:setY(y); z:setNextX(x); z:setNextY(y); z:setLastX(x); z:setLastY(y)
    if lv then z:setZ(lv) end
    z:setCurrentSquareFromPosition()
end
-- \229\190\128 (dx,dy) \230\150\185\229\144\145\230\142\168 dist \230\160\188\239\188\140\230\146\158\231\137\134\229\176\177\229\129\156
local slides = {}
function Z.push(z, dx, dy, dist, sec)
    if z.pal then ES.pal.push(z, dx, dy, dist); return end
    local L = sqrt(dx * dx + dy * dy)
    if L < 0.01 then local a = rnd(0, 6.28); dx, dy, L = cos(a), sin(a), 1 end
    slides[#slides + 1] = { z = z, vx = dx / L * dist, vy = dy / L * dist, t = 0, sec = sec or 0.38, lv = floor(z:getZ()) }
end
local function runSlides()
    local n, j = #slides, 0
    for i = 1, n do
        local s = slides[i]
        s.t = s.t + DT
        local z = s.z
        local keep = s.t < s.sec
        if keep then
            local k = DT / s.sec * 2 * (1 - s.t / s.sec)
            local x, y = z:getX() + s.vx * k, z:getY() + s.vy * k
            local a, b = z:getCurrentSquare(), getCell():getGridSquare(floor(x), floor(y), s.lv)
            if not a or not b or a ~= b and (a:isBlockedTo(b) or not b:hasFloor() or b:isSolid() or b:isSolidTrans()) then keep = false
            else Z.put(z, x, y) end
        end
        if keep then j = j + 1; if j ~= i then slides[j] = s end end
    end
    for i = j + 1, n do slides[i] = nil end
end
-- \230\147\138\229\128\146\239\188\154src = \229\190\158\229\147\170\233\130\138\230\137\147\228\190\134\231\154\132\239\188\140up = \229\190\128\229\164\169\228\184\138\233\160\130\227\128\130\232\131\189\231\148\168\231\137\169\231\144\134\229\188\149\230\147\142\229\176\177\231\148\168\239\188\154\232\186\171\233\171\148\231\156\159\231\154\132\233\163\155\229\135\186\229\142\187\239\188\155\231\148\168\228\184\141\228\186\134\230\137\141\230\146\173\230\153\174\233\128\154\231\154\132\229\128\146\229\156\176\229\139\149\228\189\156
function Z.down(z, src, push, up)
    if z.man then z:knockDown(); if src and push then Z.push(z, z:getX() - src.x, z:getY() - src.y, push * 0.6) end return end
    if src and not z:isDead() and ES.phys and ES.phys.fling(z, src.x, src.y, push or 0.8, up) then return end
    if z:isDead() or z:isOnFloor() or z:isKnockedDown() then
        if push and src and not z:isDead() then Z.push(z, z:getX() - src.x, z:getY() - src.y, push * 0.6) end
        return
    end
    if src then
        local dx, dy = z:getX() - src.x, z:getY() - src.y
        local L = sqrt(dx * dx + dy * dy)
        if L > 0.01 then z:setHitDir(Vector2.new(dx / L, dy / L)) end
        if push then Z.push(z, dx, dy, push) end
    end
    z:knockDown(false)
end
function Z.stagger(z, src)
    if z.man or z:isOnFloor() or z:isDead() then return end
    if src then
        local dx, dy = z:getX() - src.x, z:getY() - src.y
        local L = sqrt(dx * dx + dy * dy)
        if L > 0.01 then z:setHitDir(Vector2.new(dx / L, dy / L)) end
    end
    z:setHitForce(1); z:setStaggerBack(true); z:reportEvent("wasHit")
end

-- ---------------- \229\130\183\229\174\179 ----------------
-- o\239\188\154src = { x, y } \229\190\158\229\147\170\230\137\147\228\190\134\239\188\155push \230\142\168\229\185\190\230\160\188\239\188\155down \230\147\138\229\128\146\239\188\155st \233\153\132\229\184\182\231\139\128\230\133\139\239\188\155c \230\149\184\229\173\151\233\161\143\232\137\178\239\188\155quiet \228\184\141\233\161\175\231\164\186\230\149\184\229\173\151\239\188\155dot \230\140\129\231\186\140\229\130\183\229\174\179\239\188\136\228\184\141\232\184\137\232\185\140\239\188\137
ES.skillDmg = 1                    -- \232\162\171\229\139\149\229\138\160\230\136\144\231\154\132\230\138\128\232\131\189\229\168\129\229\138\155
function Z.kill(z, o)
    if z:isDead() then return end
    if z.man then killMan(z); return end
    local p = ES.me()
    Z.free(z)
    if o and o.src then
        local dx, dy = z:getX() - o.src.x, z:getY() - o.src.y
        local L = sqrt(dx * dx + dy * dy)
        if L > 0.01 then z:setHitDir(Vector2.new(dx / L, dy / L)); z:setHitForce(o.push and 3 or 1.5) end
    end
    if z:getZ() ~= floor(z:getZ()) then z:setZ(floor(z:getZ())) end
    z:setAttackedBy(p)
    -- \229\177\141\233\171\148\228\185\159\230\140\137\231\137\169\231\144\134\233\163\155\229\135\186\229\142\187\239\188\136\233\128\153\230\162\157\232\183\175\233\129\138\230\136\178\232\135\170\229\183\177\230\156\131\229\138\160\230\147\138\230\174\186\230\149\184\239\188\137
    if o and o.src and (o.push or o.down) and ES.phys then ES.phys.fling(z, o.src.x, o.src.y, (o.push or 1) + 0.5, o.up, true) end
    if not z:isDead() then
        z:Kill(p)
        p:setZombieKills(p:getZombieKills() + 1)
    end
    if ES.onKill then ES.onKill(z, o or {}) end
end
function Z.hurt(z, dmg, o)
    if not z or z:isDead() then return false end
    o = o or {}
    if z.man then return hurtMan(z, dmg, o) end
    dmg = o.raw and dmg or dmg * ES.skillDmg * ES.conf().dmg
    local h = held[z]
    if h and h.world then                     -- \230\153\130\233\150\147\229\129\156\232\145\151\239\188\154\229\133\136\232\168\152\232\179\172
        h.pend = (h.pend or 0) + dmg / (o.raw and 1 or ES.skillDmg * ES.conf().dmg)
        h.pendO = o
        if not o.quiet then ES.fx.text(z:getX(), z:getY(), z:getZ(), tostring(floor(dmg * 100)), { 0.85, 0.85, 0.85 }) end
        return false
    end
    local s = Z.status[z]
    if s and s.mark then dmg = dmg * 1.5 end
    if not o.quiet then ES.fx.text(z:getX(), z:getY(), z:getZ(), tostring(max(1, floor(dmg * 100))), o.c or { 1, 0.92, 0.55 }, dmg >= 5) end
    local hp = z:getHealth() - dmg
    if hp <= 0 then Z.kill(z, o); return true end
    z:setHealth(hp)
    if not o.dot and not (h and h.k == 0) then
        if o.down then Z.down(z, o.src, o.push, o.up) elseif o.push then Z.stagger(z, o.src); if o.src then Z.push(z, z:getX() - o.src.x, z:getY() - o.src.y, o.push) end
        else Z.stagger(z, o.src) end
    end
    if o.st then Z.give(z, o.st, o.sec or 4, o.pow or 1) end
    return false
end
-- \230\137\147\229\156\168\229\174\131\232\186\171\228\184\138\231\154\132\229\138\155\233\129\147\228\185\159\230\156\131\230\137\147\229\163\158\230\151\129\233\130\138\231\154\132\233\150\128\231\170\151\227\128\129\229\174\182\229\133\183\239\188\136\231\162\142\229\161\138\231\160\184\228\186\186\227\128\129\230\140\129\231\186\140\229\130\183\229\174\179\228\184\141\231\174\151\239\188\140\228\184\141\231\132\182\230\178\146\229\174\140\230\178\146\228\186\134\239\188\137
do
    local hurt = Z.hurt
    function Z.hurt(z, dmg, o)
        if o and o.src and not o.dot and not o.env and dmg >= 0.8 and z and not z.man and ES.phys and ES.phys.nick then
            local x, y, lv = z:getX(), z:getY(), z:getZ()
            local r = hurt(z, dmg, o)
            ES.phys.nick(x, y, lv, min(dmg, 40) * ES.skillDmg)
            return r
        end
        return hurt(z, dmg, o)
    end
end

-- ---------------- \231\139\128\230\133\139 ----------------
-- burn \231\135\131\231\135\146 / poison \228\184\173\230\175\146 / bleed \230\181\129\232\161\128 / freeze \229\134\176\229\135\141 / slow \230\184\155\233\128\159 / stun \231\156\169\230\154\136 / root \231\186\143\228\189\143 / sleep \230\178\137\231\157\161 / fear \230\129\144\230\135\188 / mark \230\168\153\232\168\152 / charm \229\128\146\230\136\136 / shock \233\186\187\231\151\185
Z.status = {}
local ST = Z.status
Z.StName = { burn = _L("\231\135\131\231\135\146", 2671), poison = _L("\228\184\173\230\175\146", 241), bleed = _L("\230\181\129\232\161\128", 5916), freeze = _L("\229\134\176\229\135\141", 2672), slow = _L("\230\184\155\233\128\159", 2673), stun = _L("\231\156\169\230\154\136", 2674), root = _L("\231\186\143\228\189\143", 2675), sleep = _L("\230\178\137\231\157\161", 2676), fear = _L("\230\129\144\230\135\188", 2677), mark = _L("\230\168\153\232\168\152", 2678),
    charm = _L("\229\128\146\230\136\136", 2679), shock = _L("\233\186\187\231\151\185", 2680), push = _L("\230\147\138\233\128\128", 2681), down = _L("\230\147\138\229\128\146", 2682), chaos = _L("\233\154\168\230\169\159\231\139\128\230\133\139", 2683) }
local DOT = { burn = 0.42, poison = 0.34, bleed = 0.30 }
local ALL = { "burn", "poison", "freeze", "slow", "stun", "shock", "bleed" }
-- \232\145\151\231\129\171\227\128\129\229\135\141\228\189\143\227\128\129\232\167\184\233\155\187\227\128\129\228\184\173\230\175\146\239\188\154\230\178\191\232\145\151\232\186\171\233\171\148\231\154\132\232\188\170\229\187\147\231\153\188\229\133\137
local SKIN = { burn = { "fire", 0.62 }, freeze = { "ice", 0.9, solid = true, inn = 0.1, out = 0.2 }, shock = { "thunder", 0.8, inn = 0.03 }, poison = { "poison", 0.45 } }
local worn = {}                                   -- \230\174\173\229\177\141 -> \230\173\163\229\156\168\231\153\188\231\154\132\229\133\137
local function glow(z, st, sec)
    local k = SKIN[st]
    local fx = ES.fx
    if not k or not fx.skin then return end
    local q = worn[z]
    if q and q.st == st and q.t < q.life then q.life = max(q.life, q.t + sec); return end
    if fx.skinCount() > 26 then return end
    q = fx.skin(z, k[1], sec, k[2], k)
    if q then q.st = st; worn[z] = q end
end
function Z.give(z, st, sec, pow)
    if z:isDead() then return end
    if st == "chaos" then st = ALL[ZombRand(#ALL) + 1] end
    if st == "push" or st == "down" then Z.down(z, ES.me(), 1.5); return end
    local s = ST[z]
    if not s then s = {}; ST[z] = s end
    s[st] = { t = clock + sec, pow = pow or 1, next = clock + 0.3 }
    glow(z, st, min(sec, 12))
    if z.pal then ES.pal.mark(z, st, sec) end
    -- \231\135\131\231\135\146\231\148\168\232\135\170\229\183\177\231\154\132\231\129\171\231\132\176\239\188\140\228\184\141\231\162\176\233\129\138\230\136\178\231\154\132\231\156\159\231\129\171\239\188\154\231\156\159\231\129\171\230\156\131\233\160\134\232\145\151\229\177\141\233\171\148\229\146\140\232\141\137\229\156\176\228\184\128\232\183\175\231\135\146\229\136\176\230\136\191\229\173\144
    if st == "burn" then if ES.conf().realFire and not z:isOnFire() then z:SetOnFire() end
    elseif st == "freeze" then Z.hold(z, sec, 0); s.f = ZombRand(8)
    elseif st == "stun" or st == "sleep" or st == "root" then Z.hold(z, sec, 0)
    elseif st == "shock" then Z.hold(z, min(sec, 1.2), 0)
    elseif st == "slow" then Z.hold(z, sec, 1 - 0.55 * min(1.6, pow or 1)) end
end
-- \229\143\170\230\152\175\231\149\171\229\135\186\228\190\134\231\181\166\228\186\186\231\156\139\239\188\136\232\129\175\230\169\159\230\153\130\229\136\165\228\186\186\232\186\171\228\184\138\231\154\132\231\139\128\230\133\139\239\188\137\239\188\154\228\184\141\230\142\137\232\161\128\227\128\129\228\184\141\229\174\154\228\189\143
function Z.showSt(z, st, sec)
    if st == "fear" or st == "charm" or not Z.StName[st] then return end
    local s = ST[z]
    if not s then s = {}; ST[z] = s end
    s[st] = { t = clock + sec, pow = 1, next = 1e12 }
    if st == "freeze" then s.f = ZombRand(8) end
    glow(z, st, min(sec, 12))
end
local stNext = 0
local dead = {}
local function runStatus()
    if clock < stNext then return end
    stNext = clock + 0.12
    local n = 0
    local fx, S = ES.fx, ES.fx.S
    for z, s in pairs(ST) do
        local alive, any = not z:isDead(), false
        if alive then
            local x, y, lv = z:getX(), z:getY(), z:getZ()
            for st, o in pairs(s) do
                if type(o) == "table" then
                    if clock >= o.t then s[st] = nil
                    else
                        any = true
                        if DOT[st] and clock >= o.next and not stopAll then
                            o.next = o.next + 0.5
                            local c = st == "burn" and { 1, 0.55, 0.2 } or st == "poison" and { 0.55, 1, 0.3 } or { 1, 0.35, 0.35 }
                            if Z.hurt(z, DOT[st] * 0.5 * o.pow, { dot = true, c = c, kind = st }) then alive = false; break end
                        end
                    end
                end
            end
            if alive and any then                 -- \231\156\139\229\190\151\232\166\139\231\154\132\230\168\163\229\173\144
                if s.burn then fx.flame(x + rnd(-0.12, 0.12), y + rnd(-0.12, 0.12), lv, S.fire, rnd(75, 110), 0.42, rnd(10, 46)) end
                if s.poison then fx.bits(x, y, lv, S.poison, { n = 1, r = 0.2, sp = 0.2, vz = 50, g = 0, up = 70, size = 13, life = 0.7 }) end
                if s.slow and ZombRand(2) == 0 then fx.bits(x, y, lv, S.ice, { n = 1, r = 0.25, sp = 0.3, vz = 30, g = 40, up = 60, size = 12, life = 0.6 }) end
                if s.shock then fx.arc({ x = x - 0.3, y = y + 0.1, z = lv }, { x = x + 0.3, y = y - 0.1, z = lv }, S.thunder, 14, 0.12, rnd(20, 60), rnd(60, 110)) end
                if s.charm and ZombRand(2) == 0 then fx.bits(x, y, lv, S.mind, { n = 1, r = 0.1, sp = 0.2, vz = 40, g = 0, up = 128, size = 15, life = 0.7 }) end
                if s.bleed and ZombRand(3) == 0 then fx.bits(x, y, lv, S.blood, { n = 1, r = 0.1, sp = 0.4, vz = 20, g = 260, up = 80, size = 10, life = 0.6 }) end
            end
        end
        if not alive or not any then n = n + 1; dead[n] = z end
    end
    for i = 1, n do
        local z = dead[i]
        if worn[z] then ES.fx.unskin(worn[z], 0.3); worn[z] = nil end
        ES.forgetMind(z)
        ST[z] = nil; dead[i] = nil
    end
end
-- \230\129\144\230\135\188\239\188\154\232\131\140\232\145\151\228\189\160\232\183\145\239\188\155\229\128\146\230\136\136\239\188\154\229\142\187\229\146\172\230\156\128\232\191\145\231\154\132\229\144\140\233\161\158
-- \230\175\143\229\143\170\229\144\132\230\131\179\229\144\132\231\154\132\239\188\140\230\153\130\233\150\147\233\140\175\233\150\139\239\188\154\229\185\190\229\141\129\229\143\170\228\184\128\232\181\183\232\162\171\229\150\154\233\134\146\230\153\130\239\188\140\228\184\141\230\156\131\230\175\143\229\141\138\231\167\146\229\141\161\228\184\128\228\184\139
local think, prey = {}, {}
local function runMinds()
    if stopAll then return end
    local p = ES.me()
    for z, s in pairs(ST) do if (s.fear or s.charm) and clock >= (think[z] or 0) then
        think[z] = clock + 0.40 + ZombRandFloat(0, 0.25)
        if z.man then if s.fear or s.charm then Z.hold(z, 0.6, 0) end           -- \228\186\186\232\162\171\229\154\135\228\189\143\227\128\129\232\162\171\230\142\167\229\136\182\239\188\154\230\132\163\229\156\168\229\142\159\229\156\176
        elseif not z:isDead() and not Z.isHeld(z) then
            if s.fear then
                local dx, dy = z:getX() - p:getX(), z:getY() - p:getY()
                local L = max(0.1, sqrt(dx * dx + dy * dy))
                z:setTarget(nil)
                z:pathToLocationF(z:getX() + dx / L * 9, z:getY() + dy / L * 9, floor(z:getZ()))
            elseif s.charm then
                local x, y = z:getX(), z:getY()
                -- \229\133\136\231\155\175\228\189\143\228\184\138\228\184\128\229\128\139\231\155\174\230\168\153\239\188\140\230\173\187\228\186\134\230\136\150\232\128\133\232\183\145\233\129\160\228\186\134\230\137\141\233\135\141\230\150\176\230\137\190
                local best, q = nil, prey[z]
                if q and not q:isDead() and not (ST[q] and ST[q].charm) and q:getCurrentSquare() then
                    local qx, qy = q:getX(), q:getY()
                    local d = (qx - x) ^ 2 + (qy - y) ^ 2
                    if d < 100 then best = { z = q, x = qx, y = qy, d = d } end
                end
                if not best then
                    for _, o in ipairs(Z.near(x, y, z:getZ(), 9, 6)) do
                        if o.z ~= z and not (ST[o.z] and ST[o.z].charm) then best = o; break end
                    end
                    prey[z] = best and best.z or nil
                end
                z:setTarget(nil)
                if best then
                    if best.d < 2.2 then
                        ES.fx.slash(best.x, best.y, z:getZ(), atan2(best.y - y, best.x - x), 130, ES.fx.S.mind, { life = 0.2 })
                        Z.hurt(best.z, 0.7 * s.charm.pow, { src = { x = x, y = y } })
                    else z:pathToLocationF(best.x, best.y, floor(z:getZ())) end
                end
            end
        end
    end end
end
function ES.forgetMind(z) think[z], prey[z] = nil, nil end
-- \231\149\171\229\156\168\230\174\173\229\177\141\232\186\171\228\184\138\231\154\132\239\188\154\229\134\176\229\161\138\227\128\129\232\151\164\232\148\147\227\128\129\230\168\153\232\168\152\239\188\136\232\183\159\232\145\151\229\174\131\232\181\176\239\188\137
local function drawStatus()
    local fx = ES.fx
    local T, S = fx.T, fx.S
    for z, s in pairs(ST) do
        if s.freeze or s.root or s.mark or s.sleep or s.stun then
            local x, y, lv = z:getX(), z:getY(), z:getZ()
            local sx, sy = fx.at(x, y, lv, 0)
            if s.root then fx.spr(T.thorn, sx, sy + 8, 92, 118, 0, 0.45, 0.75, 0.30, 0.95, (s.rf or 4), 1) end
            if s.freeze then
                local a = min(1, (s.freeze.t - clock) * 2.5)
                fx.spr(T.crystal, sx - 10, sy + 10, 88, 128, 0, 0.72, 0.92, 1, 0.55 * a, s.f or 0, 1)
                fx.spr(T.crystal, sx + 14, sy + 13, 70, 88, 0, 0.72, 0.92, 1, 0.62 * a, ((s.f or 0) + 3) % 8, 1)
            end
        end
    end
end
local function drawStatusGlow()
    local fx = ES.fx
    local T = fx.T
    local t = fx.time()
    for z, s in pairs(ST) do
        if s.mark or s.sleep or s.stun or s.freeze then
            local sx, sy = fx.at(z:getX(), z:getY(), z:getZ(), 0)
            if s.freeze then fx.spr(T.glow, sx, sy - 50, 110, 150, 0, 0.4, 0.8, 1, 0.35) end
            if s.mark then fx.spr(T.glyph, sx, sy - 158, 34, 34, 0, 1, 0.25, 0.25, 0.75 + 0.25 * sin(t * 8), fx.Glyph.skull) end
            if s.stun then for i = 0, 2 do local a = t * 5 + i * 2.094; fx.spr(T.bits, sx + cos(a) * 24, sy - 140 + sin(a) * 8, 17, 17, 0, 1, 0.9, 0.4, 1, 11) end end
            if s.sleep then fx.spr(T.glyph, sx + 18, sy - 150 - (t * 14) % 14, 30, 30, 0, 0.8, 0.7, 1, 0.9, fx.Glyph.sleep) end
        end
    end
end

-- =====================================================================
-- \230\175\143\229\185\128
-- =====================================================================
local layer = nil
local function tick()
    local p = ES.me()
    if not p then return end
    local ms = getTimestampMs()
    DT = isGamePaused() and 0 or min(0.1, max(0, (ms - lastMs) / 1000)) * (getGameSpeed() > 1 and min(4, getGameSpeed()) or 1) * (ES.fx.ts or 1)          -- \230\133\162\229\139\149\228\189\156\230\153\130\230\138\128\232\131\189\228\185\159\232\183\159\232\145\151\230\133\162
    lastMs = ms
    if DT == 0 then
        for z, h in pairs(held) do if h.out then back(getCell():getObjectList(), z); h.out = false end end
        return
    end
    clock = clock + DT
    putBack()
    runTasks()
    runSlides()
    runStatus()
    runMinds()
    if ES.onTick then ES.onTick(p, DT, clock) end
    -- \231\139\128\230\133\139\231\154\132\230\168\163\229\173\144\231\149\171\229\156\168\231\137\185\230\149\136\229\177\164\232\163\161\239\188\154\229\143\170\232\166\129\230\156\137\229\184\182\231\139\128\230\133\139\231\154\132\230\174\173\229\177\141\229\176\177\230\142\155\232\145\151
    if (not layer or layer.dead) then
        local any = false
        for _ in pairs(ST) do any = true; break end
        if any then layer = ES.fx.add({ life = 5, w0 = drawStatus, w1 = drawStatusGlow }) end
    end
end
function ES.reset()
    for i = #tasks, 1, -1 do tasks[i] = nil end
    if ES.clockStop then ES.clockStop() end
    if ES.gray then ES.gray(false) end                 -- \230\153\130\229\129\156\227\128\129\230\133\162\230\148\190\228\184\173\233\128\148\232\162\171\230\184\133\230\142\137\230\153\130\239\188\140\231\149\171\233\157\162\228\185\159\232\166\129\232\174\138\229\155\158\229\189\169\232\137\178
    for i = #slides, 1, -1 do slides[i] = nil end
    local l = getCell() and getCell():getObjectList()
    for z, h in pairs(held) do if h.out and l then back(l, z) end end
    for z in pairs(ST) do dead[#dead + 1] = z end
    for i = #dead, 1, -1 do local z = dead[i]; if worn[z] then ES.fx.unskin(worn[z], 0.2); worn[z] = nil end; ES.forgetMind(z); ST[z] = nil; dead[i] = nil end
    local ks = {}
    for z in pairs(held) do ks[#ks + 1] = z end
    for _, z in ipairs(ks) do held[z] = nil end
    stopAll = false
    if ES.pal then ES.pal.reset() end
end
if ES.coreHooks then for ev, fn in pairs(ES.coreHooks) do Events[ev].Remove(fn) end end
ES.coreHooks = { OnTickEvenPaused = guard(_L("\229\174\154\230\160\188", 2684), takeOut), OnTick = guard(_L("\228\184\187\229\190\170\231\146\176", 2685), tick) }
for ev, fn in pairs(ES.coreHooks) do Events[ev].Add(fn) end
