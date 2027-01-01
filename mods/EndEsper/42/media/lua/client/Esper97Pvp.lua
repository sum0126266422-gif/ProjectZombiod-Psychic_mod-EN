-- =====================================================================
--  \232\182\133\232\131\189\229\138\155 \194\183 \232\129\175\230\169\159\230\153\130\231\154\132\229\133\182\228\187\150\231\142\169\229\174\182\239\188\154\230\138\128\232\131\189\230\137\147\229\190\151\229\136\176\228\187\150\229\128\145\239\188\140\230\153\130\233\150\147\229\129\156\230\173\162\230\153\130\228\187\150\229\128\145\228\185\159\229\139\149\228\184\141\228\186\134
--  \229\133\182\228\187\150\231\142\169\229\174\182\229\146\140\230\149\181\229\176\141\231\154\132\228\186\186\228\184\128\230\168\163\239\188\140\229\165\151\228\184\128\229\177\164\230\174\188\228\186\164\231\181\166\230\138\128\232\131\189\239\188\136\232\166\139 Esper02Core \231\154\132 Man\239\188\137\227\128\130\230\137\147\229\136\176\227\128\129\230\142\168\233\150\139\227\128\129\229\174\154\228\189\143\229\133\136\230\148\162\232\181\183\228\190\134\239\188\140\228\184\128\232\181\183\231\153\188\231\181\166\230\156\141\229\139\153\229\153\168\239\188\154
--  \232\161\128\231\148\177\230\156\141\229\139\153\229\153\168\230\137\163\239\188\155\229\128\146\229\156\176\227\128\129\229\190\140\233\128\128\227\128\129\229\139\149\228\184\141\228\186\134\239\188\140\231\148\177\230\140\168\230\137\147\231\154\132\233\130\163\229\128\139\228\186\186\232\135\170\229\183\177\231\154\132\233\155\187\232\133\166\228\190\134\229\129\154
--  \231\179\187\231\181\177\231\180\154\231\154\132\228\186\186\228\184\141\230\128\149\233\128\153\228\186\155\239\188\154\230\137\147\228\184\141\229\130\183\227\128\129\230\142\168\228\184\141\229\139\149\239\188\140\229\136\165\228\186\186\229\129\156\228\186\134\230\153\130\233\150\147\228\187\150\231\133\167\230\168\163\232\131\189\229\139\149
--  Project Zomboid B42
-- =====================================================================
local ES = Esper
if not ES or not ES.z then return end
local FX, Z = ES.fx, ES.z
local floor, max, min, sqrt = math.floor, math.max, math.min, math.sqrt
local now = getTimestampMs
local hold0, push0, free0 = Z.hold, Z.push, Z.free          -- Esper98Net \228\185\139\229\190\140\230\156\131\229\134\141\229\140\133\228\184\128\229\177\164\239\188\140\233\130\163\228\184\128\229\177\164\229\143\170\232\170\141\230\174\173\229\177\141
local FOREVER = 1000000
local P = {}
ES.pal = P

-- =====================================================================
-- \231\156\139\229\190\151\229\136\176\231\154\132\229\133\182\228\187\150\231\142\169\229\174\182
-- =====================================================================
local shells, list, listAt, own = {}, {}, -1, nil
function P.of(q)
    local id = q:getOnlineID()
    local m = shells[id]
    if not m or m.n ~= q then m = Z.shell(q); m.pal, m.id, m.off, m.no, m.noT, m.pend, m.pendO = true, id, 0, 0, 0, false, false; shells[id] = m end
    return m
end
-- \232\135\170\229\183\177\228\185\159\232\166\129\228\184\128\229\177\164\230\174\188\239\188\154\229\136\165\228\186\186\229\156\168\230\136\145\232\186\171\228\184\138\229\188\132\231\154\132\231\129\171\227\128\129\229\134\176\239\188\140\231\149\171\231\154\132\230\153\130\229\128\153\231\148\168
local function self()
    local p = ES.me()
    if not own or own.n ~= p then own = Z.shell(p) end
    return own
