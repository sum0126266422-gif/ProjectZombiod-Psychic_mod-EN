-- =====================================================================
--  \232\182\133\232\131\189\229\138\155 \194\183 \232\129\175\230\169\159\239\188\154\230\138\138\229\136\165\228\186\186\230\148\190\231\154\132\230\138\128\232\131\189\229\156\168\228\189\160\233\128\153\233\130\138\230\188\148\229\135\186\228\190\134\239\188\140\230\138\138\230\137\147\229\136\176\227\128\140\230\173\184\229\136\165\228\186\186\231\174\151\227\128\141\231\154\132\230\174\173\229\177\141\232\189\137\228\186\164\229\135\186\229\142\187
--  Project Zomboid B42
-- =====================================================================
local ES = Esper
if not ES or not ES.kinds then return end
local FX, Z, PH, K = ES.fx, ES.z, ES.phys, ES.kinds
local floor, max, min, sqrt, atan2 = math.floor, math.max, math.min, math.sqrt, math.atan2
local rnd = FX.rnd

-- ---------------- \231\156\139\229\136\165\228\186\186\230\148\190\230\138\128\232\131\189\231\154\132\230\153\130\229\128\153\239\188\154\229\143\170\230\156\137\231\149\171\233\157\162\229\146\140\232\129\178\233\159\179\239\188\140\228\184\141\231\156\159\231\154\132\229\139\149\228\187\187\228\189\149\230\157\177\232\165\191 ----------------
local function mute(t, n, r) local f = t[n]; if f then t[n] = function(...) if FX.R then return r end return f(...) end end end
for _, n in ipairs({ "kill", "free", "put", "push", "down", "stagger", "give", "stopWorld", "goWorld", "setAlt" }) do mute(Z, n) end
for _, n in ipairs({ "movePlayer", "safeFor", "healPlayer", "healTeam", "addBuff", "say", "gray", "restoreBody", "refund", "release", "stopMove", "cureVirus", "backlash", "createThings", "playMove" }) do mute(ES, n) end
for _, n in ipairs({ "cars", "hitCar", "items", "toss", "blood", "nick", "carHurt" }) do mute(PH, n) end
mute(PH, "breakAt", 0); mute(PH, "blast", 0)
do local f = PH.loosen; PH.loosen = function(...) if FX.R then return {} end return f(...) end end
do local f = Z.hold; Z.hold = function(z, ...) if FX.R or ES.mp and z and not z.man and z ~= ES.me() and z:isRemoteZombie() then return {} end return f(z, ...) end end
for _, n in ipairs({ "slow", "shot", "kick", "impactFrame", "flash" }) do mute(FX, n) end

