-- =====================================================================
--  \232\182\133\232\131\189\229\138\155 \194\183 \229\143\151\229\130\183\239\188\154\228\189\142\231\180\154\229\188\183\229\140\150\232\151\165\229\138\145\227\128\129\228\189\142\231\180\154\232\166\186\233\134\146\229\141\183\232\187\184\231\154\132\228\187\163\229\131\185
--  \229\130\183\229\143\163\233\131\189\230\152\175\233\129\138\230\136\178\232\135\170\229\183\177\231\154\132\231\156\159\229\130\183\239\188\154\232\166\129\229\140\133\231\180\174\227\128\129\230\182\136\230\175\146\227\128\129\231\184\171\229\144\136\227\128\129\228\184\138\229\164\190\230\157\191\239\188\140\228\184\141\231\174\161\229\174\131\230\156\131\228\184\128\231\155\180\230\181\129\232\161\128
--  Project Zomboid B42 -- \229\150\174\230\169\159\227\128\129\232\129\175\230\169\159\233\131\189\232\131\189\231\148\168
-- =====================================================================
local ES = Esper
if not ES or not ES.skills or not ES.addBuff then return end
local FX, S = ES.fx, ES.fx.S
local floor, max, min, cos, sin, pi = math.floor, math.max, math.min, math.cos, math.sin, math.pi
local rnd, rint = FX.rnd, FX.rint
local WD = {}
ES.wounds = WD

-- =====================================================================
-- \229\185\190\231\142\135
-- =====================================================================
-- F E D C B A S \233\157\158\229\135\161 \229\130\179\232\170\170 \231\165\158 \231\179\187\231\181\177\239\188\154\232\182\138\228\189\142\231\180\154\232\182\138\229\174\185\230\152\147\229\143\151\229\130\183\239\188\136%\239\188\137
WD.Risk = { 70, 58, 47, 37, 28, 20, 13, 7, 3, 0, 0 }
local SUBR = { 1.15, 1, 0.85 }                                      -- \229\176\143\231\180\154 - / \230\153\174\233\128\154 / +
function WD.chance(t, s)
    local g = ES.conf()
    if g.noHurt then return 0 end
    return min(95, (WD.Risk[t] or 0) * (s and SUBR[s] or 1) * (g.riskMul or 1))
end
-- \230\147\178\228\184\128\230\172\161\239\188\154\230\178\146\228\186\139\232\191\148\229\155\158 nil\239\188\140\229\143\151\229\130\183\232\191\148\229\155\158\232\188\149\233\135\141 1\239\189\1583
function WD.roll(t, s)
    if ZombRandFloat(0, 100) >= WD.chance(t, s) then return nil end
    local n = t <= 2 and 3 or t <= 5 and 2 or 1
    if n > 1 and ZombRand(4) == 0 then n = n - 1 end
    return n
end
-- \228\187\128\233\186\188\233\131\189\229\130\183\228\184\141\228\186\134\228\187\150\231\154\132\230\153\130\229\128\153\239\188\140\232\191\148\229\155\158\229\142\159\229\155\160
function ES.guarded(p)
    if ES.sum and ES.sum.god then return _L("\231\179\187\231\181\177\231\180\154\232\131\189\229\138\155", 3636) end
    if p:isGodMod() then return _L("\228\184\138\229\184\157\230\168\161\229\188\143", 14) end
    local ET = EndTrainer
    if not ET or not ET.has or not ET.has("trainer") or not ET.cheatOn then return nil end
    if ET.cheatOn(p, "GodMod") then return _L("\228\184\138\229\184\157\230\168\161\229\188\143", 14) end
end

