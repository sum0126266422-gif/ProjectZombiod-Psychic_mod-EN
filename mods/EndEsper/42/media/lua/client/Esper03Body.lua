-- =====================================================================
--  \232\182\133\232\131\189\229\138\155 \194\183 \232\186\171\233\171\148\239\188\154\229\177\172\230\128\167\229\140\175\231\184\189\227\128\129\229\162\158\231\155\138\227\128\129\230\178\187\231\153\130\227\128\129\232\173\183\233\171\148\227\128\129\230\173\166\229\153\168\229\145\189\228\184\173\227\128\129\232\167\184\231\153\188\230\138\128\227\128\129\230\153\130\229\133\137\232\168\152\233\140\132
--  \229\177\172\230\128\167\229\190\158\228\184\137\232\153\149\228\190\134\239\188\154\232\162\171\229\139\149\230\138\128\232\131\189\227\128\129\233\153\144\230\153\130\229\162\158\231\155\138\227\128\129\230\137\139\228\184\138\230\173\166\229\153\168\231\154\132\232\169\158\230\162\157\227\128\130\229\133\168\233\131\168\229\138\160\229\156\168\228\184\128\232\181\183\230\148\190\233\128\178 ES.sum\239\188\140\230\175\143 0.2 \231\167\146\233\135\141\231\174\151\228\184\128\230\172\161
--  Project Zomboid B42 -- \229\150\174\230\169\159\227\128\129\232\129\175\230\169\159\233\131\189\232\131\189\231\148\168
-- =====================================================================
local ES = Esper
if not ES or not ES.z then return end
local FX, Z = ES.fx, ES.z
local T, S = FX.T, FX.S
local floor, sin, cos, sqrt, abs, max, min, atan2, pi = math.floor, math.sin, math.cos, math.sqrt, math.abs, math.max, math.min, math.atan2, math.pi
local TAU = pi * 2
local rnd, rint = FX.rnd, FX.rint
-- \229\176\143\230\149\184\230\156\128\229\164\154\231\149\153\228\184\128\228\189\141\239\188\155\228\184\141\229\136\176 1 \231\154\132\231\149\153\229\133\169\228\189\141\239\188\136\230\175\143\231\167\146\230\129\162\229\190\169 0.15 \233\128\153\231\168\174\239\188\137
local function N(v) local k = v < 1 and v > -1 and 100 or 10; v = floor(v * k + 0.5) / k; return tostring(v) end