-- ---------------- \230\173\184\229\136\165\228\186\186\231\174\151\231\154\132\230\174\173\229\177\141\239\188\154\230\138\138\229\130\183\229\174\179\232\189\137\231\181\166\231\174\151\229\174\131\231\154\132\233\130\163\229\128\139\228\186\186 ----------------
local out, outT = {}, 0
local function far(z) return ES.mp and z and not z.man and z ~= ES.me() and z:isRemoteZombie() end          -- \232\135\170\229\183\177\228\185\159\230\156\131\232\162\171\229\136\165\228\186\186\230\142\168\233\150\139\227\128\129\229\174\154\228\189\143\239\188\140\232\181\176\231\154\132\230\152\175\229\144\140\228\184\128\229\165\151\229\135\189\230\149\184
local function relay(z, dmg, o)
    o = o or {}
    out[#out + 1] = { z:getOnlineID(), floor(dmg * 1000) / 1000, o.src and o.src.x or nil, o.src and o.src.y or nil, o.push, o.down and 1 or nil, o.st, o.sec }
end
do
    local h = Z.hurt
    function Z.hurt(z, dmg, o)
        if FX.R then return false end
        if ES.mp and far(z) then
            local d = o and o.raw and dmg or dmg * ES.skillDmg * ES.conf().dmg
            relay(z, d, o)
            if not (o and o.quiet) then FX.text(z:getX(), z:getY(), z:getZ(), tostring(max(1, floor(d * 100))), o and o.c or { 1, 0.92, 0.55 }, d >= 5) end
            return false
        end
        return h(z, dmg, o)
    end
    for _, n in ipairs({ "put", "push", "down", "stagger", "free" }) do local f = Z[n]; Z[n] = function(z, ...) if far(z) then return end return f(z, ...) end end
    local k = Z.kill
    function Z.kill(z, o) if far(z) then relay(z, 999, o); return end return k(z, o) end
    local g = Z.give
    function Z.give(z, st, sec, pow) if far(z) then relay(z, 0, { st = st, sec = sec }); return end return g(z, st, sec, pow) end
end
local ids, idsT = {}, -1
local function byId(id)
    local t = ES.clock()
    if t - idsT > 0.2 or t < idsT then idsT, ids = t, {}; local l = getCell():getZombieList(); for i = 0, l:size() - 1 do local z = l:get(i); ids[z:getOnlineID()] = z end end
    return ids[id]
end

-- ---------------- \230\148\190\230\138\128\232\131\189\239\188\154\229\145\138\232\168\180\229\136\165\228\186\186 ----------------
function ES.tellCast(s, c)
    if FX.R or not s.id then return end
    ES.send("cast", { id = s.id, x = c.x, y = c.y, z = c.z, tx = c.tx, ty = c.ty, dir = c.dir, d = c.dist, lv = c.lv, rg = c.rg, tm = c.tm })
end
local SK = {}
for _, a in ipairs(ES.powers) do for _, s in ipairs(a.act) do if s.id then SK[s.id] = s end end end
-- \231\149\171\233\157\162\232\183\159\232\145\151\228\186\186\232\183\145\231\154\132\229\185\190\231\168\174\228\184\141\233\129\169\229\144\136\229\156\168\229\136\165\228\186\186\233\130\163\233\130\138\233\135\141\230\188\148
local SKIP = { pause = true, timestop = true, bsod = true, popup = true, raise = true, saveload = true, dash = false }
local R = {}
function R.cast(a)
    local s, p = SK[a.id or ""], getPlayerByOnlineID(a.who)
    if not s or not p or SKIP[s.kind] or not p:getCurrentSquare() or ES.conf().noOthers then return end
    local S = FX.S
    local c = { s = s, p = p, S = S[s.sty] or S.force, w = 0, rg = a.rg or 1, tm = a.tm or 1, charge = 0, x = a.x, y = a.y, z = a.z, tx = a.tx, ty = a.ty, dir = a.dir, dist = a.d or 0, reach = 20, lv = a.lv or 4, auto = true }
    FX.R, FX.G = true, c.lv
    local ok, e = pcall(function()
        if c.lv > 4 then FX.circle(c.x, c.y, c.z, 1.55 + min(c.lv, 8) * 0.2, 1.1, c.S, { follow = p, spin = 1.5 }) end
        FX.sound(c.S.s[1], c.x, c.y, c.z)
        K[s.kind].cast(c)
    end)
    FX.R, FX.G = nil, nil
    if not ok then print(_L("[\232\182\133\232\131\189\229\138\155] \229\136\165\228\186\186\231\154\132\230\138\128\232\131\189 ", 3985) .. tostring(s.name) .. _L(" \229\135\186\233\140\175: ", 12) .. tostring(e)) end
end
function R.hurt(a)
    for _, q in pairs(a.l or {}) do
        local z = byId(q[1])
        if z and not z:isRemoteZombie() and not z:isDead() then
            if (q[2] or 0) > 0 then Z.hurt(z, q[2], { raw = true, quiet = true, src = q[3] and { x = q[3], y = q[4] } or nil, push = q[5], down = q[6] == 1, st = q[7], sec = q[8], env = true })
            elseif q[7] then Z.give(z, q[7], q[8] or 3, 1) end
        end
    end
end
-- \229\136\165\228\186\186\230\137\147\231\162\142\231\154\132\230\157\177\232\165\191\239\188\154\232\182\129\229\174\131\233\130\132\229\156\168\239\188\140\229\156\168\228\189\160\233\128\153\233\130\138\228\185\159\231\162\142\231\181\166\228\189\160\231\156\139
function R.shards(a)
    local n = 0
    for _, q in pairs(a.l or {}) do
        local sq = getCell():getGridSquare(q[1], q[2], q[3])
        local l = sq and sq:getObjects()
        for i = l and l:size() - 1 or -1, 0, -1 do
            local o = l:get(i)
            local e = PH.infoOf(o)
            if e and e.name == q[4] then
                n = n + 1
                if n <= 60 then for _, s in ipairs(e.side == "NW" and { "N", "W" } or { e.side or "" }) do PH.shatter(o, s ~= "" and s or nil, a.x, a.y, a.p or 8, e.mat, { size = n > 20 and 44 or nil }) end end
                break
            end
        end
    end
    if n > 0 then FX.sound(n > 6 and "crumble" or "impact", a.x, a.y, 0) end
end
function R.falls(a)
    for _, q in pairs(a.l or {}) do
        local sq = getCell():getGridSquare(q[1], q[2], q[3])
        local l = sq and sq:getObjects()
        for i = l and l:size() - 1 or -1, 0, -1 do
            local o = l:get(i)
            local e = PH.infoOf(o)
            if e and e.kind ~= "plant" and e.kind ~= "stairs" then PH.shatter(o, e.kind == "floor" and "F" or e.side ~= "NW" and e.side or "N", q[1], q[2], 0, e.kind == "floor" and "stone" or e.mat, { fall = true, sq = sq, size = 40 }) end
        end
    end
    ES.after(0.35, function() PH.floorGone() end)
end
function R.car(a)
    if a.k == 3 then
        FX.boom(a.x, a.y, a.z, 3.4, FX.S.fire, {}); FX.shake(8, 0.5); FX.sound("bigboom", a.x, a.y, a.z)
        local nt = 0
        ES.during(9, function(_, t) if t >= nt then nt = t + 0.14; FX.flame(a.x + rnd(-0.9, 0.9), a.y + rnd(-0.9, 0.9), a.z, FX.S.fire, rnd(90, 170) * (1 - t / 12), 0.5); FX.mist(a.x, a.y, a.z, { 0.10, 0.09, 0.09 }, rnd(180, 300), rnd(2, 3), 0.5, 80) end end)
        if a.by ~= false then for _, o in ipairs(Z.near(a.x, a.y, a.z, 3.6)) do Z.hurt(o.z, 2.6, { raw = true, src = { x = a.x, y = a.y }, push = 4, down = true, up = true, env = true, quiet = true }) end end
    else FX.sound(a.k == 1 and "crumble" or "impact", a.x, a.y, a.z); FX.sound("swords", a.x, a.y, a.z); FX.bits(a.x, a.y, a.z, FX.S.fire, { n = 14, r = 0.8, sp = 4, vz = 200, g = 500, up = 40, size = 9, life = 0.6 }) end
end
function R.wounded(a)
    local l = {}
    for _, s in pairs(a.names or {}) do l[#l + 1] = EndLang.plain(s):gsub("@(.-)@", function(k) return BodyPartType.getDisplayName(BodyPartType.FromString(k)) end) end
    if ES.onWounded then ES.onWounded(l, a.sev) end
end
function R.healed(a) local p = ES.me(); FX.text(p:getX(), p:getY(), p:getZ(), "+" .. floor(a.n or 0), { 0.4, 1, 0.5 }, true) end
function R.repaired(a) PH.mpBroken = 0; if (a.n or 0) > 0 then FX.sound("timego"); ES.say(ES.me(), _L("\228\191\174\229\190\169\228\186\134 ", 3986) .. a.n .. _L(" \228\187\182\230\157\177\232\165\191", 3987), true) else ES.say(ES.me(), _L("\233\153\132\232\191\145\230\178\146\230\156\137\232\166\129\228\191\174\231\154\132\230\157\177\232\165\191", 3988), false) end end
function R.fixed(a) ES.say(ES.me(), a.n > 0 and _L("\228\191\174\229\165\189\228\186\134 ", 215) .. a.n .. _L(" \228\187\182\232\163\157\229\130\153", 3989) or _L("\232\186\171\228\184\138\231\154\132\232\163\157\229\130\153\233\131\189\230\152\175\229\165\189\231\154\132", 3990), a.n > 0) end
function R.hello(a) ES.srvOk = true end
-- \230\156\141\228\184\187\233\128\129\228\190\134\231\154\132\229\141\183\232\187\184\227\128\129\232\151\165\229\138\145
function R.gift(a)
    local s = getItemNameFromFullType(tostring(a.id))
    FX.sound("pick")
    ES.say(ES.me(), (a.n or 1) > 1 and _L("\230\156\141\228\184\187\231\181\166\228\186\134\228\189\160 ", 5941) .. a.n .. _L(" \230\168\163\230\157\177\232\165\191\239\188\140\230\137\147\233\150\139\232\131\140\229\140\133\231\156\139\231\156\139", 5942) or tostring(a.id):find("Scroll", 1, true) and _L("\230\156\141\228\184\187\231\181\166\228\186\134\228\189\160", 5943) .. s .. _L("\239\188\140\229\156\168\232\131\140\229\140\133\232\163\161\229\143\179\233\141\181\233\150\177\232\174\128", 5944) or _L("\230\156\141\228\184\187\231\181\166\228\186\134\228\189\160", 5943) .. s .. _L("\239\188\140\229\156\168\232\131\140\229\140\133\232\163\161\229\143\179\233\141\181\229\150\157\228\184\139", 5945), true)
end
function R.gave(a) ES.say(ES.me(), (a.n or 0) > 0 and _L("\229\183\178\231\182\147\230\148\190\233\128\178 ", 5946) .. (a.who > 1 and a.who .. _L(" \229\128\139\228\186\186", 2000) or tostring(a.name)) .. _L(" \231\154\132\232\131\140\229\140\133", 2060) or _L("\230\178\146\230\156\137\230\148\190\233\128\178\229\142\187\239\188\154\233\130\163\229\128\139\228\186\186\228\184\141\229\156\168\231\183\154\239\188\140\230\136\150\232\128\133\229\183\178\231\182\147\230\173\187\228\186\134", 5947), (a.n or 0) > 0) end
if ES.netHook then Events.OnServerCommand.Remove(ES.netHook) end
ES.netHook = function(m, cmd, a)
    if m ~= "Esper" then return end
    local fn = R[cmd]
    if fn then local ok, e = pcall(fn, a or {}); if not ok then print(_L("[\232\182\133\232\131\189\229\138\155] \232\129\175\230\169\159 ", 3991) .. tostring(cmd) .. _L(" \229\135\186\233\140\175: ", 12) .. tostring(e)) end end
end
Events.OnServerCommand.Add(ES.netHook)
ES.netIn = R
for k, f in pairs(ES.pal.net) do R[k] = f end                     -- \230\137\147\229\136\176\230\136\145\227\128\129\229\174\154\228\189\143\230\136\145\227\128\129\230\153\130\233\150\147\229\129\156\228\189\143\239\188\136Esper97Pvp\239\188\137
-- \230\175\143 0.06 \231\167\146\230\138\138\230\148\162\228\184\139\228\190\134\231\154\132\229\130\183\229\174\179\228\184\128\232\181\183\231\153\188\229\135\186\229\142\187
local tick0 = ES.netTick
function ES.netTick()
    tick0()
    ES.pal.tick(ES.dt())
    local t = getTimestampMs()
    if #out > 0 and t - outT > 60 then
        outT = t
        local l = {}
        for i = 1, min(40, #out) do l[i] = out[i] end
        local rest = {}
        for i = 41, #out do rest[#rest + 1] = out[i] end
        out = rest
        ES.send("hurt", { l = l })
    end
end