-- =====================================================================
-- \231\156\159\231\154\132\229\143\151\229\130\183
-- =====================================================================
--@@wound
local ARMLEG = { "ForeArm_L", "ForeArm_R", "UpperArm_L", "UpperArm_R", "UpperLeg_L", "UpperLeg_R", "LowerLeg_L", "LowerLeg_R" }
local WHERE = {
    deep = { "ForeArm_L", "ForeArm_R", "UpperArm_L", "UpperArm_R", "UpperLeg_L", "UpperLeg_R", "LowerLeg_L", "LowerLeg_R", "Torso_Upper" },
    bone = { "Hand_L", "Hand_R", "ForeArm_L", "ForeArm_R", "LowerLeg_L", "LowerLeg_R", "Foot_L", "Foot_R" },
    burn = { "Hand_L", "Hand_R", "ForeArm_L", "ForeArm_R", "UpperArm_L", "UpperArm_R", "Torso_Upper" },
    cut = ARMLEG, scratch = ARMLEG,
}
local WORD = { deep = _L("\230\183\177\229\186\166\229\130\183\229\143\163", 5917), bone = _L("\233\170\168\230\138\152", 5918), burn = _L("\231\135\146\229\130\183", 5919), cut = _L("\230\146\149\232\163\130", 5920), scratch = _L("\229\138\131\229\130\183", 5921) }
-- \232\151\165\229\138\145\229\190\158\232\163\161\233\157\162\229\163\158\239\188\154\232\161\128\231\174\161\231\136\134\233\150\139\227\128\129\233\170\168\233\160\173\233\140\175\228\189\141\227\128\129\229\133\167\229\135\186\232\161\128\227\128\129\229\152\148\229\144\144\227\128\130\229\141\183\232\187\184\229\190\158\229\164\150\233\157\162\231\135\146\239\188\154\230\137\139\229\146\140\230\137\139\232\135\130\231\135\146\229\130\183\227\128\129\233\170\168\230\138\152\227\128\129\229\130\183\229\143\163
local BIG = { drink = { "deep", "bone", "inner" }, scroll = { "burn", "bone", "deep" } }
local SMALL = { drink = { "cut", "sick" }, scroll = { "scratch", "cut" } }
local HP = { { 6, 12 }, { 14, 24 }, { 26, 38 } }
local LOW = 12                                                      -- \231\149\182\229\160\180\230\156\128\229\176\145\231\149\153\233\128\153\233\186\188\229\164\154\232\161\128\239\188\140\228\184\141\230\156\131\231\155\180\230\142\165\232\166\129\229\145\189\239\188\155\230\148\190\232\145\151\228\184\141\229\140\133\231\180\174\229\176\177\233\155\163\232\170\170\228\186\134
local function drop(p, v)
    local bd = p:getBodyDamage()
    bd:calculateOverallHealth()          -- \229\144\140\228\184\128\229\185\128\232\163\161\233\128\163\230\137\163\229\185\190\230\172\161\239\188\140\231\184\189\232\161\128\233\135\143\228\184\141\230\156\131\232\135\170\229\183\177\230\155\180\230\150\176
    v = min(v, bd:getOverallBodyHealth() - LOW)
    if v > 0 then bd:ReduceGeneralHealth(v); bd:calculateOverallHealth() end
