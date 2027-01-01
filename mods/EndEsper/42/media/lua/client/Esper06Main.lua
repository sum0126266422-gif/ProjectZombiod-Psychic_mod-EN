-- =====================================================================
--  \232\182\133\232\131\189\229\138\155 \194\183 \228\184\187\230\142\167\239\188\154\231\143\190\229\156\168\230\152\175\228\187\128\233\186\188\232\131\189\229\138\155\227\128\129\230\140\137\233\141\181\230\148\190\230\138\128\232\131\189\227\128\129\229\134\183\229\141\187\227\128\129\229\141\135\231\180\154
--  Project Zomboid B42 -- \229\150\174\230\169\159\227\128\129\232\129\175\230\169\159\233\131\189\232\131\189\231\148\168
-- =====================================================================
local ES = Esper
if not ES or not ES.powers then return end
local FX, Z, SK, BY = ES.fx, ES.z, ES.skills, ES.byId
local S = FX.S
local floor, max, min = math.floor, math.max, math.min
local function N(v) v = floor(v * 10 + 0.5) / 10; return tostring(v) end

-- =====================================================================
-- \231\149\182\229\137\141\232\131\189\229\138\155
-- =====================================================================
function ES.power(p)
    p = p or ES.me()
    if not p then return nil end
    local d = ES.data(p)
    return BY[d.id or ""], d.sub or 2, d