-- =====================================================================
-- \230\156\137\229\147\170\228\186\155\229\177\172\230\128\167
-- =====================================================================
-- kind\239\188\154pct \229\138\160\229\164\154\229\176\145  cut \230\184\155\229\164\154\229\176\145\239\188\136\231\150\138\229\138\160\230\153\130\230\140\137\230\175\148\228\190\139\230\184\155\239\188\140\228\184\141\230\156\131\229\136\176 100%\239\188\137  flat \231\155\180\230\142\165\229\138\160\230\149\184\229\128\188  flag \230\156\137\229\176\177\232\161\140
local DEF, ORDER = {}, {}
ES.StatDef, ES.StatOrder = DEF, ORDER
local function def(id, kind, name, unit) DEF[id] = { id = id, kind = kind, name = name, unit = unit }; ORDER[#ORDER + 1] = id end
def("dmg", "pct", _L("\230\173\166\229\153\168\229\130\183\229\174\179", 2692))
def("melee", "pct", _L("\232\191\145\230\136\176\229\130\183\229\174\179", 2693))
def("ranged", "pct", _L("\230\167\141\230\162\176\229\130\183\229\174\179", 2694))
def("fist", "flat", _L("\231\169\186\230\137\139\230\142\168\232\184\185\233\153\132\229\138\160\229\130\183\229\174\179", 2695), _L(" \233\187\158\232\161\128", 2696))
def("crit", "pct", _L("\230\154\180\230\147\138\231\142\135", 1585))
def("critx", "pct", _L("\230\154\180\230\147\138\229\130\183\229\174\179", 2697))
def("aspd", "pct", _L("\230\143\174\231\160\141\233\128\159\229\186\166", 2698))
def("cleave", "pct", _L("\232\191\145\230\136\176\230\191\186\229\176\132\229\145\168\229\156\141\239\188\140\229\130\183\229\174\179\231\130\186\229\142\159\228\190\134\231\154\132", 2699))
def("knock", "pct", _L("\229\145\189\228\184\173\230\153\130\230\147\138\233\163\155\229\185\190\231\142\135", 2700))
def("reload", "pct", _L("\230\143\155\229\189\136\233\128\159\229\186\166", 2701))
def("aim", "pct", _L("\231\158\132\230\186\150\233\128\159\229\186\166", 2702))
def("recoil", "cut", _L("\229\190\140\229\157\144\229\138\155", 2703))
def("ammo", "pct", _L("\228\184\141\232\128\151\229\173\144\229\189\136\229\185\190\231\142\135", 2704))
def("durab", "pct", _L("\230\173\166\229\153\168\228\184\141\231\163\168\230\144\141\229\185\190\231\142\135", 2705))
def("skill", "pct", _L("\228\184\187\229\139\149\230\138\128\232\131\189\229\168\129\229\138\155", 2706))
def("cdr", "cut", _L("\230\138\128\232\131\189\229\134\183\229\141\187\230\153\130\233\150\147", 2707))
def("guard", "cut", _L("\229\143\151\229\136\176\231\154\132\229\130\183\229\174\179", 2708))
def("dodge", "pct", _L("\229\174\140\229\133\168\233\150\131\233\129\191\229\185\190\231\142\135", 2709))
def("thorns", "flat", _L("\232\162\171\230\137\147\230\153\130\229\143\141\229\130\183", 2710), _L(" \233\187\158\232\161\128", 2696))
def("regen", "flat", _L("\230\175\143\231\167\146\230\129\162\229\190\169\231\148\159\229\145\189", 2711), "")
def("wound", "pct", _L("\229\130\183\229\143\163\231\153\146\229\144\136\233\128\159\229\186\166", 2712))
def("steal", "pct", _L("\229\144\184\232\161\128\239\188\154\229\130\183\229\174\179\232\189\137\230\136\144\231\148\159\229\145\189", 2713))
def("killheal", "flat", _L("\230\175\143\230\174\186\228\184\128\233\154\187\230\129\162\229\190\169\231\148\159\229\145\189", 2714), "")
def("speed", "pct", _L("\231\167\187\229\139\149\233\128\159\229\186\166", 2715))
def("carry", "flat", _L("\232\178\160\233\135\141\228\184\138\233\153\144", 5880), _L(" \229\133\172\230\150\164", 2716))
def("stamina", "cut", _L("\233\171\148\229\138\155\230\182\136\232\128\151", 2717))
def("endreg", "pct", _L("\233\171\148\229\138\155\230\129\162\229\190\169\233\128\159\229\186\166", 2718))
def("act", "pct", _L("\229\129\154\228\186\139\233\128\159\229\186\166\239\188\136\232\163\189\228\189\156\227\128\129\231\191\187\230\137\190\227\128\129\232\174\128\230\155\184\227\128\129\228\191\174\231\144\134\239\188\137", 2719))
def("hunger", "cut", _L("\233\163\162\233\164\147\233\128\159\229\186\166", 2720))
def("thirst", "cut", _L("\229\143\163\230\184\180\233\128\159\229\186\166", 2721))
def("fatigue", "cut", _L("\231\138\175\229\155\176\233\128\159\229\186\166", 2722))
def("stress", "cut", _L("\229\163\147\229\138\155", 234))
def("panic", "cut", _L("\230\129\144\230\133\140", 233))
def("mood", "cut", _L("\231\132\161\232\129\138\229\146\140\228\184\141\233\150\139\229\191\131", 2723))
def("pain", "cut", _L("\231\150\188\231\151\155", 237))
def("xp", "pct", _L("\231\141\178\229\190\151\231\182\147\233\169\151", 2724))
def("loot", "pct", _L("\230\144\156\229\136\174\230\153\130\229\164\154\229\135\186\228\184\128\228\187\182\231\154\132\229\185\190\231\142\135", 2725))
def("stealth", "cut", _L("\230\174\173\229\177\141\231\153\188\231\143\190\228\189\160\231\154\132\232\183\157\233\155\162", 2726))
def("noise", "cut", _L("\229\139\149\228\189\156\232\129\178\233\159\179\229\130\179\229\164\154\233\129\160", 2727))
def("sense", "flat", _L("\233\154\148\231\137\134\231\156\139\232\166\139\230\174\173\229\177\141\239\188\140\231\175\132\229\156\141", 2728), _L(" \230\160\188", 612))
def("vision", "flat", _L("\232\186\171\233\130\138\232\135\170\229\184\182\229\190\174\229\133\137\239\188\140\231\175\132\229\156\141", 2729), _L(" \230\160\188", 612))
def("fall", "cut", _L("\230\145\148\232\144\189\229\130\183\229\174\179", 2730))
def("nobleed", "flag", _L("\229\130\183\229\143\163\228\184\141\230\181\129\232\161\128", 2731))
def("noinfect", "flag", _L("\229\130\183\229\143\163\228\184\141\230\156\131\230\132\159\230\159\147\231\153\188\231\130\142", 2732))
def("novirus", "flag", _L("\229\133\141\231\150\171\230\174\173\229\177\141\231\151\133\230\175\146", 2733))
def("nopoison", "flag", _L("\228\184\141\230\156\131\228\184\173\230\175\146\227\128\129\228\184\141\230\156\131\229\144\131\229\163\158\232\130\154\229\173\144", 2734))
def("nobreak", "flag", _L("\233\170\168\233\160\173\228\184\141\230\156\131\230\150\183", 2735))
def("nofall", "flag", _L("\229\190\158\229\164\154\233\171\152\232\183\179\228\184\139\233\131\189\230\178\146\228\186\139", 2736))
def("cold", "flag", _L("\228\184\141\230\128\149\229\134\183\227\128\129\228\184\141\230\132\159\229\134\146", 2737))
def("heat", "flag", _L("\228\184\141\230\128\149\231\134\177", 2738))
def("fit", "flag", _L("\233\171\148\233\135\141\232\135\170\229\139\149\228\191\157\230\140\129\230\168\153\230\186\150", 2739))
def("nodrag", "flag", _L("\228\184\141\230\156\131\232\162\171\229\177\141\231\190\164\230\139\150\229\128\146", 2740))
def("nosleep", "flag", _L("\228\184\141\233\156\128\232\166\129\231\157\161\232\166\186", 2741))
def("nofood", "flag", _L("\228\184\141\233\156\128\232\166\129\229\144\131\229\150\157", 2742))
def("notire", "flag", _L("\233\171\148\229\138\155\231\148\168\228\184\141\229\174\140", 2743))
def("hide", "flag", _L("\230\174\173\229\177\141\231\156\139\228\184\141\232\166\139\228\189\160", 2744))
def("infinite", "flag", _L("\231\132\161\233\153\144\229\173\144\229\189\136\227\128\129\230\176\184\228\184\141\229\141\161\230\174\188", 2745))
def("nobreakw", "flag", _L("\230\173\166\229\153\168\230\176\184\228\184\141\230\144\141\229\163\158", 2746))
def("nocd", "flag", _L("\230\138\128\232\131\189\230\178\146\230\156\137\229\134\183\229\141\187", 2747))
def("god", "flag", _L("\233\142\150\232\161\128\239\188\154\228\187\187\228\189\149\230\157\177\232\165\191\233\131\189\229\130\183\228\184\141\228\186\134\228\189\160\239\188\140\230\176\184\233\129\160\228\184\141\230\156\131\230\173\187", 2748))
def("onehit", "flag", _L("\231\162\176\228\184\128\228\184\139\229\176\177\230\173\187\239\188\154\228\189\160\231\154\132\228\187\187\228\189\149\230\148\187\230\147\138\233\131\189\230\152\175\228\184\128\230\147\138\229\191\133\230\174\186", 2749))
def("noclip", "flag", _L("\231\169\191\231\137\134\239\188\154\230\156\157\231\137\134\227\128\129\233\150\128\227\128\129\229\174\182\229\133\183\232\181\176\233\129\142\229\142\187\230\156\131\231\155\180\230\142\165\231\169\191\229\136\176\229\143\166\228\184\128\233\130\138", 2750))
local CAPS = { crit = 1, dodge = 0.92, guard = 0.97, cdr = 0.8, knock = 1, ammo = 1, durab = 1, loot = 1 }
local function statLine(id, v, w)
    local d = DEF[id]
    if not d then return id end
    if d.kind == "flag" then return d.name end
    v = v * (w or 1)
    if id == "fist" or id == "thorns" then return d.name .. " " .. floor(v * 100 + 0.5) .. d.unit end
    if d.kind == "flat" then return d.name .. " " .. ((id == "sense" or id == "vision" or id == "regen" or id == "killheal") and "" or "+") .. N(v) .. d.unit end
    if CAPS[id] then v = min(CAPS[id], v) end
    if d.kind == "cut" then return d.name .. " -" .. N(min(0.99, v) * 100) .. "%" end
    if id == "steal" or id == "cleave" then return d.name .. " " .. N(v * 100) .. "%" end
    return d.name .. " +" .. N(v * 100) .. "%"
end
ES.statLine = statLine
-- \229\143\170\232\166\129\230\149\184\229\173\151\233\130\163\228\184\128\230\136\170\239\188\136\231\181\166\232\135\170\229\174\154\231\190\169\229\138\160\230\136\144\233\160\129\233\157\162\231\154\132\229\136\151\232\161\168\231\148\168\239\188\137
function ES.statShort(id, v)
    local d = DEF[id]
    if id == "fist" or id == "thorns" then return "+" .. floor(v * 100 + 0.5) .. d.unit end
    if d.kind == "flat" then return "+" .. N(v) .. (d.unit or "") end
    return (d.kind == "cut" and "-" or "+") .. N(v * 100) .. "%"
end
function ES.statText(stats, w, sep)
    local t = {}
    for _, id in ipairs(ORDER) do
        local v = stats[id]
        if v and v ~= 0 then t[#t + 1] = statLine(id, v == true and 1 or v, w) end
    end
    return table.concat(t, sep or _L("\239\188\140", 1792))
end

-- =====================================================================
-- \229\140\175\231\184\189
-- =====================================================================
ES.sum = {}
local buffs = {}
ES.buffs = buffs
local procs = {}
ES.procs = procs
local function mix(sum, stats, w)
    for id, v in pairs(stats) do
        local d = DEF[id]
        if d then
            if d.kind == "flag" then sum[id] = true
            elseif d.kind == "cut" then sum[id] = 1 - (1 - (sum[id] or 0)) * (1 - min(0.99, v * w))
            else sum[id] = (sum[id] or 0) + v * w end
        end
    end
end
ES.mix = mix
-- \228\190\134\230\186\144\231\153\187\232\168\152\239\188\154fn(add) \232\163\161\229\176\141\230\175\143\229\128\139\228\190\134\230\186\144\232\170\191\231\148\168 add(stats, w, procs, \229\144\141\229\173\151)
ES.sources = ES.sources or {}
-- \228\191\174\230\148\185\229\153\168\232\163\161\232\135\170\229\183\177\229\161\171\231\154\132\229\138\160\230\136\144
ES.sources.custom = function(add) local p = ES.me(); local c = p and ES.data(p).cust; if c then add(c, 1) end end
function ES.recalc()
    local sum = {}
    for i = #procs, 1, -1 do procs[i] = nil end
    local function add(stats, w, pr, name)
        if stats then mix(sum, stats, w or 1) end
        if pr then for i, q in ipairs(pr) do procs[#procs + 1] = { q = q, w = w or 1, key = (name or "?") .. i } end end
    end
    for _, fn in pairs(ES.sources) do fn(add) end
    local t = ES.clock()
    for id, b in pairs(buffs) do if t < b.untilT then mix(sum, b.stats, b.w) end end
    for id, c in pairs(CAPS) do if type(sum[id]) == "number" and sum[id] > c then sum[id] = c end end
    -- \233\150\131\233\129\191\227\128\129\230\184\155\229\130\183\229\136\176\228\184\137\230\136\144\228\187\165\228\184\138\231\154\132\228\186\186\228\185\159\230\139\150\228\184\141\229\128\146
    if (sum.dodge or 0) >= 0.3 or (sum.guard or 0) >= 0.3 then sum.nodrag = true end
    ES.sum = sum
    ES.skillDmg = 1 + (sum.skill or 0)
end
function ES.addBuff(id, sec, stats, w, name)
    buffs[id] = { untilT = ES.clock() + sec, sec = sec, stats = stats or {}, w = w or 1, name = name }
    ES.recalc()
end
function ES.dropBuff(id) buffs[id] = nil; ES.recalc() end

-- =====================================================================
-- \232\173\183\233\171\148\239\188\136\229\174\140\229\133\168\228\184\141\229\143\151\229\130\183\239\188\137\227\128\129\230\178\187\231\153\130
-- =====================================================================
local safeUntil, safeHp = 0, 100
function ES.safeFor(sec)
    if ES.mp then ES.send("safe", { s = sec }) end
    local t = ES.clock()
    if t >= safeUntil then safeHp = ES.me():getBodyDamage():getOverallBodyHealth() end
    safeUntil = max(safeUntil, t + sec)
    ES.me():setAvoidDamage(true)
end
function ES.isSafe() return ES.clock() < safeUntil end
-- \231\155\175\232\145\151\228\189\160\231\154\132\230\174\173\229\177\141\230\154\171\230\153\130\230\178\146\230\156\137\231\137\153\239\188\154\231\133\167\230\168\163\230\146\178\239\188\140\228\189\134\229\146\172\228\184\141\229\130\183\227\128\129\228\185\159\230\139\150\228\184\141\229\128\146\227\128\130\230\143\155\228\186\134\231\155\174\230\168\153\227\128\129\230\173\187\228\186\134\227\128\129\228\191\157\232\173\183\231\181\144\230\157\159\229\176\177\233\130\132\231\181\166\229\174\131
local muzzled = {}
local function muzzle(p, on)
    for z in pairs(muzzled) do if not on or z:isDead() or z:getTarget() ~= p then z:setNoTeeth(false); muzzled[z] = nil end end
    if not on then return end
    for _, o in ipairs(Z.near(p:getX(), p:getY(), p:getZ(), 4, nil, true)) do
        if o.z:getTarget() == p and not muzzled[o.z] and not o.z:isNoTeeth() then o.z:setNoTeeth(true); muzzled[o.z] = true end
    end
end
--@@heal
-- \229\138\160\229\185\190\233\187\158\231\184\189\232\161\128\233\135\143\227\128\130\233\129\138\230\136\178\232\135\170\229\184\182\231\154\132\229\138\160\232\161\128\230\156\131\230\140\137\233\131\168\228\189\141\230\137\147\230\138\152\239\188\140\233\128\153\232\163\161\230\140\137\230\175\143\229\128\139\233\131\168\228\189\141\228\189\148\231\154\132\230\175\148\233\135\141\229\136\134\239\188\140\229\138\160\229\164\154\229\176\145\229\176\177\230\152\175\229\164\154\229\176\145
local WEIGHT = nil
local function addHealth(bd, n)
    if n <= 0 then return end
    local l = bd:getBodyParts()
    local k = l:size()
    if not WEIGHT then WEIGHT = {}; for i = 0, k - 1 do WEIGHT[i] = BodyPartType.getDamageModifyer(i) end end
    local miss = 0
    for i = 0, k - 1 do miss = miss + (100 - l:get(i):getHealth()) * WEIGHT[i] end
    if miss <= 0.001 then return end
    local f = min(1, n / miss)
    for i = 0, k - 1 do local b = l:get(i); local h = b:getHealth(); if h < 100 then b:AddHealth((100 - h) * f) end end
    bd:calculateOverallHealth()
end
ES.addHealth = addHealth
function ES.cureVirus(p)
    local bd, st = p:getBodyDamage(), p:getStats()
    bd:setInfected(false); bd:setIsFakeInfected(false); bd:setInfectionTime(-1); bd:setInfectionMortalityDuration(-1)
    local l = bd:getBodyParts()
    for i = 0, l:size() - 1 do local b = l:get(i); if b:IsInfected() then b:SetInfected(false) end end
    st:set(CharacterStat.ZOMBIE_INFECTION, 0); st:set(CharacterStat.ZOMBIE_FEVER, 0)
end
--@@heal end
-- cure\239\188\1541 \230\173\162\232\161\128  2 \230\142\165\233\170\168\227\128\129\230\139\148\231\142\187\231\146\131\229\146\140\229\173\144\229\189\136  3 \233\128\163\230\174\173\229\177\141\231\151\133\230\175\146\228\184\128\232\181\183\230\178\187
function ES.healPlayer(p, amount, quiet, cure)
    local bd = p:getBodyDamage()
    if p:isDead() then return end
    if ES.mp then
        ES.send("heal", { n = amount, c = cure or (quiet and 0 or 1) })
        if not quiet then FX.text(p:getX(), p:getY(), p:getZ(), "+" .. floor(amount), { 0.4, 1, 0.5 }, true) end
        return
    end
    local before = bd:getOverallBodyHealth()
    if before < 100 then addHealth(bd, amount) end
    if not quiet or cure then
        local l = bd:getBodyParts()
        for i = 0, l:size() - 1 do
            local b = l:get(i)
            if b:bleeding() then b:setBleedingTime(0); b:setBleeding(false) end
            if (cure or 0) >= 2 then
                if b:haveGlass() then b:setHaveGlass(false) end
                if b:haveBullet() then b:setHaveBullet(false, 0) end
                if b:getFractureTime() > 0 then b:setFractureTime(0) end
                if b:deepWounded() then b:setDeepWounded(false); b:setDeepWoundTime(0) end
                if b:isInfectedWound() then b:setInfectedWound(false); b:setWoundInfectionLevel(0) end
            end
        end
        if (cure or 0) >= 3 then
            ES.cureVirus(p)
            for i = 0, l:size() - 1 do local b = l:get(i); if b:HasInjury() then b:RestoreToFullHealth() end end
        end
    end
    if not quiet then FX.text(p:getX(), p:getY(), p:getZ(), "+" .. floor(amount), { 0.4, 1, 0.5 }, true) end
end
-- \228\191\174\230\148\185\229\153\168\231\154\132\233\154\138\229\147\161\228\185\159\228\184\128\232\181\183\230\178\187
function ES.healTeam(p, amount, r)
    if ES.mp then ES.send("team", { n = amount, r = r }); return end
    local npc = EndTrainer and EndTrainer.npc
    if not npc or not npc.live then return end
    for _, o in ipairs(npc.live) do
        local n = o.z
        if n and not n:isDead() and n:DistTo(p) <= r then addHealth(n:getBodyDamage(), amount); FX.text(n:getX(), n:getY(), n:getZ(), "+" .. floor(amount), { 0.4, 1, 0.5 }) end
    end
end

-- =====================================================================
-- \230\153\130\229\133\137\232\168\152\233\140\132\239\188\154\230\156\128\232\191\145 12 \231\167\146\230\175\143 0.25 \231\167\146\228\184\128\230\162\157
-- =====================================================================
local hist, histT = {}, 0
local function record(p, t)
    if t < histT then return end
    histT = t + 0.25
    local bd = p:getBodyDamage()
    local l, wounds = bd:getBodyParts(), {}
    for i = 0, l:size() - 1 do wounds[i] = l:get(i):HasInjury() end
    hist[#hist + 1] = { t = t, x = p:getX(), y = p:getY(), z = p:getZ(), hp = bd:getOverallBodyHealth(), sick = bd:isInfected(), wounds = wounds }
    if #hist > (ES.sum.god and 260 or 60) then table.remove(hist, 1) end                -- \231\179\187\231\181\177\231\180\154\232\131\189\230\146\164\233\138\183\228\184\128\229\136\134\233\144\152
end
function ES.history(p, sec)
    local t, best = ES.clock() - sec, nil
    local path = {}
    for i = #hist, 1, -1 do
        local h = hist[i]
        if floor(h.z) ~= floor(p:getZ()) or abs(h.x - p:getX()) > 60 then break end
        if #path < 40 and i % 2 == 0 then path[#path + 1] = { h.x, h.y } end
        best = h
        if h.t <= t then break end
    end
    if best then best.path = path end
    return best
end
function ES.restoreBody(p, h)
    local bd = p:getBodyDamage()
    if ES.mp then ES.send("heal", { n = max(0, h.hp - bd:getOverallBodyHealth()), c = not h.sick and bd:isInfected() and 3 or 1 }); return end
    local l = bd:getBodyParts()
    for i = 0, l:size() - 1 do if not h.wounds[i] and l:get(i):HasInjury() then l:get(i):RestoreToFullHealth() end end
    if not h.sick and bd:isInfected() then ES.cureVirus(p) end
    local d = h.hp - bd:getOverallBodyHealth()
    if d > 0 then addHealth(bd, d) end
end

-- =====================================================================
-- \232\167\184\231\153\188\230\138\128\239\188\154\229\145\189\228\184\173 hit / \230\147\138\230\174\186 kill / \230\140\168\230\137\147 hurt / \230\175\143\233\154\148 every / \229\133\137\231\146\176 aura / \231\128\149\230\173\187 death
-- { on =, chance =, cd =, cast = \230\138\128\232\131\189, heal =, buff =, sec =, st =, r =, dps =, sty = }
-- =====================================================================
local ready = {}
ES.procReady = ready
local function fire(on, ctx)
    local p, t = ES.me(), ES.clock()
    local n, casts = #procs, 0
    if n == 0 then return end
    local i0 = ZombRand(n)                           -- \229\190\158\233\154\168\230\169\159\228\184\128\230\162\157\233\150\139\229\167\139\232\188\170\239\188\140\228\184\128\230\172\161\230\156\128\229\164\154\230\148\190 4 \229\128\139\230\138\128\232\131\189\239\188\140\232\169\158\230\162\157\229\134\141\229\164\154\228\185\159\228\184\141\229\141\161
    for j = 1, n do
        local o = procs[(i0 + j - 1) % n + 1]
        local q = o and o.q
        if q and q.on == on and t >= (ready[o.key] or 0) and (not q.chance or ZombRandFloat(0, 1) < q.chance) and (not q.gun or ctx and ctx.gun) and (not q.blade or ctx and not ctx.gun) then
            ready[o.key] = t + (q.cd or 0)
            local x, y = p:getX(), p:getY()
            if ctx and ctx.z then x, y = ctx.z:getX(), ctx.z:getY() end
            if q.cast and casts < 4 then casts = casts + 1; ES.castDef(q.cast, p, o.w, { x = x, y = y, auto = true, lv = q.cast.t }) end
            if q.st and ctx and ctx.z then Z.give(ctx.z, q.st, q.sec or 4, o.w) end
            if q.heal then ES.healPlayer(p, q.heal * o.w, true) end
            if q.buff then
                local old = buffs[o.key]
                local n = q.stack and old and t < old.untilT and min(q.stack, (old.n or 1) + 1) or 1
                ES.addBuff(o.key, q.sec or 6, q.buff, o.w * n, q.name)
                buffs[o.key].n = n
            end
            if q.fn then q.fn(p, ctx, o.w) end
        end
    end
end
ES.fire = fire
function ES.procText(q, w)
    w = w or 1
    local on = { hit = q.gun and _L("\229\173\144\229\189\136\229\145\189\228\184\173\230\153\130", 2751) or q.blade and _L("\232\191\145\230\136\176\229\145\189\228\184\173\230\153\130", 2752) or _L("\230\173\166\229\153\168\229\145\189\228\184\173\230\153\130", 2753), kill = _L("\230\175\143\230\174\186\230\173\187\228\184\128\233\154\187\230\174\173\229\177\141", 2754), hurt = _L("\230\140\168\230\137\147\230\153\130", 2755), every = _L("\230\175\143 ", 2756) .. N(q.cd or 1) .. _L(" \231\167\146", 2757), death = _L("\231\128\149\230\173\187\230\153\130", 2758) }
    local t = (on[q.on] or "") .. (q.chance and q.chance < 1 and _L("\230\156\137 ", 2759) .. N(q.chance * 100) .. _L("% \229\185\190\231\142\135", 2760) or "")
    local d = {}
    if q.on == "aura" then return _L("\232\186\171\233\130\138 ", 2761) .. N(q.r) .. _L(" \230\160\188", 612) .. (q.dps and _L("\230\175\143\231\167\146\231\129\188\229\130\183 ", 2762) .. floor(q.dps * w * 100 + 0.5) or "") .. (q.st and (q.dps and _L("\239\188\140", 1792) or _L("\229\133\167\231\154\132\230\174\173\229\177\141", 2763)) .. _L("\233\153\132\229\184\182", 2764) .. (Z.StName[q.st] or q.st) or "") end
    if q.text then d[#d + 1] = q.text end
    if q.cast then d[#d + 1] = (q.castName and _L("\230\148\190\229\135\186", 5881) .. q.castName .. _L("\239\188\154", 916) or "") .. ES.skillText(q.cast, w) end
    if q.st then d[#d + 1] = _L("\233\153\132\229\138\160", 2766) .. (Z.StName[q.st] or q.st) .. " " .. N(q.sec or 4) .. _L(" \231\167\146", 2757) end
    if q.heal then d[#d + 1] = _L("\230\129\162\229\190\169 ", 2767) .. N(q.heal * w) .. _L(" \233\187\158\231\148\159\229\145\189", 2768) end
    if q.buff then d[#d + 1] = N(q.sec or 6) .. _L(" \231\167\146\229\133\167", 2769) .. ES.statText(q.buff, w) .. (q.stack and _L("\239\188\136\230\156\128\229\164\154\231\150\138 ", 2770) .. q.stack .. _L(" \229\177\164\239\188\137", 2771) or "") end
    if q.on == "death" then d[#d + 1] = _L("\229\133\141\230\173\187\228\184\128\230\172\161\228\184\166\229\155\158\230\187\191\231\148\159\229\145\189\239\188\140", 2772) .. floor((q.cd or 300) / 60 + 0.5) .. _L(" \229\136\134\233\144\152\229\190\140\230\137\141\232\131\189\229\134\141\232\167\184\231\153\188", 2773) end
    return t .. (q.on == "every" and _L("\232\135\170\229\139\149", 2774) or _L("\239\188\140", 1792)) .. table.concat(d, _L("\239\188\140", 1792)) .. (q.cd and q.cd > 0 and q.on ~= "every" and q.on ~= "death" and _L("\239\188\136\233\150\147\233\154\148 ", 2775) .. N(q.cd) .. _L(" \231\167\146\239\188\137", 2776) or "")
end

-- =====================================================================
-- \230\173\166\229\153\168\229\145\189\228\184\173
-- =====================================================================
-- OnHitZombie \229\156\168\230\137\163\232\161\128\228\185\139\229\137\141\232\167\184\231\153\188\239\188\154\229\133\136\232\168\152\228\184\139\232\161\128\233\135\143\239\188\140\228\184\139\228\184\128\229\185\128\231\156\139\229\175\166\233\154\155\230\142\137\228\186\134\229\164\154\229\176\145\239\188\140\229\134\141\230\140\137\229\138\160\230\136\144\232\163\156\228\184\138
local pend, pendN = {}, 0
local function onHit(z, who, part, w)
    if ES.phys and ES.phys.busy or who ~= ES.me() or not z or z:isDead() then return end
    local s = ES.sum
    local gun = w and w:isRanged()
    if not pend[z] then
        pendN = pendN + 1
        pend[z] = { hp = z:getHealth(), w = w, gun = gun, shove = who:isDoShove() and not who:isAimAtFloor(), cond = w and w:getCondition(), crit = false }
        local c = s.crit or 0
        if c > 0 and not pend[z].shove and ZombRandFloat(0, 1) < c then pend[z].crit = true end
    end
end
local afterHit = {}
local NUM = { "2147483647", "9999999999", "0x7FFFFFFF", "4294967295", "NaN", "1.#INF", "65535" }
local function settle(p)
    if pendN == 0 then return end
    local s = ES.sum
    local n = 0
    for z, o in pairs(pend) do n = n + 1; afterHit[n] = z end
    pendN = 0
    local first = true
    for i = 1, n do
        local z = afterHit[i]
        local o = pend[z]
        afterHit[i] = nil
        pend[z] = nil
        local dead = z:isDead()
        local lost = max(0, o.hp - (dead and 0 or z:getHealth()))
        local w = o.w
        local mul = 1 + (s.dmg or 0) + (o.gun and (s.ranged or 0) or (s.melee or 0))
        if o.crit then mul = mul * (1.8 + (s.critx or 0)) end
        local extra = lost * (mul - 1)
        if o.shove then lost, extra = 0, (s.fist or 0) end
        local total = lost + extra
        local me = { x = p:getX(), y = p:getY() }
        if s.onehit and not dead then
            local x, y, lv = z:getX(), z:getY(), z:getZ()
            FX.text(x, y, lv, NUM[ZombRand(#NUM) + 1], { 0.3, 1, 1 }, true); FX.burst(x, y, lv, 66, 170, { 0.6, 1, 1 }, 0.2); FX.wave(x, y, lv, 1.6, 0.25, 0.6, false, 60)
            dead = Z.hurt(z, 9999, { raw = true, quiet = true, src = me, down = true, push = 4.5 })
            total = 0
        elseif not dead and extra > 0.005 then
            dead = Z.hurt(z, extra, { raw = true, quiet = true, src = me, down = o.crit or ZombRandFloat(0, 1) < (s.knock or 0), push = o.crit and 1.2 or (s.knock or 0) > 0 and 1 or nil, dot = not o.crit and (s.knock or 0) == 0 })
        elseif not dead and not o.shove and ZombRandFloat(0, 1) < (s.knock or 0) then Z.down(z, me, 1.4) end
        if total > 0 and ES.hasAny() then
            FX.text(z:getX(), z:getY(), z:getZ(), (o.crit and _L("\230\154\180\230\147\138 ", 2777) or "") .. max(1, floor(total * 100)), o.crit and { 1, 0.45, 0.2 } or { 1, 1, 1 }, o.crit)
            if o.crit then FX.burst(z:getX(), z:getY(), z:getZ(), 66, 130, { 1, 0.6, 0.25 }, 0.2) end
        end
        if (s.steal or 0) > 0 and total > 0 then ES.healPlayer(p, min(20, total * 100 * s.steal), true) end
        if (s.cleave or 0) > 0 and not o.gun and total > 0 and first then
            for _, q in ipairs(Z.near(z:getX(), z:getY(), z:getZ(), 1.6, 8, true)) do
                if q.z ~= z and not pend[q.z] then Z.hurt(q.z, total * s.cleave, { raw = true, src = me, push = 0.5 }) end
            end
            FX.slash(z:getX(), z:getY(), z:getZ(), atan2(z:getY() - me.y, z:getX() - me.x), 240, S.wind, { life = 0.22 })
        end
        if w and first then
            if (s.nobreakw or ZombRandFloat(0, 1) < (s.durab or 0)) and o.cond and w:getCondition() < o.cond then w:setConditionNoSound(o.cond) end
        end
        if not o.shove then fire("hit", { z = z, gun = o.gun, dead = dead, dmg = total }) end
        first = false
    end
end
-- \233\150\139\228\186\134\228\184\128\230\167\141 / \230\143\174\228\186\134\228\184\128\228\184\139
local shot = nil
local function onSwing(who, w)
    if who ~= ES.me() then return end
    local s = ES.sum
    if w and not w:isRanged() and (s.aspd or 0) > 0 then who:setCombatSpeed(who:getCombatSpeed() * (1 + s.aspd)) end
    if w and w:isRanged() then shot = { w = w, n = w:getCurrentAmmoCount() } end
    if ES.onSwing then ES.onSwing(who, w) end
end
local function gunTick(p, dt)
    local s, w = ES.sum, p:getPrimaryHandItem()
    if not w or not instanceof(w, "HandWeapon") or not w:isRanged() then shot = nil; return end
    if s.infinite then
        if w:getCurrentAmmoCount() < w:getMaxAmmo() then w:setCurrentAmmoCount(w:getMaxAmmo()); if ES.mp then ES.send("ammo", { n = w:getMaxAmmo(), c = true }) end end
        if w:haveChamber() and not w:isRoundChambered() then w:setRoundChambered(true) end
        if w:isJammed() then w:setJammed(false) end
    elseif shot and shot.w == w and w:getCurrentAmmoCount() < shot.n then
        if (s.ammo or 0) > 0 and ZombRandFloat(0, 1) < s.ammo then w:setCurrentAmmoCount(shot.n); if ES.mp then ES.send("ammo", { n = shot.n }) end end
        shot = nil
    end
    local gm = getGameTime():getMultiplier() * 0.625
    if (s.recoil or 0) > 0 and p:getRecoilDelay() > 0 then p:setRecoilDelay(max(0, p:getRecoilDelay() - gm * s.recoil / (1 - min(0.95, s.recoil)))) end
    if (s.aim or 0) > 0 and p:isAiming() and p:getAimingDelay() > 0 then p:setAimingDelay(max(0, p:getAimingDelay() - gm * s.aim)) end
end

-- =====================================================================
-- \230\175\143\229\185\128\239\188\154\233\171\148\229\138\155\227\128\129\233\156\128\230\177\130\227\128\129\229\130\183\229\174\179\230\184\155\229\133\141......
-- =====================================================================
local last = {}
local lastHp, lastX, lastY = nil, nil, nil
local slow = 0
local function damp(st, id, cut, down)
    local v = st:get(CharacterStat[id])
    local o = last[id]
    if o and cut > 0 then
        local d = v - o
        if down then if d < 0 then v = o + d * (1 - cut); st:set(CharacterStat[id], v) end
        elseif d > 0 then v = o + d * (1 - cut); st:set(CharacterStat[id], v) end
    end
    last[id] = v
end
local function canStep(p, x, y)
    local a, b = p:getCurrentSquare(), getCell():getGridSquare(floor(x), floor(y), floor(p:getZ()))
    return a and b and (a == b or not a:isBlockedTo(b) and b:isFree(false) and b:hasFloor())
end
local nightLi, nightKey = nil, ""
local function nightLight(p, r)
    local key = r > 0 and floor(p:getX()) .. "," .. floor(p:getY()) .. "," .. floor(p:getZ()) .. "," .. r or ""
    if key == nightKey then return end
    if nightLi then getCell():removeLamppost(nightLi); nightLi = nil end
    nightKey = key
    if r > 0 then nightLi = IsoLightSource.new(floor(p:getX()), floor(p:getY()), floor(p:getZ()), 0.24, 0.30, 0.36, floor(r)); getCell():addLamppost(nightLi) end
end
-- \231\156\159\230\173\163\231\154\132\231\132\161\230\149\181\239\188\154\230\175\143\229\185\128\230\138\138\232\186\171\233\171\148\233\142\150\229\156\168\230\187\191\232\161\128\227\128\130\230\156\137\228\186\155\230\173\187\230\179\149\228\184\141\230\152\175\230\142\137\232\161\128\232\128\140\230\152\175\228\184\128\228\184\139\229\136\164\230\173\187\239\188\136\228\184\137\229\143\170\230\174\173\229\177\141\230\139\150\229\128\146\227\128\129\230\145\148\228\184\139\230\168\147\227\128\129\230\146\158\232\187\138\239\188\137\239\188\140\233\129\142\229\185\190\229\185\128\230\137\141\231\174\151\230\149\184\239\188\140\232\182\149\229\156\168\229\137\141\233\157\162\229\143\150\230\182\136
-- \232\161\128\233\135\143\233\142\150\239\188\154\230\175\143\229\128\139\233\131\168\228\189\141\231\154\132\232\161\128\233\135\143\232\168\173\230\136\144\228\184\128\232\144\172\227\128\130\233\129\138\230\136\178\230\137\163\232\161\128\230\152\175\227\128\140\229\133\136\230\184\155\239\188\140\229\134\141\229\164\190\229\155\158 0\239\189\158100\227\128\141\239\188\140\230\137\128\228\187\165\228\184\128\228\184\139\230\137\163\229\164\154\229\176\145\233\131\189\229\143\170\230\156\131\229\155\158\229\136\176 100\239\188\140\228\184\128\229\185\128\232\163\161\230\140\168\229\164\154\229\176\145\228\184\139\233\131\189\230\173\187\228\184\141\228\186\134
local BIG = 10000
local function lockBody(p, on)
    if ES.mp then return end
    local bd = p:getBodyDamage()
    local l = bd:getBodyParts()
    if on then
        for i = 0, l:size() - 1 do local q = l:get(i); if q:getHealth() < BIG then q:SetHealth(BIG) end end
        if p:getHealth() < BIG then p:setHealth(BIG) end
        bd:setOverallBodyHealth(100)
    else
        for i = 0, l:size() - 1 do local q = l:get(i); if q:getHealth() > 100 then q:SetHealth(100) end end
        if p:getHealth() > 1 then p:setHealth(1) end
    end
end
ES.lockBody = lockBody
local godOn, godT = false, 0
local function godTick(p)
    if not ES.sum.god then if godOn then godOn = false; if not p:isDead() then lockBody(p, false) end; if not ES.isSafe() and not (EndTrainer and EndTrainer.cheatOn and EndTrainer.cheatOn(p, "GodMod")) then p:setAvoidDamage(false) end; muzzle(p, false) end return end
    if p:isOnKillDone() then return end
    godOn = true
    local bd = p:getBodyDamage()
    if not p:avoidDamage() then p:setAvoidDamage(true) end
    local down = p:getActionStateName():lower() == "hitreaction-enddeath"
    if down or p:isDeathDragDown() or p:getHitReaction() == "EndDeath" then
        p:setBlockMovement(false)
        if p:getHitReaction() == "EndDeath" then p:setHitReaction("") end
        if p:isDeathDragDown() then p:setDeathDragDown(false) end
        if down then p:setOnFloor(true) end
        FX.text(p:getX(), p:getY(), p:getZ(), _L("\229\133\141\231\150\171", 2670), { 0.4, 1, 1 })
    end
    if bd:isInfected() then bd:RestoreToFullHealth() end
    lockBody(p, true)
    if p:isOnFire() then p:StopBurning() end
    local t = ES.clock()
    if t < godT then return end
    godT = t + 0.12
    muzzle(p, true)
    local l = bd:getBodyParts()
    for i = 0, l:size() - 1 do if l:get(i):HasInjury() then bd:RestoreToFullHealth(); lockBody(p, true); break end end
end
ES.godTick = godTick
-- \231\169\191\231\137\134\239\188\154\233\157\162\229\137\141\232\162\171\230\147\139\228\189\143\239\188\140\229\176\177\229\156\168\229\143\166\228\184\128\233\130\138\230\137\190\231\172\172\228\184\128\229\128\139\232\131\189\231\171\153\231\154\132\229\156\176\230\150\185
local clipT = 0
local function clipTick(p, t)
    if t < clipT or p:getVehicle() or p:isAiming() or not p:isPlayerMoving() then return end
    local fd = p:getForwardDirection()
    local fx, fy = fd:getX(), fd:getY()
    local x, y, lv = p:getX(), p:getY(), floor(p:getZ())
    local cur, cell = p:getCurrentSquare(), getCell()
    local a = cell:getGridSquare(floor(x + fx * 0.55), floor(y + fy * 0.55), lv)
    if not cur or not a or a == cur or not (cur:isBlockedTo(a) or not a:isFree(false)) then return end
    for k = 1, 5 do
        local tx, ty = x + fx * (0.5 + 0.6 * k), y + fy * (0.5 + 0.6 * k)
        local sq = cell:getGridSquare(floor(tx), floor(ty), lv)
        if sq and sq ~= cur and sq:isFree(false) and sq:hasFloor() then
            clipT = t + 0.25
            FX.ghost(x, y, lv, 0.4, { 0.2, 1, 1 }, 0, false, 0.7, true)
            ES.movePlayer(p, floor(tx) + 0.5, floor(ty) + 0.5)
            FX.screen(0.16, function(P, q) P.glitch = max(P.glitch, 0.5 * (1 - q)); P.split = max(P.split, 0.6 * (1 - q)) end)
            FX.sound("glitch")
            return
        end
    end
end
local cheated = function(id) return EndTrainer and EndTrainer.cheatOn and EndTrainer.cheatOn(ES.me(), id) end
ES.cheated = cheated
local recalcT, auraT, deathT, wearT = 0, 0, 0, 0
local function bodyTick(p, dt, t)
    if t >= recalcT then recalcT = t + 0.2; ES.recalc() end
    local s = ES.sum
    local bd, st = p:getBodyDamage(), p:getStats()
    settle(p)
    local mp = ES.mp                                -- \232\129\175\230\169\159\239\188\154\232\161\128\233\135\143\227\128\129\233\156\128\230\177\130\227\128\129\229\130\183\229\143\163\230\173\184\230\156\141\229\139\153\229\153\168\231\174\161\239\188\140\230\138\138\229\177\172\230\128\167\231\184\189\230\149\184\231\153\188\233\129\142\229\142\187\239\188\140\231\148\177\233\130\163\233\130\138\231\148\159\230\149\136
    if mp then
        ES.sendSum(t)
        if ES.boss() then local g = s.god == true or cheated("GodMod") == true; if g ~= ES.godMp then ES.godMp = g; p:setGodMod(g); sendPlayerExtraInfo(p) end end
    elseif s.god or godOn then godTick(p) end
    if s.noclip then clipTick(p, t) end
    record(p, t)
    gunTick(p, dt)
    -- \230\142\137\232\161\128\239\188\154\232\173\183\233\171\148\227\128\129\230\184\155\229\130\183\227\128\129\233\150\131\233\129\191\227\128\129\229\143\141\229\130\183
    local hp = bd:getOverallBodyHealth()
    local safe = t < safeUntil
    if safe then
        if hp < safeHp - 0.05 and not mp then addHealth(bd, safeHp - hp); hp = bd:getOverallBodyHealth() end
        if not p:avoidDamage() then p:setAvoidDamage(true) end
        if p:getHitReaction() == "EndDeath" then p:setHitReaction("") end
        if p:isDeathDragDown() then p:setDeathDragDown(false) end
        muzzle(p, true)
    elseif safeUntil > 0 then
        safeUntil = 0
        if not cheated("GodMod") and not s.god then p:setAvoidDamage(false) end
        if not s.god then muzzle(p, false) end
    end
    if lastHp and hp < lastHp - 0.05 and not safe then
        local lost = lastHp - hp
        if (s.guard or 0) > 0 and not mp then addHealth(bd, lost * s.guard); hp = bd:getOverallBodyHealth() end
        if lost > 1.5 then
            local near = Z.near(p:getX(), p:getY(), p:getZ(), 1.5, 4, true)
            if (s.thorns or 0) > 0 then for _, o in ipairs(near) do Z.hurt(o.z, s.thorns, { src = { x = p:getX(), y = p:getY() }, c = { 1, 0.5, 0.3 } }) end end
            fire("hurt", { z = near[1] and near[1].z, lost = lost })
        end
    end
    -- \233\150\131\233\129\191\239\188\154\233\154\168\230\153\130\230\140\137\229\185\190\231\142\135\230\143\155\227\128\140\230\156\137\231\137\153 / \230\178\146\231\137\153\227\128\141\239\188\140\229\146\172\228\184\138\228\190\134\231\154\132\233\130\163\228\184\128\228\184\139\229\176\177\231\173\137\230\150\188\230\140\137\233\128\153\229\128\139\229\185\190\231\142\135\232\144\189\231\169\186
    if not safe and (s.dodge or 0) > 0 and t >= deathT then
        deathT = t + 0.15
        for _, o in ipairs(Z.near(p:getX(), p:getY(), p:getZ(), 2.2, 8, true)) do
            if o.z:getTarget() == p then
                local on = ZombRandFloat(0, 1) < s.dodge
                if on and not o.z:isNoTeeth() then o.z:setNoTeeth(true); muzzled[o.z] = true elseif not on and muzzled[o.z] then o.z:setNoTeeth(false); muzzled[o.z] = nil end
            end
        end
    end
    -- \230\139\150\229\128\146\239\188\154\229\142\159\231\137\136\232\163\161\228\184\137\229\143\170\228\187\165\228\184\138\228\184\128\232\181\183\230\146\178\228\184\138\228\190\134\229\176\177\231\155\180\230\142\165\229\136\164\230\173\187\239\188\140\229\146\140\232\161\128\233\135\143\230\178\146\233\151\156\231\179\187\227\128\130\230\139\150\228\184\141\229\128\146\231\154\132\228\186\186\229\143\141\233\129\142\228\190\134\230\138\138\229\174\131\229\128\145\229\133\168\233\131\168\233\156\135\233\150\139
    if s.nodrag and not safe and not p:isDead() and (p:isDeathDragDown() or p:getHitReaction() == "EndDeath") then
        p:setBlockMovement(false)
        if p:getHitReaction() == "EndDeath" then p:setHitReaction("") end
        if p:isDeathDragDown() then p:setDeathDragDown(false) end
        if p:getActionStateName():lower() == "hitreaction-enddeath" then p:setOnFloor(true) end
        local x, y, z = p:getX(), p:getY(), p:getZ()
        for _, o in ipairs(Z.near(x, y, z, 2, 10, true)) do Z.down(o.z, { x = x, y = y }, 1.2) end
        FX.ring(x, y, z, 0.2, 2.4, 0.4, { 1, 0.85, 0.5 }, 2, 0.9); FX.sound("impact", x, y, z)
        FX.text(x, y, z, _L("\230\139\150\228\184\141\229\128\146", 2778), { 1, 0.85, 0.5 })
    end
    -- \231\128\149\230\173\187\228\191\157\229\145\189
    local dying = hp < 12 or p:isDeathDragDown() or p:getHitReaction() == "EndDeath"
    if dying and not safe and not p:isDead() then
        for i = 1, #procs do
            local o = procs[i]
            if o.q.on == "death" and t >= (ready[o.key] or 0) then
                ready[o.key] = t + (o.q.cd or 300)
                if mp then ES.send("heal", { n = 100, c = 3 }) else bd:RestoreToFullHealth(); p:setHealth(1) end
                p:setBlockMovement(false)
                if p:getHitReaction() == "EndDeath" then p:setHitReaction("") end
                if p:isDeathDragDown() then p:setDeathDragDown(false) end
                if p:getActionStateName():lower() == "hitreaction-enddeath" then p:setOnFloor(true) end
                if not mp then ES.cureVirus(p) end
                ES.safeFor(4)
                FX.text(p:getX(), p:getY(), p:getZ(), o.q.word or _L("\230\182\133\230\167\131", 2779), { 1, 0.8, 0.3 }, true)
                if o.q.cast then ES.castDef(o.q.cast, p, o.w, { x = p:getX(), y = p:getY(), auto = true }) end
                hp = 100
                break
            end
        end
    end
    if (s.regen or 0) > 0 and hp < 100 and not p:isDead() and not mp then addHealth(bd, s.regen * dt); hp = bd:getOverallBodyHealth() end
    lastHp = hp
    if safe then safeHp = max(safeHp, hp) end
    -- \230\145\148\232\144\189
    if (s.nofall or (s.fall or 0) > 0) and p:isbFalling() then
        if s.nofall then p:setLastFallSpeed(min(p:getLastFallSpeed(), 1.2)) else p:setLastFallSpeed(p:getLastFallSpeed() * (1 - s.fall * min(1, dt * 6))) end
    end
    -- \232\183\145\229\190\151\229\191\171\239\188\154\230\138\138\233\128\153\228\184\128\229\185\128\229\175\166\233\154\155\232\181\176\231\154\132\232\183\175\229\134\141\229\164\154\232\181\176\228\184\128\233\187\158
    local x, y = p:getX(), p:getY()
    if (s.speed or 0) > 0 and lastX and p:isPlayerMoving() and not p:getVehicle() then
        local dx, dy = x - lastX, y - lastY
        local d = dx * dx + dy * dy
        if d > 0.000001 and d < 0.09 then
            local nx, ny = x + dx * s.speed, y + dy * s.speed
            if canStep(p, nx, ny) then
                p:setX(nx); p:setY(ny); p:setLastX(nx); p:setLastY(ny); p:setNextX(nx); p:setNextY(ny)
                x, y = nx, ny
            end
        end
    end
    lastX, lastY = x, y
    -- \233\171\148\229\138\155\229\146\140\233\156\128\230\177\130
    if mp then
    elseif s.notire then if st:get(CharacterStat.ENDURANCE) < 1 then st:set(CharacterStat.ENDURANCE, 1) end
    else
        local e, o = st:get(CharacterStat.ENDURANCE), last.ENDURANCE
        if o then
            if e < o and (s.stamina or 0) > 0 then e = o + (e - o) * (1 - s.stamina); st:set(CharacterStat.ENDURANCE, e)
            elseif e > o and (s.endreg or 0) > 0 then e = min(1, e + (e - o) * s.endreg); st:set(CharacterStat.ENDURANCE, e) end
        end
        last.ENDURANCE = e
    end
    if not mp then
    if s.nofood then st:set(CharacterStat.HUNGER, 0); st:set(CharacterStat.THIRST, 0)
    else damp(st, "HUNGER", s.hunger or 0); damp(st, "THIRST", s.thirst or 0) end
    if s.nosleep then st:set(CharacterStat.FATIGUE, 0) else damp(st, "FATIGUE", s.fatigue or 0) end
    damp(st, "STRESS", s.stress or 0); damp(st, "PANIC", s.panic or 0); damp(st, "PAIN", s.pain or 0)
    damp(st, "BOREDOM", s.mood or 0); damp(st, "UNHAPPINESS", s.mood or 0)
    end
    -- \228\184\139\233\157\162\233\128\153\228\186\155\229\141\138\231\167\146\231\156\139\228\184\128\230\172\161\229\176\177\229\164\160
    if t < slow then return end
    local gap = 0.5
    slow = t + gap
    local l = bd:getBodyParts()
    local wound = (s.wound or 0) * gap * 0.02
    if not mp then
    if s.nobleed or s.noinfect or s.nobreak or wound > 0 then
        for i = 0, l:size() - 1 do
            local b = l:get(i)
            if s.nobleed and b:bleeding() then b:setBleedingTime(0); b:setBleeding(false) end
            if s.noinfect and b:isInfectedWound() then b:setInfectedWound(false); b:setWoundInfectionLevel(0) end
            if s.nobreak and b:getFractureTime() > 0 then b:setFractureTime(0) end
            if wound > 0 and b:HasInjury() then
                if b:getScratchTime() > 0 then b:setScratchTime(max(0, b:getScratchTime() - wound * 10)) end
                if b:getCutTime() > 0 then b:setCutTime(max(0, b:getCutTime() - wound * 10)) end
                if b:getBiteTime() > 0 then b:setBiteTime(max(0, b:getBiteTime() - wound * 10)) end
                if b:getDeepWoundTime() > 0 then b:setDeepWoundTime(max(0, b:getDeepWoundTime() - wound * 10)) end
                if b:getBurnTime() > 0 then b:setBurnTime(max(0, b:getBurnTime() - wound * 10)) end
                if b:getFractureTime() > 0 then b:setFractureTime(max(0, b:getFractureTime() - wound * 10)) end
                if b:getStitchTime() > 0 and b:getStitchTime() < 50 then b:setStitchTime(min(50, b:getStitchTime() + wound * 10)) end
            end
        end
    end
    if s.novirus and (bd:isInfected() or st:get(CharacterStat.ZOMBIE_INFECTION) > 0) then ES.cureVirus(p) end
    if s.nopoison then st:set(CharacterStat.POISON, 0); st:set(CharacterStat.FOOD_SICKNESS, 0) end
    if s.god then st:set(CharacterStat.SICKNESS, 0); st:set(CharacterStat.DISCOMFORT, 0); st:set(CharacterStat.INTOXICATION, 0); st:set(CharacterStat.WETNESS, 0) end
    if s.cold then
        if bd:isHasACold() then bd:setHasACold(false) end
        bd:setCatchACold(0)
        if st:get(CharacterStat.TEMPERATURE) < 36.6 then st:set(CharacterStat.TEMPERATURE, 36.8) end
    end
    if s.heat and st:get(CharacterStat.TEMPERATURE) > 37.4 then st:set(CharacterStat.TEMPERATURE, 37.1) end
    end
    if s.fit and not mp then local nu = p:getNutrition(); local w = nu:getWeight(); if abs(w - 80) > 0.2 then nu:setWeight(w + (w < 80 and 0.05 or -0.05)) end end
    -- \232\178\160\233\135\141\239\188\154\229\143\170\232\168\152\232\135\170\229\183\177\229\138\160\228\186\134\229\164\154\229\176\145\239\188\140\229\136\165\231\154\132\229\156\176\230\150\185\230\148\185\228\186\134\229\142\159\229\128\188\228\185\159\228\184\141\230\156\131\228\186\130\227\128\130\233\129\138\230\136\178\229\173\152\230\170\148\228\184\141\229\173\152\233\128\153\229\128\139\229\159\186\230\149\184\239\188\140\230\137\128\228\187\165\233\128\153\229\128\139\232\168\152\233\140\132\228\185\159\228\184\141\229\173\152\239\188\140\230\175\143\230\172\161\233\128\178\233\129\138\230\136\178\233\135\141\230\150\176\229\138\160
    if ES.carryP ~= p then ES.carryP, ES.carryN = p, 0 end
    -- \233\129\138\230\136\178\230\156\128\229\190\140\230\156\131\228\185\152\228\184\138\229\138\155\233\135\143\231\154\132\229\128\141\230\149\184\239\188\140\229\133\136\233\153\164\230\142\137\239\188\140\232\170\170\229\165\189\229\138\160\229\185\190\229\133\172\230\150\164\229\176\177\230\152\175\229\185\190\229\133\172\230\150\164
    local want = floor((s.carry or 0) / max(0.2, p:getWeightMod() * p:getMaxWeightDelta()) + 0.5)
    if want ~= ES.carryN and p:getMaxWeightBase() < 9000 then
        p:setMaxWeightBase(p:getMaxWeightBase() - ES.carryN + want)
        ES.carryN = want
    end
    -- \233\154\177\229\140\191\239\188\154\233\155\162\229\190\151\233\129\160\231\154\132\232\170\141\228\184\141\229\135\186\228\189\160
    if s.hide or (s.stealth or 0) > 0 then
        local r = s.hide and 0 or 20 * (1 - s.stealth)
        for _, o in ipairs(Z.all()) do
            if o.z:getTarget() == p then
                local dx, dy = o.x - x, o.y - y
                if dx * dx + dy * dy > r * r then o.z:setTarget(nil) end
            end
        end
    end
    if not s.dodge and not safe and not s.god then muzzle(p, false) end
    nightLight(p, (s.vision or 0) > 0 and (getGameTime():getNight() > 0.25 or p:getCurrentSquare() and p:getCurrentSquare():isInARoom()) and min(14, s.vision) or 0)
    fire("every")
    -- \229\133\137\231\146\176
    for i = 1, #procs do
        local o = procs[i]
        local q = o and o.q
        if q and q.on == "aura" then
            local sty = S[q.sty] or S.force
            local z = p:getZ()
            for _, n in ipairs(Z.near(x, y, z, q.r, nil, true)) do
                if q.dps then Z.hurt(n.z, q.dps * gap * o.w, { dot = true, src = { x = x, y = y }, c = sty.k }) end
                if q.st and not n.z:isDead() then Z.give(n.z, q.st, 1.4, o.w) end
            end
            for _ = 1, 2 do
                local a, r = rnd(0, TAU), q.r * rnd(0.5, 1)
                if sty.flame then FX.flame(x + cos(a) * r, y + sin(a) * r, z, sty, rnd(50, 85), 0.6)
                elseif sty.elec then FX.arc({ x = x + cos(a) * r, y = y + sin(a) * r, z = z }, { x = x + cos(a + 0.9) * r, y = y + sin(a + 0.9) * r, z = z }, sty, 20, 0.18, rnd(5, 90), rnd(5, 90))
                else FX.bits(x + cos(a) * r, y + sin(a) * r, z, sty, { n = 2, sp = 0.4, vz = 60, g = 10, up = 10, size = 15, life = 1 }) end
                if sty.mist then FX.mist(x + cos(a) * r, y + sin(a) * r, z, sty.mist, 120, 1, 0.28) end
            end
        end
    end
end
ES.onTick = bodyTick
ES.bodyTick = bodyTick

-- =====================================================================
-- \230\147\138\230\174\186\227\128\129\231\182\147\233\169\151\227\128\129\230\144\156\229\136\174\227\128\129\229\129\154\228\186\139\233\128\159\229\186\166\227\128\129\230\143\155\229\189\136
-- =====================================================================
function ES.onKill(z, o)
    local s = ES.sum
    if (s.killheal or 0) > 0 then ES.healPlayer(ES.me(), s.killheal, true) end
    fire("kill", { z = z })
    if ES.onKillXp then ES.onKillXp(z) end
end
local mine = {}
local function onDead(z)
    if not instanceof(z, "IsoZombie") then return end
    -- \230\138\128\232\131\189\230\174\186\231\154\132\229\156\168 Z.kill \232\163\161\229\183\178\231\182\147\231\174\151\233\129\142\239\188\155\233\128\153\232\163\161\229\143\170\231\174\161\230\173\166\229\153\168\230\137\147\230\173\187\231\154\132
    if z:getAttackedBy() == ES.me() and pend[z] then ES.onKill(z, {}) end
end
local xpBusy = false
-- \232\170\170\229\165\189\229\164\154\229\176\145\231\182\147\233\169\151\229\176\177\231\181\166\229\164\154\229\176\145\239\188\140\228\184\141\229\134\141\228\185\152\227\128\140\231\141\178\229\190\151\231\182\147\233\169\151\227\128\141\231\154\132\229\138\160\230\136\144
function ES.giveXp(who, perk, n) if ES.mp then ES.send("xp", { l = { { perk:getId(), n } } }); return end xpBusy = true; who:getXp():AddXP(perk, n, false, false, false, false); xpBusy = false end
local function onXp(who, perk, n)
    local m = ES.sum.xp or 0
    if xpBusy or m <= 0 or who ~= ES.me() or not n or n <= 0 then return end
    xpBusy = true
    who:getXp():AddXP(perk, n * m, false, false, false, false)
    xpBusy = false
end
local function onFill(room, kind, box)
    local c = ES.sum.loot or 0
    if c <= 0 or not box then return end
    local l = box:getItems()
    if l:size() == 0 or ZombRandFloat(0, 1) >= c then return end
    local it = l:get(ZombRand(l:size()))
    if not instanceof(it, "InventoryContainer") then box:AddItem(it:getFullType()) end
end
if ISBaseTimedAction and not ES.adjust0 then
    ES.adjust0 = ISBaseTimedAction.adjustMaxTime
    ISBaseTimedAction.adjustMaxTime = function(self, n)
        local r = ES.adjust0(self, n)
        local a = ES.sum and ES.sum.act or 0
        if r and r > 1 and a > 0 and self.character == ES.me() then return max(1, r / (1 + a)) end
        return r
    end
end
if ISReloadWeaponAction and not ES.reload0 then
    ES.reload0 = ISReloadWeaponAction.setReloadSpeed
    ISReloadWeaponAction.setReloadSpeed = function(c, rack)
        ES.reload0(c, rack)
        local a = ES.sum and ES.sum.reload or 0
        if a > 0 and c == ES.me() then c:setVariable("ReloadSpeed", c:getVariableFloat("ReloadSpeed", 1) * (1 + a)) end
    end
end

-- =====================================================================
-- \230\132\159\231\159\165\239\188\154\233\154\148\231\137\134\233\161\175\231\164\186\230\174\173\229\177\141\231\154\132\228\189\141\231\189\174
-- =====================================================================
local function drawSense()
    local r = ES.sum.sense or 0
    local p = ES.me()
    if r <= 0 or not p then return end
    local t = FX.time()
    local x, y, lv = p:getX(), p:getY(), p:getZ()
    for _, o in ipairs(Z.all()) do
        local dx, dy = o.x - x, o.y - y
        local d = dx * dx + dy * dy
        if d <= r * r and d > 2 and not o.pal then
            local a = o.z:getAlpha(0)
            if a < 0.6 or abs(o.lv - lv) > 0.9 then          -- \229\143\170\230\168\153\231\156\139\228\184\141\232\166\139\231\154\132
                local sx, sy = FX.at(o.x, o.y, o.lv, 0)
                local q = 0.5 + 0.2 * sin(t * 3 + o.x)
                FX.spr(T.human, sx, sy + 6, 66, 128, 0, 1, 0.30, 0.22, q * 0.85, 0, 1)
                FX.spr(T.glow, sx, sy - 52, 110, 150, 0, 1, 0.2, 0.15, q * 0.35)
            end
        end
    end
end
local senseAct = nil
function ES.senseTick()
    if (ES.sum.sense or 0) > 0 then
        if not senseAct or senseAct.dead then senseAct = FX.add({ life = 8, w1 = ES.guard(_L("\230\132\159\231\159\165", 2780), drawSense) }) end
    elseif senseAct then FX.stop(senseAct, 0.1); senseAct = nil end
end

-- =====================================================================
-- \230\134\145\231\169\186\233\128\160\231\137\169\227\128\129\229\150\154\233\134\146\229\177\141\233\171\148
-- =====================================================================
local function give(p, id, n) if ES.mp then ES.send("give", { l = { { id, n or 1 } } }); return end for _ = 1, n or 1 do p:getInventory():AddItem(id) end end
function ES.createThings(p, what, w)
    local inv, said = p:getInventory(), {}
    if what == "ammo" or what == "all" then
        local g = p:getPrimaryHandItem()
        if g and instanceof(g, "HandWeapon") and g:isRanged() then
            local at = g:getAmmoType()
            local id = at and at:getItemKey()
            if id then give(p, id, floor(30 * w)); said[#said + 1] = floor(30 * w) .. _L(" \231\153\188\229\189\136\232\151\165", 2781) end
            g:setCurrentAmmoCount(g:getMaxAmmo())
            if g:haveChamber() then g:setRoundChambered(true) end
            if g:isJammed() then g:setJammed(false) end
        elseif what == "ammo" then ES.say(p, _L("\230\137\139\228\184\138\230\178\146\230\156\137\230\167\141", 192), false); return false end
    end
    if ES.mp and (what == "repair" or what == "all") then ES.send("fix"); if what == "repair" then return true end end
    if (what == "repair" or what == "all") and not ES.mp then
        local n = 0
        local function fix(it) if it and it:getConditionMax() > 0 and it:getCondition() < it:getConditionMax() then it:setCondition(it:getConditionMax()); n = n + 1 end
            if it and it:hasSharpness() then it:applyMaxSharpness() end end
        fix(p:getPrimaryHandItem()); fix(p:getSecondaryHandItem())
        local wn = p:getWornItems()
        for i = 0, wn:size() - 1 do
            local it = wn:getItemByIndex(i)
            fix(it)
            if it and instanceof(it, "Clothing") and it:getHolesNumber() > 0 then it:fullyRestore() end
        end
        said[#said + 1] = _L("\232\163\157\229\130\153\230\129\162\229\190\169\229\166\130\230\150\176", 2782)
    end
    if what == "food" or what == "all" then
        for _, id in ipairs({ "Base.Steak", "Base.Bread", "Base.Apple", "Base.Cheese" }) do give(p, id, 1) end
        give(p, "Base.WaterBottle", 2); said[#said + 1] = _L("\233\163\159\231\137\169\229\146\140\230\176\180", 2783)
    end
    if what == "medical" or what == "all" then
        give(p, "Base.Bandage", 4); give(p, "Base.Disinfectant", 1); give(p, "Base.SutureNeedle", 3); give(p, "Base.Antibiotics", 1); give(p, "Base.Pills", 1); said[#said + 1] = _L("\233\134\171\231\153\130\231\148\168\229\147\129", 2784)
    end
    if what == "weapon" then
        local it = ES.makeWeapon and ES.makeWeapon(p, w)
        if not it then return false end
        said[#said + 1] = it:getName()
    end
    ES.say(p, _L("\233\128\160\229\135\186\228\186\134\239\188\154", 2785) .. table.concat(said, _L("\227\128\129", 70)))
    if ISInventoryPage then ISInventoryPage.renderDirty = true end
end
function ES.raiseDead(c, x, y, r, n, sec)
    local got, z = 0, floor(c.z)
    local spots = {}
    for ix = floor(x - r), floor(x + r) do for iy = floor(y - r), floor(y + r) do
        local sq = got < n and getCell():getGridSquare(ix, iy, z)
        if sq then
            local l = sq:getDeadBodys()
            for i = l:size() - 1, 0, -1 do
                local b = l:get(i)
                if got < n and not b:isAnimal() and not b:isSkeleton() then
                    got = got + 1
                    spots[#spots + 1] = { b:getX(), b:getY() }
                    FX.pillar(b:getX(), b:getY(), z, 60, 300, 0.8, c.S); FX.bits(b:getX(), b:getY(), z, c.S, { n = 5, sp = 1, vz = 150, size = 20 })
                    b:reanimateNow()
                end
            end
        end
    end end
    if got > 0 then
        -- \229\177\141\233\171\148\233\129\142\228\184\128\230\156\131\229\133\146\230\137\141\231\171\153\232\181\183\228\190\134\239\188\154\231\171\153\232\181\183\228\190\134\231\154\132\233\131\189\231\174\151\228\189\160\231\154\132
        ES.every(0.5, 8, function()
            for _, q in ipairs(spots) do for _, o in ipairs(Z.near(q[1], q[2], z, 1.2, 3)) do
                local s = Z.status[o.z]
                if not (s and s.charm) then Z.give(o.z, "charm", sec, c.w * 1.6); o.z:setTarget(nil) end
            end end
        end)
    end
    return got
end

-- =====================================================================
-- \230\142\165\228\184\138\233\129\138\230\136\178
-- =====================================================================
ES.hasAny = ES.hasAny or function() return ES.hasPower and ES.hasPower() or false end
if ES.bodyHooks then for ev, fn in pairs(ES.bodyHooks) do Events[ev].Remove(fn) end end
ES.bodyHooks = { OnPlayerUpdate = ES.guard(_L("\233\142\150\232\161\128", 2786), function(p) if p == ES.me() and ES.sum.god then godTick(p) end end),
    OnSave = ES.guard(_L("\229\173\152\230\170\148\229\137\141\233\130\132\229\142\159\232\161\128\233\135\143", 2787), function() local p = ES.me(); if p and godOn and not p:isDead() then lockBody(p, false) end end), OnHitZombie = ES.guard(_L("\229\145\189\228\184\173", 2788), onHit), OnWeaponSwing = ES.guard(_L("\230\143\174\229\139\149", 2789), onSwing), OnZombieDead = ES.guard(_L("\230\147\138\230\174\186", 2790), onDead), AddXP = ES.guard(_L("\231\182\147\233\169\151", 1341), onXp), OnFillContainer = ES.guard(_L("\230\144\156\229\136\174", 2404), onFill) }
for ev, fn in pairs(ES.bodyHooks) do Events[ev].Add(fn) end