end
local function pickPart(p, kind, used)
    local bd, l = p:getBodyDamage(), WHERE[kind]
    for _ = 1, 12 do
        local k = l[rint(#l)]
        local b = bd:getBodyPart(BodyPartType[k])
        if not used[k] and not (b:deepWounded() or b:getFractureTime() > 0 or b:getBurnTime() > 0) then used[k] = true; return b, k end
    end
end
local function hurt(p, kind, sev, used)
    local st = p:getStats()
    if kind == "inner" then
        drop(p, 9 + sev * 2)
        local b = p:getBodyDamage():getBodyPart(BodyPartType.Torso_Lower)
        b:setAdditionalPain(max(b:getAdditionalPain(), 45))
        st:set(CharacterStat.ENDURANCE, st:get(CharacterStat.ENDURANCE) * 0.45)
        return _L("\229\133\167\229\135\186\232\161\128", 3640)
    elseif kind == "sick" then
        st:set(CharacterStat.FOOD_SICKNESS, max(st:get(CharacterStat.FOOD_SICKNESS), 16 + sev * 9))
        return _L("\229\153\129\229\191\131\229\152\148\229\144\144", 3641)
    end
    local b = pickPart(p, kind, used)
    if not b then return end
    if kind == "bone" then
        b:generateFracture(rnd(10, 16) + sev * 6)
        if b:getFractureTime() <= 0 then b:generateDeepWound(); kind = "deep" end          -- \230\178\153\231\155\146\232\163\161\233\151\156\228\186\134\233\170\168\230\138\152
    elseif kind == "deep" then b:generateDeepWound()
    elseif kind == "burn" then b:setBurned(); b:setBurnTime(rnd(14, 22) + sev * 8)
    elseif kind == "cut" then b:setCut(true, true)
    else b:setScratched(true, true) end                              -- \231\172\172\228\186\140\229\128\139 true\239\188\154\228\184\141\230\152\175\230\174\173\229\177\141\230\138\147\231\154\132\239\188\140\228\184\141\230\156\131\230\132\159\230\159\147
    return BodyPartType.getDisplayName(b:getType()) .. WORD[kind]
end
-- \229\143\151\228\184\128\230\172\161\229\130\183\239\188\154sev 1 \232\188\149 2 \228\184\173 3 \233\135\141\239\188\155how = "drink" \232\151\165\229\138\145 / "scroll" \229\141\183\232\187\184\227\128\130\232\191\148\229\155\158\229\130\183\228\186\134\229\147\170\228\186\155\239\188\136\230\150\135\229\173\151\239\188\137
function WD.hurt(p, sev, how)
    local names, used = {}, {}
    local function add(l, n)
        local first = rint(#l)
        for i = 0, n - 1 do names[#names + 1] = hurt(p, l[(first + i - 1) % #l + 1], sev, used) end
    end
    add(BIG[how], sev - 1)
    add(SMALL[how], 1)
    local h = HP[sev]
    drop(p, rnd(h[1], h[2]))
    if sev >= 2 then for _ = 1, sev do p:splatBloodFloor() end; p:addBlood(nil, true, false, false) end
    local st = p:getStats()
    st:set(CharacterStat.STRESS, min(1, st:get(CharacterStat.STRESS) + 0.12 * sev))
    return names
end
--@@wound end

-- =====================================================================
-- \229\143\141\229\153\172\231\154\132\233\129\142\229\160\180
-- =====================================================================
local RED = { skin = FX.SkinId.blood, c = { 1, 0.10, 0.07 }, k = { 1, 0.55, 0.42 }, circle = 11, bits = { 4, 56 }, black = true, mist = { 0.25, 0.02, 0.03 }, s = { "blood", "blood" } }
WD.RED = RED
local function beat(k)
    FX.sound("heart"); FX.shake(2 + k * 2, 0.16)
    FX.screen(0.34, function(P, q) local e = (1 - q) * (1 - q); P.vig = max(P.vig, (0.55 + 0.35 * k) * e); P.ts = max(P.ts, (0.30 + 0.35 * k) * e); P.tr, P.tg, P.tb = 1, 0.42, 0.38; P.split = max(P.split, (0.18 + 0.25 * k) * e) end)
end
-- \229\128\146\229\156\176\239\188\154\229\142\159\231\137\136\232\162\171\230\146\158\229\128\146\231\154\132\229\139\149\228\189\156\239\188\140\232\135\170\229\183\177\230\156\131\231\136\172\232\181\183\228\190\134
local function fall(p, dir)
    if p:getVehicle() or p:isOnFloor() or p:isClimbing() or p:isbFalling() then return end
    ES.stopMove()
    p:setBumpType("stagger"); p:setVariable("BumpDone", false); p:setVariable("BumpFall", true); p:setVariable("BumpFallType", ZombRand(2) == 0 and "pushedFront" or "pushedBehind")
end
-- sty\239\188\154\229\156\168\232\186\171\233\171\148\232\163\161\228\186\130\231\171\132\231\154\132\229\138\155\233\135\143\230\152\175\228\187\128\233\186\188\229\133\131\231\180\160\227\128\130how \229\144\140\228\184\138\227\128\130title \229\164\167\229\173\151\228\184\139\233\157\162\231\154\132\228\184\128\232\161\140
function ES.backlash(p, sty, sev, how, title)
    if p:isDead() then return end
    local T = ({ 0.75, 1.0, 1.35 })[sev]
    local x, y, z = p:getX(), p:getY(), p:getZ()
    -- \229\138\155\233\135\143\229\156\168\231\154\174\232\134\154\228\184\139\233\157\162\228\186\130\231\171\132\239\188\140\229\191\131\232\183\179\232\182\138\228\190\134\232\182\138\230\128\165\239\188\140\233\143\161\233\160\173\232\178\188\228\184\138\229\142\187
    local dir = p:getDirectionAngle() / 57.29578
    if sev >= 2 and not p:isPlayerMoving() then ES.playMove(p, "agony", dir, RED, 5, nil, 1.55 / T) end
    FX.skin(p, sty, T + 0.15, 0.95, { inn = T * 0.6, out = 0.12, wave = 27 })
    FX.push(p, 1.06 + sev * 0.035, T + 0.55, T, 0.40, 0.018 * sev); FX.dof(p, T + 0.4, 0.35 + sev * 0.13, 0.17, T * 0.7, 0.35); FX.dim(T, 0.05 + sev * 0.03, T * 0.8, 0.06); FX.grade(RED, T + 1.6, 0.35 + sev * 0.15, T, 1.1)
    local t, gap, i = 0, 0.42, 0
    while t < T - 0.08 do i = i + 1; local k = t / T; ES.after(t, function() beat(k) end); t = t + gap; gap = max(0.15, gap * 0.72) end
    if sev >= 2 then FX.sound("whisper") end
    local n = 0
    ES.during(T, function(dt, tt, k)
        x, y, z = p:getX(), p:getY(), p:getZ()
        while n <= tt do
            n = n + 0.05 - 0.03 * k
            local a = rnd(0, pi * 2)
            if sty.elec then FX.arc({ x = x, y = y, z = z }, { x = x + cos(a) * 0.5, y = y + sin(a) * 0.5, z = z }, sty, 14 + 10 * k, 0.14, rnd(20, 120), rnd(5, 130))
            else FX.p(FX.col({ tex = FX.T.bits, f = 56, x = x + cos(a) * 0.2, y = y + sin(a) * 0.2, z = z, up = rnd(15, 120), vx = cos(a) * 1.2, vy = sin(a) * 1.2, vz = rnd(-20, 90), g = 160, life = rnd(0.25, 0.5), s0 = rnd(8, 18), s1 = 3, a = 1 }, ZombRand(3) == 0 and sty.k or sty.c)) end
        end
        FX.bend(4, x, y, z, 62, 0.9 + 0.5 * k, 0.05 + 0.10 * k * sev / 3, 1)
        return p:isDead()
    end)
    ES.after(T, function()
        if p:isDead() then return end
        x, y, z = p:getX(), p:getY(), p:getZ()
        local safe = ES.guarded(p)
        -- \232\129\175\230\169\159\239\188\154\229\130\183\230\152\175\230\156\141\229\139\153\229\153\168\231\181\166\231\154\132\239\188\140\229\130\183\229\156\168\229\147\170\232\163\161\231\173\137\229\174\131\229\155\158\232\169\177
        local names = safe and {} or not ES.mp and WD.hurt(p, sev, how) or nil
        if ES.mp and not safe then ES.send("wound", { sev = sev, how = how }) end
        -- \229\190\158\232\186\171\233\171\148\232\163\161\231\130\184\233\150\139
        FX.sound("blood"); FX.sound("backlash"); if sev >= 3 then FX.sound("subdrop") end
        FX.flash(RED.k, 0.22 + sev * 0.10, 0.4); FX.shake(5 + sev * 5, 0.35 + sev * 0.15); FX.kick(cos(dir + pi), sin(dir + pi), 0.5 + sev * 0.5)
        if sev >= 2 then FX.slow(0.30, 0.10 + sev * 0.05, 0.45) end
        if sev >= 3 then FX.impactFrame(0.10, { 1, 0.10, 0.08 }, 1) end
        FX.wave(x, y, z, 1.6 + sev * 0.8, 0.45, 0.5 + sev * 0.16, true); FX.ring(x, y, z, 0.2, 1.3 + sev * 0.6, 0.5, sty.c, 0, 0.9)
        FX.bits(x, y, z, S.blood, { n = 10 + sev * 10, sp = 1.8 + sev * 0.8, vz = 170 + sev * 40, g = 520, up = 75, size = 15 + sev * 2, life = 1.0 }); FX.bits(x, y, z, sty, { n = 8 + sev * 4, sp = 3, vz = 200, g = 240, up = 75, size = 16, life = 0.8 })
        if sev >= 2 then FX.sparks(x, y, z, sty, 5 + sev * 3, 1.6); FX.decal("crack", x, y, z, 0.8 + sev * 0.35, 8, { 0.7, 0.03, 0.03 }, rint(4) - 1, true) end
        FX.skin(p, RED, 1.6, 0.85, { inn = 0.03, out = 1.3 })
        FX.screen(2.2, function(P, k) local e = (1 - k) * min(1, k * 12); P.vig = max(P.vig, (0.45 + sev * 0.13) * e); P.ts = max(P.ts, 0.18 * sev * e); P.tr, P.tg, P.tb = 1, 0.45, 0.42; P.split = max(P.split, 0.10 * sev * e) end)
        -- \230\133\152\229\143\171\230\156\131\229\188\149\228\190\134\233\153\132\232\191\145\231\154\132\230\174\173\229\177\141
        if not safe and sev >= 2 and ES.conf().loud then addSound(p, floor(x), floor(y), floor(z), 5 + sev * 3, 10) end
        local function tell(l)
            local list = safe and safe .. _L("\228\191\157\232\173\183\228\186\134\228\189\160\239\188\140\230\178\146\230\156\137\229\143\151\229\130\183", 3642) or table.concat(l, _L("\227\128\129", 70))
            if ES.scroll then ES.scroll.card(15, RED, title, list, 150 + sev * 26, 3.4 + sev * 0.3) end
            ES.say(p, safe and list or _L("\229\143\151\229\130\183\228\186\134\239\188\154", 3643) .. list, safe ~= nil)
            WD.last = { sev = sev, names = l, safe = safe }
        end
        if names then tell(names) else ES.onWounded = function(l) ES.onWounded = nil; local q = {}; for _, v in pairs(l) do q[#q + 1] = v end; if not p:isDead() then tell(q) end end end
        if sev >= 3 and not safe then ES.after(0.06, function() if not p:isDead() then fall(p, dir) end end) else ES.release() end
    end)
end