end
function ES.hasPower() return ES.power() ~= nil end
-- \231\179\187\231\181\177\231\180\154\232\131\189\233\129\184\231\154\132\229\133\168\233\131\168\228\184\187\229\139\149\230\138\128\232\131\189\239\188\140\230\140\137\231\173\137\231\180\154\229\190\158\233\171\152\229\136\176\228\189\142
local all = {}
for t = ES.SYS, 1, -1 do for _, a in ipairs(ES.powers) do if a.t == t then for _, s in ipairs(a.act) do all[#all + 1] = { s = s, a = a } end end end end
ES.allSkills = all
-- \231\172\172 i \230\160\188\230\148\190\231\154\132\230\152\175\229\147\170\229\128\139\230\138\128\232\131\189\239\188\155\230\178\146\230\156\137\230\136\150\233\130\132\230\178\146\232\167\163\233\142\150\232\191\148\229\155\158 nil
function ES.slotSkill(i, a, sub, d)
    if not a then a, sub, d = ES.power() end
    if not a then return nil end
    if i > (ES.slots(a.t, sub)) then return nil end
    if a.t == ES.SYS then return SK[d.slots and d.slots[i] or ""] or a.act[i] end
    return a.act[i]
end
function ES.setSlot(i, id)
    local a, sub, d = ES.power()
    if not a or a.t ~= ES.SYS then return end
    local t = {}
    for k = 1, 8 do local s = ES.slotSkill(k, a, sub, d); t[k] = s and s.id end
    t[i] = id
    d.slots = t
end
-- \231\179\187\231\181\177\231\180\154\229\128\159\231\148\168\228\189\142\231\180\154\230\138\128\232\131\189\230\153\130\239\188\140\229\168\129\229\138\155\230\140\137\229\183\174\229\185\190\231\180\154\232\163\156\228\184\138\229\142\187
local LIFT = { 1, 1, 12, 8, 5.5, 4, 2.6, 2.2, 1.9, 1.6, 1 }
function ES.powerOf(s, a, sub) return ES.SubPower[sub] * (a.t == ES.SYS and LIFT[s.t or ES.SYS] or 1) end

-- \232\162\171\229\139\149\239\188\154\231\153\187\232\168\152\233\128\178\229\177\172\230\128\167\229\140\175\231\184\189
ES.sources.power = function(add)
    local a, sub = ES.power()
    if not a then return end
    local _, np = ES.slots(a.t, sub)
    if a.t >= 6 then add({ nodrag = true }, 1) end                 -- A \231\180\154\228\187\165\228\184\138\231\154\132\232\186\171\233\171\148\239\188\140\229\185\190\233\154\187\230\174\173\229\177\141\230\139\150\228\184\141\229\128\146
    for i, q in ipairs(a.pas) do if i <= np and (not q.sw or ES.switch(q.sw, q.on)) then add(q.s, ES.SubPower[sub], q.proc, q.id) end end
end
-- \231\179\187\231\181\177\231\180\154\231\154\132 BUG \233\150\139\233\151\156\239\188\154\230\178\146\229\139\149\233\129\142\229\176\177\230\140\137\233\187\152\232\170\141\239\188\136on = false \231\154\132\233\187\152\232\170\141\233\151\156\239\188\137
function ES.switch(k, on)
    local d = ES.data(ES.me())
    local v = d.sw and d.sw[k]
    if v == nil then return on ~= false end
    return v
end
function ES.flip(k, on)
    local d = ES.data(ES.me())
    local v = not ES.switch(k, on)
    d.sw = d.sw or {}
    d.sw[k] = v
    ES.recalc()
    return v
end
-- \229\133\171\230\160\188\230\138\128\232\131\189\229\136\134\229\133\169\233\160\129\239\188\140\228\184\128\233\160\129\229\155\155\230\160\188
ES.page = 0
function ES.pages(a) a = a or ES.power(); return a and a.t == ES.SYS and 2 or 1 end
function ES.turnPage() if ES.pages() > 1 then ES.page = 1 - ES.page; FX.sound("pick") end end
-- \233\128\153\229\128\139\230\138\128\232\131\189\231\143\190\229\156\168\230\152\175\228\184\141\230\152\175\227\128\140\233\150\139\232\145\151\227\128\141\231\154\132\239\188\136\230\154\171\229\129\156\228\184\173\227\128\129\230\156\137\229\173\152\230\170\148\239\188\137\239\188\154\230\138\128\232\131\189\230\172\132\228\184\138\228\186\174\232\181\183\228\190\134
function ES.isOn(s)
    if s.kind == "pause" then return ES.paused ~= nil end
    if s.kind == "saveload" then local p = ES.me(); return p and ES.data(p).save ~= nil end
    return false
end

-- =====================================================================
-- \229\134\183\229\141\187
-- =====================================================================
local cool = {}
ES.cool = cool
local XCOOL = { 0.5, 0.25, 0 }
-- \233\128\153\229\128\139\230\138\128\232\131\189\231\143\190\229\156\168\231\154\132\229\134\183\229\141\187\230\152\175\229\164\154\229\176\145\231\167\146\239\188\136\229\176\143\231\180\154\227\128\129\232\162\171\229\139\149\227\128\129\232\168\173\231\189\174\233\131\189\231\174\151\233\128\178\229\142\187\239\188\137
function ES.cdOf(s, a, sub)
    local g = ES.conf()
    if ES.sum.nocd or g.nocd then return 0 end
    return s.cd * (a.t == ES.SYS and XCOOL[sub] or ES.SubCool[sub]) * (1 - (ES.sum.cdr or 0)) * g.cool
end
-- \233\130\132\229\137\169\229\185\190\231\167\146\227\128\129\231\184\189\229\133\177\229\185\190\231\167\146
function ES.coolLeft(id)
    local c = cool[id]
    if not c then return 0, 1 end
    local left = c.t0 + c.dur - ES.clock()
    if left <= 0 then cool[id] = nil; return 0, 1 end
    return left, c.dur
end
function ES.refund(id) cool[id] = nil end
function ES.resetCool() for k in pairs(cool) do cool[k] = nil end end
-- \228\191\174\229\165\189\232\162\171\230\138\128\232\131\189\230\137\147\231\162\142\231\154\132\231\137\134\227\128\129\233\150\128\227\128\129\231\170\151\227\128\129\229\174\182\229\133\183
function ES.repair()
    local p = ES.me()
    if not p then return end
    if ES.mp then ES.phys.repair(); return 0 end                       -- \230\156\141\229\139\153\229\153\168\228\191\174\229\165\189\228\187\165\229\190\140\230\156\131\232\170\170\228\191\174\228\186\134\229\185\190\228\187\182
    local n, far = ES.phys.repair()
    if n > 0 then
        FX.circle(p:getX(), p:getY(), p:getZ(), 3, 1.8, S.time, { spin = -4 })
        ES.say(p, _L("\228\191\174\229\165\189 ", 3375) .. n .. _L(" \228\187\182\232\162\171\230\137\147\231\162\142\231\154\132\230\157\177\232\165\191", 3376) .. (far > 0 and _L("\239\188\140\233\130\132\230\156\137 ", 1522) .. far .. _L(" \228\187\182\233\155\162\229\190\151\229\164\170\233\129\160\239\188\140\232\181\176\232\191\145\229\134\141\228\191\174", 3377) or ""), true)
    else ES.say(p, far > 0 and _L("\230\137\147\231\162\142\231\154\132\230\157\177\232\165\191\233\155\162\229\190\151\229\164\170\233\129\160\239\188\140\232\181\176\232\191\145\229\134\141\228\191\174", 3378) or _L("\230\178\146\230\156\137\232\162\171\230\138\128\232\131\189\230\137\147\231\162\142\231\154\132\230\157\177\232\165\191", 3379), false) end
    return n
end

-- =====================================================================
-- \230\148\190\230\138\128\232\131\189
-- =====================================================================
local QUIET = { buff = true, heal = true, shield = true, blink = true, create = true, mind = true, rewind = true, timestop = true, slow = true, clone = true, dice = true, pause = true, delall = true, dupe = true, saveload = true, daynight = true, halt = true, missing = true, clip = true, format = true, kick = true }
-- o\239\188\154\232\147\132\229\138\155\230\148\190\229\135\186\228\190\134\231\154\132\230\153\130\229\128\153 { held = true, charge = 0\239\189\1581 }
function ES.castSlot(i, o)
    local p = ES.me()
    if not p or p:isDead() or p:isAsleep() or isGamePaused() then return false end
    local a, sub, d = ES.power(p)
    if not a then return false end
    local s = ES.slotSkill(i, a, sub, d)
    if not s then
        local q = a.act[i]
        ES.say(p, q and _L("\227\128\140", 53) .. q.name .. _L("\227\128\141\229\141\135\229\136\176 ", 3380) .. ES.rankShort(a.t, 3) .. _L(" \230\137\141\232\167\163\233\142\150", 3381) or _L("\233\128\153\228\184\128\230\160\188\230\178\146\230\156\137\230\138\128\232\131\189", 3382), false)
        return false
    end
    local left = ES.coolLeft(s.id)
    if left > 0 then ES.say(p, s.name .. _L(" \229\134\183\229\141\187\228\184\173\239\188\140\233\130\132\232\166\129 ", 3383) .. N(left) .. _L(" \231\167\146", 2757), false); FX.sound("pick"); return false end
    local w = ES.powerOf(s, a, sub)
    if ES.castDef(s, p, w, o) == false then return false end
    -- \230\178\146\230\156\137\229\134\183\229\141\187\230\153\130\228\185\159\233\154\148 0.35 \231\167\146\239\188\140\230\140\137\228\189\143\228\184\141\230\148\190\230\137\141\228\184\141\230\156\131\230\138\138\233\129\138\230\136\178\229\141\161\230\173\187
    cool[s.id] = { t0 = ES.clock(), dur = max(0.35, ES.cdOf(s, a, sub)) }
    -- \229\139\149\233\157\156\229\164\167\231\154\132\230\138\128\232\131\189\230\156\131\229\188\149\228\190\134\230\174\173\229\177\141
    if not QUIET[s.kind] and ES.conf().loud then
        local r = floor((14 + (s.t or 4) * 3) * (1 - (ES.sum.noise or 0)))
        addSound(p, floor(p:getX()), floor(p:getY()), floor(p:getZ()), r, r)
    end
    ES.lastCast = { id = s.id, t = ES.clock() }
    return true
end

-- =====================================================================
-- \231\141\178\229\190\151\227\128\129\230\148\185\232\174\138\232\131\189\229\138\155
-- =====================================================================
local function awaken(p, a, sub)
    local sty = S[a.sty] or S.force
    local x, y, z, t = p:getX(), p:getY(), p:getZ(), a.t
    FX.sound("rankup"); FX.sound("cast")
    if t >= 7 then FX.sound("deep") end
    FX.circle(x, y, z, 1.8 + t * 0.32, 2.6, sty, { follow = p, spin = 1.2 })
    if t >= 5 then FX.circle(x, y, z, 2.6 + t * 0.4, 2.6, sty, { follow = p, spin = -0.6, inner = false, f = 15 }) end
    FX.skin(p, sty, 3.4, 0.7 + t * 0.03, { inn = 0.2, out = 1.2 }); FX.push(p, 1.05 + t * 0.010, 1.6, 0.25, 0.9); FX.tint(sty, 1.5, 0.75); if t >= 6 then FX.dof(p, 1.6, 0.55, 0.18, 0.3, 0.8); FX.streak(1.0, 0.35 + t * 0.05, 0.04, 0.8); FX.rays(p, 1.3, 0.3 + t * 0.05, 0.05, 1.0) end
    FX.aura(p, 2.4, sty, { h = 230 + t * 16, a = 0.5 }); FX.pillar(x, y, z, 60 + t * 12, 500 + t * 110, 1.5, sty, { follow = p })
    for i = 0, 2 do ES.after(i * 0.18, function() FX.ring(x, y, z, 0.2, 3 + t * 0.6, 0.8, i == 1 and sty.k or sty.c, i == 1 and 0 or 2, 0.9) end) end
    FX.bits(x, y, z, sty, { n = 14 + t * 2, sp = 1.4, vz = 230, g = 120, up = 20, size = 20, life = 1.6 })
    FX.shake(2 + t, 0.5); FX.light(x, y, z, sty.c, 5 + t, 1)
    if t >= 7 then FX.flash(sty.k, 0.35, 0.5) end
    FX.text(x, y, z, ES.rankShort(t, sub) .. " \194\183 " .. a.name, ES.Tiers[t].c, true)
end
ES.awaken = awaken
-- id = nil \229\176\177\230\152\175\232\174\138\229\155\158\230\153\174\233\128\154\228\186\186
function ES.setPower(p, id, sub, quiet)
    local d = ES.data(p)
    local a = BY[id or ""]
    local same = a and d.id == id
    d.id, d.sub = a and id or nil, a and max(1, min(3, sub or 2)) or 2
    if not same then d.xp, d.slots = 0, nil; ES.resetCool() end
    ES.recalc()
    if not a then ES.say(p, _L("\228\189\160\231\143\190\229\156\168\230\152\175\230\153\174\233\128\154\228\186\186", 3384)); return end
    if not quiet then
        awaken(p, a, d.sub)
        ES.say(p, _L("\232\166\186\233\134\146\239\188\154", 3385) .. ES.rankName(a.t, d.sub) .. _L("\227\128\140", 5907) .. a.name .. _L("\227\128\141", 919))
    end
end

-- =====================================================================
-- \229\141\135\231\180\154\239\188\154\230\174\186\230\174\173\229\177\141\230\148\162\231\182\147\233\169\151\239\188\140- -> \230\153\174\233\128\154 -> +
-- =====================================================================
local NEED = { 20, 35, 60, 90, 130, 180, 260, 310, 360, 420, 800 }
function ES.needXp(t, sub) return sub < 3 and floor(NEED[t] * (sub == 1 and 1 or 1.8)) or nil end
function ES.onKillXp()
    local p = ES.me()
    local a, sub, d = ES.power(p)
    if not a or not ES.conf().growth then return end
    d.kills = (d.kills or 0) + 1
    local need = ES.needXp(a.t, sub)
    if not need then return end
    d.xp = (d.xp or 0) + 1
    if d.xp >= need then
        local n0 = ES.slots(a.t, sub)
        d.xp, d.sub = 0, sub + 1
        ES.recalc()
        awaken(p, a, d.sub)
        local n1 = ES.slots(a.t, d.sub)
        ES.say(p, _L("\232\131\189\229\138\155\230\143\144\229\141\135\239\188\154", 3386) .. ES.rankShort(a.t, sub) .. " -> " .. ES.rankShort(a.t, d.sub) .. (n1 > n0 and _L("\239\188\140\232\167\163\233\142\150\230\150\176\230\138\128\232\131\189\227\128\140", 3387) .. a.act[n1].name .. _L("\227\128\141", 919) or _L("\239\188\140\229\168\129\229\138\155\229\146\140\229\134\183\229\141\187\233\131\189\232\174\138\229\165\189\228\186\134", 3388)))
    end
end

-- =====================================================================
-- \230\140\137\233\141\181
-- =====================================================================
local function onKey(key)
    local p = ES.me()
    if not p then return end
    if ES.waitKey then ES.waitKey(key); return end
    if not ES.hasPower() then return end
    local ks = ES.conf().keys
    if key == ES.pageKey() and ES.pages() > 1 then ES.turnPage(); return end
    if ES.keysOn then return end                                     -- \230\138\128\232\131\189\233\141\181\233\149\183\230\140\137\230\137\141\230\148\190\230\138\128\232\131\189\239\188\154\229\156\168 Esper08Hold \232\163\161\232\153\149\231\144\134
    for i = 1, 4 do
        if key == ks[i] then
            -- \229\157\144\229\156\168\232\187\138\232\163\161\230\153\130 Z \230\152\175\230\143\155\229\186\167\228\189\141\239\188\140\232\174\147\231\181\166\233\129\138\230\136\178
            if not (p:getVehicle() and getCore():isKey("VehicleSwitchSeat", key)) then ES.castSlot(ES.pages() > 1 and ES.page * 4 + i or i) end
            return
        end
    end
end
-- \230\168\153\233\187\158\233\141\181\231\154\132\232\139\177\230\150\135\229\144\141\229\143\136\233\149\183\229\143\136\233\155\163\232\170\141\239\188\140\231\155\180\230\142\165\229\175\171\231\172\166\232\153\159
local SYM = { [12] = "-", [13] = "=", [26] = "[", [27] = "]", [39] = ";", [40] = "'", [41] = "`", [43] = "\\", [51] = ",", [52] = ".", [53] = "/", [58] = "CapsLock" }
function ES.keyLabel(k) return k and k > 0 and (SYM[k] or getKeyName(k)) or _L("\231\132\161", 3389) end
function ES.keyName(i) return ES.keyLabel(ES.conf().keys[i]) end
-- \233\150\139\231\170\151\229\143\163\231\154\132\233\141\181\233\187\152\232\170\141\230\152\175\229\136\134\232\153\159\239\188\136L \229\143\179\233\130\138\239\188\137\239\188\154\233\129\138\230\136\178\232\135\170\229\183\177\230\178\146\230\156\137\231\148\168\229\174\131\227\128\130K \228\184\141\232\161\140\239\188\140\233\130\163\230\152\175\233\129\138\230\136\178\233\161\175\231\164\186\229\185\128\230\149\184\231\154\132\233\141\181
function ES.winKey() return ES.conf().winKey or 39 end
-- \230\143\155\233\160\129\233\141\181\239\188\154\229\164\167\229\175\171\233\142\150\229\174\154\239\188\136\231\179\187\231\181\177\231\180\154\230\156\137\229\133\171\229\128\139\230\138\128\232\131\189\239\188\140\229\155\155\229\128\139\228\184\128\233\160\129\239\188\137
function ES.pageKey() return ES.conf().pageKey or 58 end
function ES.winKeyName() return ES.keyLabel(ES.winKey()) end

-- =====================================================================
-- \233\128\178\233\129\138\230\136\178\227\128\129\229\135\186\233\129\138\230\136\178
-- =====================================================================
local tick0 = ES.bodyTick

ES.mainTick = function(p, dt, t)
    tick0(p, dt, t)
    if ES.mp then ES.netTick() end
    ES.senseTick()
    ES.moveTick(dt)
    -- \230\150\176\232\167\146\232\137\178\231\171\153\231\169\169\228\186\134\229\134\141\232\166\186\233\134\146\239\188\136\233\129\184\232\131\189\229\138\155\233\160\129\233\157\162\233\129\184\231\154\132\239\188\140\230\136\150\232\128\133\229\190\158\228\184\138\228\184\128\229\128\139\232\167\146\232\137\178\231\185\188\230\137\191\231\154\132\239\188\137
    local q = ES.newPick
    if q and t > 1.2 then
        ES.newPick = nil
        local d = ES.data(p)
        if q.id then ES.setPower(p, q.id, q.sub); d.xp, d.slots, d.kills, d.sw = q.xp or 0, q.slots, q.kills or 0, q.sw end
        if q.pot and not d.pot then if (q.v or 1) < 2 then ES.upgradePots(q.pot) end; d.pot, d.potw = q.pot, q.potw; if ES.potion then ES.potion.dirty(); ES.recalc() end end
        if q.cust and not d.cust then d.cust = q.cust end
    end
    if ES.onWeaponTick then ES.onWeaponTick(p, dt, t) end
    -- \231\172\172\228\184\128\230\172\161\229\184\182\232\145\151\233\128\153\229\128\139\230\168\161\231\181\132\233\128\178\233\128\153\229\128\139\229\173\152\230\170\148\239\188\140\233\130\132\230\178\146\230\156\137\232\131\189\229\138\155\239\188\154\229\145\138\232\168\180\228\187\150\229\190\158\229\147\170\232\163\161\233\150\139\229\167\139
    if t > 6 and not ES.hinted then
        ES.hinted = true
        -- \233\130\132\229\156\168\231\148\168\232\136\138\231\137\136\233\129\138\230\136\178\239\188\13642.23 \230\137\141\230\156\137\233\128\153\229\128\139\229\135\189\230\149\184\239\188\137
        if not getModStorage then ES.say(p, _L("\233\128\153\228\184\128\231\137\136\230\168\161\231\181\132\233\129\169\229\144\136\233\129\138\230\136\178 42.23\227\128\130\228\189\160\233\150\139\231\154\132\230\152\175\232\136\138\231\137\136\233\129\138\230\136\178\239\188\140\230\156\137\228\186\155\229\138\159\232\131\189\230\156\131\229\135\186\233\140\175", 5953), false) end
        local g = ES.conf()
        -- \229\190\158\232\136\138\231\137\136\230\156\172\229\141\135\228\184\138\228\190\134\231\154\132\229\173\152\230\170\148\239\188\154\232\170\170\228\184\128\232\129\178\230\148\185\228\186\134\228\187\128\233\186\188
        if g.hinted and not g.seen35 then ES.say(p, _L("\232\182\133\232\131\189\229\138\155\230\155\180\230\150\176\229\136\176 3.5\239\188\140\233\129\169\233\133\141\228\186\134\233\129\138\230\136\178 42.23", 5928), true) end
        if ES.mp and not ES.boss() then g.hinted = true end                -- \232\129\175\230\169\159\231\154\132\229\133\182\228\187\150\231\142\169\229\174\182\239\188\154\228\184\141\231\148\168\230\143\144\231\164\186\239\188\140\232\182\133\232\131\189\229\138\155\230\173\184\230\156\141\228\184\187
        g.seen31, g.seen32, g.seen34, g.seen35 = true, true, true, true
        if ES.swept then ES.swept = nil; ES.say(p, _L("\228\187\165\229\137\141\232\135\170\229\139\149\229\184\182\231\173\137\231\180\154\231\154\132\230\173\166\229\153\168\229\183\178\231\182\147\232\174\138\229\155\158\229\142\159\231\137\136", 3392), true) end
        if not g.hinted then g.hinted = true; if not ES.power(p) then ES.say(p, _L("\232\182\133\232\131\189\229\138\155\230\168\161\231\181\132\229\183\178\233\150\139\229\149\159\239\188\140\230\140\137 ", 3393) .. ES.winKeyName() .. _L(" \231\156\139\231\156\139", 3394), true) end end
    end
end
ES.onTick = ES.mainTick
local function onStart()
    ES.mp = isClient()
    ES.paused, ES.page = nil, 0
    ES.stopMove(); ES.reset(); FX.clear(); ES.resetCool(); ES.gray(false)          -- \228\184\138\230\172\161\230\153\130\229\129\156\229\136\176\228\184\128\229\141\138\229\176\177\233\128\128\229\135\186\231\154\132\232\169\177\239\188\140\231\149\171\233\157\162\233\130\132\230\152\175\231\129\176\231\154\132
    FX.noShake, FX.noFlash, FX.noLight, FX.noText = false, false, false, false
    ES.hinted = nil
    ES.phys.log = {}                                                 -- \230\137\147\231\162\142\231\154\132\230\157\177\232\165\191\231\154\132\230\184\133\229\150\174\230\152\175\228\184\138\228\184\128\229\128\139\228\184\150\231\149\140\231\154\132\239\188\140\228\184\141\232\131\189\231\149\153
    if ES.applyConf then ES.applyConf() end
    -- \228\187\165\229\137\141\231\154\132\231\137\136\230\156\172\230\156\131\231\181\166\230\137\190\229\136\176\231\154\132\230\173\166\229\153\168\232\135\170\229\139\149\229\184\182\228\184\138\231\173\137\231\180\154\239\188\154\233\128\178\233\129\138\230\136\178\230\153\130\230\138\138\232\186\171\228\184\138\231\154\132\229\133\136\233\130\132\229\142\159\239\188\140\231\174\177\229\173\144\229\146\140\229\156\176\228\184\138\231\154\132\231\156\139\229\136\176\230\153\130\229\134\141\233\130\132\229\142\159
    local p = ES.me()
    if p and ES.weapon.sweep(p) > 0 then ES.swept = true end
    ES.recalc()
end
-- \232\168\173\231\189\174\232\163\161\231\154\132\233\150\139\233\151\156\229\130\179\231\181\166\231\137\185\230\149\136\229\188\149\230\147\142
function ES.applyConf()
    local g = ES.conf()
    FX.noText, FX.noShake, FX.noFlash, FX.noLight = not g.numbers, not g.shake, not g.flash, not g.light
    FX.quality = g.quality or 1
    FX.noPost = g.noPost == true
    FX.noFilm, FX.filmMode = g.film == 3, g.film == 2 and 1 or 0
    FX.noSlow, FX.noSkin = g.noSlow == true, g.noSkin == true
    if (FX.noFilm or FX.noSlow) and FX.endSlow then FX.endSlow() end
end
-- \230\173\187\228\186\134\239\188\154\230\148\182\230\142\137\233\130\132\229\156\168\232\183\145\231\154\132\231\137\185\230\149\136\239\188\155\230\150\176\232\167\146\232\137\178\232\166\129\228\184\141\232\166\129\231\185\188\230\137\191\231\148\177\232\168\173\231\189\174\230\177\186\229\174\154
local function onDeath(who)
    if who ~= ES.me() then return end
    local d = ES.data(who)
    ES.paused = nil
    ES.reset(); FX.clear(); ES.gray(false)
    if ES.conf().keep and (d.id or d.pot or d.cust) then ES.conf().legacy = { id = d.id, sub = d.sub, xp = d.xp, slots = d.slots, kills = d.kills, pot = d.pot, potw = d.potw, sw = d.sw, cust = d.cust, v = ES.VER } end
end
local function onCreate(i, p)
    if i ~= 0 then return end
    local g = ES.conf()
    if g.legacy and not ES.data(p).id and not ES.newPick then ES.newPick = g.legacy end
    g.legacy = nil
end
if ES.mainHooks then for ev, fn in pairs(ES.mainHooks) do Events[ev].Remove(fn) end end
ES.mainHooks = { OnKeyPressed = ES.guard(_L("\230\140\137\233\141\181", 1334), onKey), OnGameStart = ES.guard(_L("\233\150\139\229\167\139", 3395), onStart), OnPlayerDeath = ES.guard(_L("\230\173\187\228\186\161", 1338), onDeath), OnCreatePlayer = ES.guard(_L("\230\150\176\232\167\146\232\137\178", 3396), onCreate) }
for ev, fn in pairs(ES.mainHooks) do Events[ev].Add(fn) end
-- \233\135\141\230\150\176\232\188\137\229\133\165\232\133\179\230\156\172\230\153\130\231\148\168
function ES.unload() ES.reset(); FX.clear() end