end
function P.all()
    local t = ES.clock()
    if t == listAt then return list end
    listAt = t
    for i = #list, 1, -1 do list[i] = nil end
    if not ES.mp then return list end
    local me, l = ES.me(), getOnlinePlayers()
    for i = 0, l:size() - 1 do
        local q = l:get(i)
        if q ~= me and not q:isDead() and q:getCurrentSquare() and not q:isInvisible() then list[#list + 1] = P.of(q) end
    end
    return list
end

-- =====================================================================
-- \230\137\147\229\136\165\228\186\186\239\188\154\230\175\143 0.06 \231\167\146\230\138\138\230\148\162\228\184\139\228\190\134\231\154\132\228\184\128\232\181\183\231\153\188\229\135\186\229\142\187
-- =====================================================================
local rec, some, outT, beat = {}, false, 0, 0
local function R(m) local r = rec[m.id]; if not r then r = { id = m.id }; rec[m.id] = r; some = true end return r end
local function word(m, s, c, big) local n = m.n; FX.text(n:getX(), n:getY(), n:getZ(), s, c, big) end
-- \230\156\141\229\139\153\229\153\168\229\137\155\232\170\170\233\129\142\228\187\150\229\133\141\231\150\171\239\188\140\230\136\150\232\128\133\233\128\153\232\163\161\228\184\141\230\186\150\230\137\147\228\186\186
local function safe(m)
    local t = now()
    if t < m.off then return true end
    if t >= m.no then return false end
    if t > m.noT then m.noT = t + 900; word(m, _L("\229\133\141\231\150\171", 2670), { 0.8, 0.8, 0.8 }) end
    return true
end
function P.hold(m, sec, k)
    if FX.R or safe(m) then return end
    local r = R(m)
    r.h, r.k = max(r.h or 0, min(sec, 30)), min(r.k or 1, k or 0)
end
function P.free(m) if not FX.R then local r = R(m); r.h, r.k, r.f = nil, nil, 1 end end
function P.down(m) if not FX.R and not safe(m) then R(m).dn = 1 end end
function P.push(m, dx, dy, dist)
    if FX.R or safe(m) then return end
    local L = sqrt(dx * dx + dy * dy)
    if L < 0.01 then dx, dy, L = 1, 0, 1 end
    local r = R(m)
    r.px, r.py = (r.px or 0) + dx / L * dist, (r.py or 0) + dy / L * dist
end
function P.put(m, x, y) if not FX.R and not safe(m) then local r = R(m); r.tx, r.ty = x, y end end
-- \232\186\171\228\184\138\231\154\132\231\129\171\227\128\129\229\134\176\227\128\129\230\175\146\239\188\154\229\145\138\232\168\180\230\151\129\233\130\138\231\154\132\228\186\186\228\185\159\231\149\171\229\135\186\228\190\134
function P.mark(m, st, sec) if FX.R or safe(m) then return end local r = R(m); r.s = r.s or {}; r.s[st] = max(r.s[st] or 0, sec) end
function P.hurt(m, dmg, o)
    local n = m.n
    if FX.R or n:isDead() then return false end
    dmg = o.raw and dmg or dmg * ES.skillDmg * ES.conf().dmg
    if safe(m) then return false end
    if Z.worldStopped() then                            -- \230\153\130\233\150\147\229\129\156\232\145\151\239\188\154\229\133\136\232\168\152\232\179\172\239\188\140\230\129\162\229\190\169\231\154\132\230\153\130\229\128\153\228\184\128\232\181\183\231\174\151\239\188\140\229\146\140\230\174\173\229\177\141\228\184\128\230\168\163
        m.pend, m.pendO = (m.pend or 0) + dmg, o
        if not o.quiet then word(m, tostring(max(1, floor(dmg * 100))), { 0.85, 0.85, 0.85 }) end
        return false
    end
    local r = R(m)
    r.d = (r.d or 0) + dmg
    if not o.quiet then word(m, tostring(max(1, floor(dmg * 100))), o.c or { 1, 0.92, 0.55 }, dmg >= 5) end
    if not o.dot then
        if o.down then P.down(m) end
        if o.push and o.src then P.push(m, n:getX() - o.src.x, n:getY() - o.src.y, o.push) end
    end
    if o.st then Z.give(m, o.st, o.sec or 4, o.pow or 1) end
    return false
end
-- \229\129\156\228\189\143\231\154\132\230\153\130\229\128\153\230\137\147\229\135\186\229\142\187\231\154\132\239\188\140\230\129\162\229\190\169\230\153\130\228\184\128\232\181\183\231\174\151
local function settle()
    for _, m in pairs(shells) do
        local d, o = m.pend, m.pendO
        m.pend, m.pendO = false, false
        if d and not m.n:isDead() then P.hurt(m, d, { raw = true, src = o.src, push = o.push, down = o.down, st = o.st, sec = o.sec, pow = o.pow, c = o.c }) end
    end
end
local function r2(v) return v and floor(v * 1000 + 0.5) / 1000 end
function P.flush()
    local t = now()
    if P.mine and t > beat then beat = t + 1000; ES.send("world", { on = true }) end          -- \229\160\177\229\185\179\229\174\137\239\188\154\230\136\145\233\130\132\229\129\156\232\145\151\230\153\130\233\150\147\227\128\130\230\150\183\228\186\134\231\183\154\239\188\140\230\156\141\229\139\153\229\153\168\229\185\190\231\167\146\229\190\140\230\156\131\230\148\190\233\150\139\229\164\167\229\174\182
    if not some or t - outT < 60 then return end
    outT, some = t, false
    local l = {}
    for _, r in pairs(rec) do r.d, r.h, r.k, r.px, r.py, r.tx, r.ty = r2(r.d), r2(r.h), r2(r.k), r2(r.px), r2(r.py), r2(r.tx), r2(r.ty); l[#l + 1] = r end
    rec = {}
    ES.send("pv", { l = l })
end

-- =====================================================================
-- \230\153\130\233\150\147\229\129\156\228\189\143\239\188\154\230\136\145\229\129\156\231\154\132
-- =====================================================================
local ice = nil                                         -- \229\136\165\228\186\186\229\129\156\231\154\132\239\188\154{ who, till, free, safe }
local free, anyone = {}, false                          -- \229\129\156\228\184\141\228\189\143\231\154\132\228\186\186\239\188\136\231\179\187\231\181\177\231\180\154\239\188\137\231\154\132\229\156\168\231\183\154\231\183\168\232\153\159\239\188\155anyone\239\188\154\230\156\141\228\184\187\233\151\156\230\142\137\228\186\134\227\128\140\230\138\128\232\131\189\229\176\141\229\133\182\228\187\150\231\142\169\229\174\182\230\156\137\230\149\136\227\128\141\239\188\140\232\170\176\233\131\189\229\129\156\228\184\141\228\189\143
function P.world(sec)
    if not ES.mp then return end
    P.mine, beat, anyone = true, now() + 1000, false
    ES.send("world", { on = true, sec = min(sec, FOREVER) })
end
function P.worldEnd()
    if P.mine then P.mine = false; ES.send("world", {}) end
    settle()
end
-- \228\184\150\231\149\140\229\129\156\232\145\151\231\154\132\230\153\130\229\128\153\233\130\132\232\131\189\229\139\149\231\154\132\231\142\169\229\174\182\239\188\154\229\129\156\230\153\130\233\150\147\231\154\132\228\186\186\227\128\129\231\179\187\231\181\177\231\180\154
function P.moves(m) return anyone or free[m.id] == true or ice ~= nil and ice.who == m.id end
local function setFree(l) free = {}; for _, id in pairs(l or {}) do free[id] = true end end

-- =====================================================================
-- \230\140\168\230\137\147\231\154\132\233\128\153\228\184\128\233\130\138
-- =====================================================================
local N = {}                                            -- \230\156\141\229\139\153\229\153\168\231\153\188\228\190\134\231\154\132\239\188\140Esper98Net \230\142\165\228\184\138
P.net = N
function P.immune() local a = ES.power(); return a ~= nil and a.t >= ES.SYS end
-- \231\143\190\229\156\168\229\139\149\228\184\141\228\186\134\239\188\154\228\187\128\233\186\188\233\131\189\230\148\190\228\184\141\229\135\186\228\190\134
function ES.stuck()
    if ice and not ice.safe then return true end
    local p = ES.me()
    local h = p and ES.held[p]
    return h ~= nil and h.k == 0
end
local fell, pull = -9, nil
function N.pv(a)
    local p = ES.me()
    if not p or p:isDead() then return end
    local x, y, z = p:getX(), p:getY(), p:getZ()
    local d = a.d or 0
    if d > 0 then
        FX.text(x, y, z, "-" .. max(1, floor(d + 0.5)), { 1, 0.28, 0.22 }, d >= 30)
        if d >= 4 then FX.flash({ 0.8, 0.05, 0.05 }, min(0.45, 0.12 + d / 150), 0.25); FX.shake(min(10, 2 + d / 10), 0.25); FX.sound("impact", x, y, z); if ES.phys then ES.phys.blood(x, y, z, min(6, 2 + d / 15)) end end
    end
    if a.f and not ice then free0(p) end
    if a.h then hold0(p, a.h, a.k or 0) end
    if p:getVehicle() then return end
    local t = ES.clock()
    if a.dn and t - fell > 2.5 and not p:isOnFloor() and not ES.stuck() then
        fell = t
        p:setBumpType("stagger"); p:setVariable("BumpDone", false); p:setVariable("BumpFall", true); p:setVariable("BumpFallType", ZombRand(2) == 0 and "pushedFront" or "pushedBehind")
    end
    if a.px then local L = sqrt(a.px ^ 2 + a.py ^ 2); if L > 0.1 then push0(p, a.px, a.py, min(6, L), 0.4) end end
    if a.tx then pull = { x = a.tx, y = a.ty, till = t + 0.4 } end
end
function N.pst(a)
    local q = getPlayerByOnlineID(a.who)
    if not q or not q:getCurrentSquare() or q:isDead() then return end
    local m = q == ES.me() and self() or P.of(q)
    for st, sec in pairs(a.s or {}) do Z.showSt(m, st, sec) end
end
function N.pvno(a)
    local m = shells[a.id]
    if not m then return end
    if a.off then m.off = now() + 5000 else m.no = now() + 4000; word(m, _L("\229\133\141\231\150\171", 2670), { 0.8, 0.8, 0.8 }); m.noT = now() + 900 end
end
function N.pvkill(a) ES.say(ES.me(), _L("\228\189\160\231\154\132\230\138\128\232\131\189\230\137\147\230\173\187\228\186\134 ", 3977) .. tostring(a.name), false) end

-- ---------------- \230\153\130\233\150\147\229\129\156\228\189\143\239\188\154\229\136\165\228\186\186\229\129\156\231\154\132 ----------------
local function thaw(quiet)
    local me = ice
    if not me then return end
    ice = nil
    me.out = me.t or 0
    Z.goWorld()
    local p = ES.me()
    if p then free0(p) end
    if me.car and me.car:getSquare() then me.car:setPhysicsActive(true) end
    if quiet then return end
    FX.sound("timego"); FX.flash({ 0.8, 1, 1 }, 0.3, 0.3); FX.shake(5, 0.3)
    if p then FX.ring(p:getX(), p:getY(), p:getZ(), 0.2, 12, 0.7, { 1, 1, 1 }, 1, 0.8) end
end
local function freeze(a)
    local p = ES.me()
    if P.mine then P.mine = false; if ES.paused then ES.bug.play() elseif Z.worldStopped() then Z.goWorld() end end
    local q = getPlayerByOnlineID(a.who)
    local me = { who = a.who, till = now() + 2600, safe = P.immune(), t = 0, tod = min(23.95, getGameTime():getTimeOfDay()) }
    ice = me
    Z.stopWorld(FOREVER, true)                          -- \230\173\184\230\136\145\233\128\153\232\135\186\233\155\187\232\133\166\231\174\151\231\154\132\230\174\173\229\177\141\228\185\159\229\129\156\228\189\143
    FX.sound("timestop"); FX.sound("deep"); FX.shake(6, 0.4)
    local at = q and q:getCurrentSquare() and q or p
    for i = 0, 2 do FX.ring(at:getX(), at:getY(), at:getZ(), 0.2, 18, 0.9 + i * 0.1, { 1, 1, 1 }, i % 2, 0.7) end
    FX.screen(FOREVER, function(S, _, t, scr)
        me.t = t
        local v = 1
        if me.out then v = max(0, 1 - (t - me.out) / 0.45); if v <= 0 then scr.dead = true; return end end
        local k = min(1, t / 0.5)
        k = k * (2 - k)
        S.gray, S.keep, S.gr, S.soft, S.vig = v, 0, 0.05 + k * 2.4, 0.12, 0.35 * v
    end)
    ES.clockwork({ at = at, sty = FX.S.time, stop = function() return ice ~= me end })
    local name = q and q:getUsername() or _L("\229\136\165\228\186\186", 3978)
    -- \228\184\128\231\155\180\229\175\171\232\145\151\230\152\175\232\170\176\229\129\156\231\154\132\239\188\140\228\184\141\231\132\182\230\156\131\228\187\165\231\130\186\233\129\138\230\136\178\229\141\161\228\189\143\228\186\134
    local s = me.safe and name .. _L(" \232\174\147\230\153\130\233\150\147\229\129\156\228\189\143\228\186\134", 3979) or _L("\230\153\130\233\150\147\229\129\156\230\173\162\239\188\154", 3980) .. name .. _L(" \232\174\147\230\153\130\233\150\147\229\129\156\228\189\143\228\186\134\239\188\140\230\129\162\229\190\169\228\187\165\229\137\141\228\189\160\229\139\149\228\184\141\228\186\134", 3981)
    FX.over(FOREVER, function(_, t, tm, W, H, o)
        if me.out then o.dead = true; return end
        local w = tm:MeasureStringX(UIFont.Large, s)
        local a = min(1, t / 0.4) * (0.78 + 0.22 * math.sin(t * 2.6))
        tm:DrawString(UIFont.Large, W / 2 - w / 2 + 1, H * 0.16 + 1, s, 0, 0, 0, 0.8 * a); tm:DrawString(UIFont.Large, W / 2 - w / 2, H * 0.16, s, 1, 1, 1, a)
    end)
    ES.say(p, me.safe and name .. _L(" \232\174\147\230\153\130\233\150\147\229\129\156\228\189\143\228\186\134\239\188\140\228\189\134\230\152\175\229\129\156\228\184\141\228\189\143\228\189\160", 3982) or name .. _L(" \232\174\147\230\153\130\233\150\147\229\129\156\228\189\143\228\186\134\239\188\140\228\189\160\229\139\149\228\184\141\228\186\134", 3983), me.safe)
end
function N.world(a)
    local p = ES.me()
    if not p then return end
    if a.deny then                                      -- \229\136\165\228\186\186\229\133\136\229\129\156\231\154\132\239\188\140\230\136\145\231\154\132\228\184\141\231\174\151
        P.mine = false
        if ES.paused then ES.bug.play() elseif Z.worldStopped() and not ice then Z.goWorld() end
        ES.say(p, _L("\229\136\165\228\186\186\229\183\178\231\182\147\232\174\147\230\153\130\233\150\147\229\129\156\228\189\143\228\186\134", 3984), false)
        return
    end
    setFree(a.free)
    if a.all then anyone = true; for _, m in pairs(shells) do free0(m.n) end end
    if a.mine then return end
    if not a.on then thaw(); return end
    if ice then ice.till, ice.who = now() + 2600, a.who else freeze(a) end
end

-- =====================================================================
-- \230\175\143\228\184\128\229\185\128
-- =====================================================================
local beatT, beatP = 0, nil
function P.tick(dt)
    local p = ES.me()
    if not p then return end
    if ice then
        if now() > ice.till then thaw()                 -- \229\129\156\230\153\130\233\150\147\231\154\132\228\186\186\230\142\137\231\183\154\228\186\134\227\128\129\230\156\141\229\139\153\229\153\168\230\178\146\230\156\137\229\134\141\229\160\177\229\185\179\229\174\137
        elseif not ice.safe and not p:isDead() then
            hold0(p, 0.5, 0)
            local v = p:getVehicle()
            if v and v:getDriver() == p then ice.car = v; if v:isPhysicsActive() then v:setPhysicsActive(false) end end
            getGameTime():setTimeOfDay(ice.tod)
        end
    end
    -- \229\174\140\229\133\168\228\184\141\229\139\149\231\154\132\230\153\130\229\128\153\239\188\140\233\129\138\230\136\178\228\185\159\228\184\141\229\134\141\229\144\145\230\156\141\229\139\153\229\153\168\229\160\177\229\145\138\230\136\145\231\154\132\228\189\141\231\189\174\239\188\15530 \231\167\146\230\178\146\230\156\137\229\160\177\229\145\138\229\176\177\232\168\152\228\184\128\230\172\161\228\189\156\229\188\138\239\188\140\229\155\155\230\172\161\229\176\177\232\184\162\229\135\186\229\142\187\227\128\130
    -- \230\137\128\228\187\165\230\175\143 5 \231\167\146\232\174\147\232\186\171\233\171\148\230\155\180\230\150\176\228\184\128\229\185\128\239\188\140\229\134\141\230\138\138\228\189\141\231\189\174\230\148\190\229\155\158\229\142\187
    if beatP then
        if sqrt((p:getX() - beatP.x) ^ 2 + (p:getY() - beatP.y) ^ 2) > 0.002 and not p:getVehicle() then ES.movePlayer(p, beatP.x, beatP.y) end
        beatP = nil
    end
    local h = ES.held[p]
    if h and h.k == 0 and not p:isDead() then
        if now() > beatT then beatT, h.acc, beatP = now() + 5000, 1, { x = p:getX(), y = p:getY() } end
    else beatT = now() + 5000 end
    if pull then
        if ES.clock() > pull.till or p:isDead() or p:getVehicle() then pull = nil
        else
            local x, y = p:getX(), p:getY()
            local dx, dy = pull.x - x, pull.y - y
            local L = sqrt(dx * dx + dy * dy)
            if L > 0.08 then
                local s = min(L, 12 * dt)
                local nx, ny = x + dx / L * s, y + dy / L * s
                local b = getCell():getGridSquare(floor(nx), floor(ny), floor(p:getZ()))
                if b and b:hasFloor() and not b:isSolid() and not Z.wall(x, y, nx, ny, p:getZ()) then ES.movePlayer(p, nx, ny) else pull = nil end
            end
        end
    end
    P.flush()
end
function P.reset()
    if P.mine then P.mine = false; ES.send("world", {}) end
    thaw(true)
    rec, some, pull, free = {}, false, nil, {}
    for _, m in pairs(shells) do m.pend, m.pendO = false, false end
end
