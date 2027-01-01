-- =====================================================================
--  \232\182\133\232\131\189\229\138\155 \194\183 \229\188\183\229\140\150\232\151\165\229\138\145\239\188\154F \231\180\154\229\136\176\231\165\158\231\180\154\239\188\140\230\175\143\231\180\154\229\136\134 - / \230\153\174\233\128\154 / +
--  \229\150\157\228\184\139\229\142\187\230\176\184\228\185\133\232\174\138\229\188\183\227\128\130\231\173\137\231\180\154\232\182\138\233\171\152\239\188\140\229\188\183\229\140\150\231\154\132\231\168\174\233\161\158\232\182\138\229\164\154\227\128\129\230\149\184\229\128\188\232\182\138\229\164\167\239\188\155\233\171\152\231\180\154\231\154\132\233\130\132\230\156\131\231\155\180\230\142\165\230\143\144\229\141\135\229\142\159\231\137\136\230\138\128\232\131\189
--  \229\144\140\228\184\128\231\180\154\231\172\172\228\184\128\231\147\182 10 \230\136\144\232\151\165\230\149\136\239\188\140\231\172\172\228\186\140\231\147\182 5 \230\136\144\239\188\140\229\190\128\229\190\140\230\175\143\231\147\182\229\134\141\230\184\155\229\141\138\239\188\155\231\173\137\231\180\154\232\182\138\228\189\142\232\182\138\229\174\185\230\152\147\229\143\151\229\130\183\227\128\130\233\135\142\229\164\150\229\143\170\230\156\137 F \231\180\154\239\188\140\229\185\190\231\142\135\229\190\136\228\189\142\239\188\140\229\133\182\228\187\150\231\173\137\231\180\154\229\143\170\230\156\137\228\191\174\230\148\185\229\153\168\232\131\189\231\181\166
--  \230\153\174\233\128\154\228\186\186\228\185\159\232\131\189\229\150\157\239\188\140\229\146\140\232\182\133\232\131\189\229\138\155\228\186\146\228\184\141\229\189\177\233\159\191
--  Project Zomboid B42 -- \229\150\174\230\169\159\227\128\129\232\129\175\230\169\159\233\131\189\232\131\189\231\148\168
-- =====================================================================
local ES = Esper
if not ES or not ES.ui or not ES.weapon then return end
local FX, U, S = ES.fx, ES.ui, ES.fx.S
local floor, max, min, ceil = math.floor, math.max, math.min, math.ceil
local FS, FM, FL = UIFont.Small, UIFont.Medium, UIFont.Large
local PT = {}
ES.potion = PT
local function N(v) v = floor(v * 10 + 0.5) / 10; return tostring(v) end

-- =====================================================================
-- \230\149\184\229\128\188
-- =====================================================================
PT.Keys = { "F", "E", "D", "C", "B", "A", "S", "N", "L", "G" }          -- N \233\157\158\229\135\161 L \229\130\179\232\170\170 G \231\165\158\231\180\154
local MAX = #PT.Keys
local TIER = {}
for t, k in ipairs(PT.Keys) do TIER["Base.EsperPotion" .. k] = t end
-- \230\140\137\233\160\134\229\186\143\239\188\154F \231\180\154\229\143\170\229\188\183\229\140\150\229\137\141\228\184\137\230\168\163\239\188\140\231\173\137\231\180\154\232\182\138\233\171\152\229\190\128\229\190\140\229\138\160\229\190\151\232\182\138\229\164\154\239\188\140\231\165\158\231\180\154\229\133\168\233\131\168\233\131\189\230\156\137\227\128\130\231\172\172\228\186\140\229\128\139\230\149\184\230\152\175 F \231\180\154\228\184\128\231\147\182\229\138\160\229\164\154\229\176\145
local LIST = {
    { "melee", 0.03 }, { "carry", 1 }, { "stamina", 0.03 }, { "speed", 0.01 }, { "guard", 0.014 }, { "aspd", 0.012 }, { "ranged", 0.03 }, { "act", 0.03 },
    { "fist", 0.03 }, { "reload", 0.025 }, { "endreg", 0.03 }, { "xp", 0.025 }, { "crit", 0.008 }, { "aim", 0.025 }, { "recoil", 0.014 }, { "fall", 0.025 },
    { "critx", 0.03 }, { "dodge", 0.006 }, { "knock", 0.012 }, { "loot", 0.012 }, { "regen", 0.016 }, { "wound", 0.05 }, { "skill", 0.02 }, { "cdr", 0.009 }, { "sense", 0.4 }, { "steal", 0.005 },
}
local COUNT = { 3, 5, 8, 11, 14, 18, 23, 24, 25, 26 }                 -- \230\175\143\231\180\154\229\188\183\229\140\150\229\185\190\230\168\163
PT.Count = COUNT
local POWER = { 5, 8, 11, 15, 20, 27, 36, 44, 52, 62 }                 -- \231\172\172\228\184\128\231\147\182\231\181\166\229\185\190\228\187\189
local SUB = { 0.8, 1, 1.3 }
local DOSE = { 1, 0.5, 0.25, 0.125, 0.0625 }                         -- \229\144\140\228\184\128\231\180\154\231\172\172\229\185\190\231\147\182\230\156\137\229\185\190\230\136\144\232\151\165\230\149\136\239\188\155\229\150\157\229\174\140\233\128\153\228\186\155\239\188\140\232\186\171\233\171\148\229\176\177\229\174\140\229\133\168\233\129\169\230\135\137\228\186\134
PT.Max = #DOSE
-- \229\183\178\231\182\147\229\150\157\233\129\142 n \231\147\182\229\144\140\228\184\128\231\180\154\231\154\132\239\188\140\228\184\139\228\184\128\231\147\182\230\156\137\229\185\190\230\136\144\239\188\1360\239\189\1581\239\188\137
function PT.dose(n) if ES.conf().potFree then return 1 end return DOSE[n + 1] or 0 end
function PT.cheng(w) return EndLang.en and N(w * 100) .. "%" or N(w * 10) .. " \230\136\144" end
local CUT = { stamina = true, guard = true, recoil = true, fall = true, cdr = true }
local CAP = { guard = 0.85, cdr = 0.6, dodge = 0.6, crit = 0.8, recoil = 0.9, stamina = 0.95, fall = 0.95, speed = 1.5, steal = 0.3, loot = 1, knock = 1, regen = 3 }
-- \229\138\160\229\164\154\229\176\145\239\188\154{ \229\177\172\230\128\167 = \230\149\184\229\128\188 }\227\128\130w = \229\185\190\230\136\144\232\151\165\230\149\136\239\188\1361 = 10 \230\136\144\239\188\137
function PT.stats(t, s, w)
    local o = {}
    local k = POWER[t] * SUB[s or 2] * (w or 1) * (ES.conf().potMul or 1)
    for i = 1, COUNT[t] do
        local q = LIST[i]
        o[q[1]] = CUT[q[1]] and 1 - (1 - q[2]) ^ k or q[2] * k          -- \230\184\155\229\176\145\233\161\158\231\154\132\230\140\137\230\175\148\228\190\139\231\150\138\239\188\140\228\184\141\230\156\131\229\136\176 100%
    end
    return o
end
-- \231\155\180\230\142\165\230\143\144\229\141\135\231\154\132\229\142\159\231\137\136\230\138\128\232\131\189\239\188\154C\227\128\129B \231\180\154\231\183\180\232\186\171\233\171\148\239\188\140A \231\180\154\231\183\180\230\137\128\230\156\137\230\136\176\233\172\165\230\138\128\232\131\189\239\188\140S \231\180\154\228\187\165\228\184\138\233\128\163\231\148\159\230\180\187\230\138\128\232\131\189\228\184\128\232\181\183\230\188\178
local BODY = { "Strength", "Fitness" }
local FIGHT = { "Strength", "Fitness", "Axe", "Blunt", "SmallBlunt", "LongBlade", "SmallBlade", "Spear", "Maintenance", "Aiming", "Reloading", "Sprinting", "Lightfoot", "Nimble", "Sneak" }
local GAIN = { [4] = 1, [5] = 1, [6] = 1, [7] = 1, [8] = 2, [9] = 2, [10] = 3 }
local BODYXP = { 2500, 5000, 10000 }
function PT.perkText(t, s, w)
    w = w or 1
    if t <= 3 then return _L("\229\138\155\233\135\143\229\146\140\233\171\148\232\131\189\229\144\132\229\190\151 ", 3670) .. floor(BODYXP[t] * w + 0.5) .. _L(" \233\187\158\231\182\147\233\169\151", 3671) end
    return (t <= 5 and _L("\229\138\155\233\135\143\227\128\129\233\171\148\232\131\189", 3672) or t == 6 and _L("\229\138\155\233\135\143\227\128\129\233\171\148\232\131\189\229\146\140\229\133\168\233\131\168\230\136\176\233\172\165\230\138\128\232\131\189", 3673) or _L("\230\137\128\230\156\137\230\138\128\232\131\189", 3674)) .. _L("\229\144\132\229\141\135 ", 3675) .. N((GAIN[t] + (s == 3 and 1 or 0)) * w) .. _L(" \231\180\154", 5894)
end
local function perks(p, t, s, w)
    local xp = p:getXp()
    if ES.mp then                                      -- \232\129\175\230\169\159\239\188\154\231\182\147\233\169\151\231\148\177\230\156\141\229\139\153\229\153\168\229\138\160
        local l = {}
        local function put(k, n) if n > 0 then l[#l + 1] = { k:getId(), floor(n) } end end
        if t <= 3 then for _, k in ipairs(BODY) do put(Perks[k], BODYXP[t] * w) end
        else
            local n = (GAIN[t] + (s == 3 and 1 or 0)) * w
            local all = {}
            if t <= 6 then for _, k in ipairs(t <= 5 and BODY or FIGHT) do all[#all + 1] = Perks[k] end else local pl = PerkFactory.PerkList; for i = 0, pl:size() - 1 do all[#all + 1] = pl:get(i) end end
            for _, k in ipairs(all) do
                local lv, need = p:getPerkLevel(k), 0
                for i = lv + 1, min(10, lv + floor(n)) do need = need + max(0, k:getXpForLevel(i)) end
                local e = lv + floor(n) + 1
                if e <= 10 then need = need + max(0, k:getXpForLevel(e)) * (n - floor(n)) end
                put(k, need)
            end
        end
        ES.send("xp", { l = l })
        return
    end
    if t <= 3 then for _, k in ipairs(BODY) do ES.giveXp(p, Perks[k], BODYXP[t] * w) end return end
    local n = (GAIN[t] + (s == 3 and 1 or 0)) * w
    local part = n - floor(n)          -- \228\184\141\230\187\191\228\184\128\231\180\154\231\154\132\233\130\163\233\131\168\229\136\134\230\138\152\230\136\144\231\182\147\233\169\151
    n = floor(n)
    local l = {}
    if t <= 6 then for _, k in ipairs(t <= 5 and BODY or FIGHT) do l[#l + 1] = Perks[k] end
    else local pl = PerkFactory.PerkList; for i = 0, pl:size() - 1 do l[#l + 1] = pl:get(i) end end
    for _, k in ipairs(l) do
        local lv = p:getPerkLevel(k)
        local to = min(10, lv + n)
        for _ = lv + 1, to do p:LevelPerk(k, false) end
        if to > lv then xp:setXPToLevel(k, to) end
        if part > 0.01 and to < 10 then local need = k:getXpForLevel(to + 1); if need > 0 then ES.giveXp(p, k, need * part) end end
    end
end

-- =====================================================================
-- \229\150\157\233\129\142\229\185\190\231\147\182\227\128\129\228\184\128\229\133\177\230\148\162\228\186\134\229\185\190\230\136\144\232\151\165\230\149\136\239\188\154\229\173\152\229\156\168\232\167\146\232\137\178\232\186\171\228\184\138
-- =====================================================================
local function book(p) local d = ES.data(p); if not d.pot then d.pot = {} end; return d.pot end          -- { ["7_3"] = 2 }
function PT.count(p, t)
    local b, n = ES.data(p).pot, 0
    if not b then return 0 end
    for s = 1, 3 do n = n + (b[t .. "_" .. s] or 0) end
    return n
end
function PT.num(p, t, s) local b = ES.data(p).pot; return b and b[t .. "_" .. s] or 0 end
function PT.total(p) local n = 0; for t = 1, MAX do n = n + PT.count(p, t) end; return n end
-- \229\190\158\231\147\182\230\149\184\231\174\151\229\135\186\230\148\162\228\186\134\229\185\190\230\136\144\239\188\154\232\128\129\229\173\152\230\170\148\229\143\170\232\168\152\228\186\134\231\147\182\230\149\184\239\188\140\228\191\174\230\148\185\229\153\168\228\185\159\230\152\175\231\155\180\230\142\165\230\148\185\231\147\182\230\149\184\227\128\130\229\176\143\231\180\154\233\171\152\231\154\132\231\149\182\228\189\156\229\133\136\229\150\157\231\154\132
local function weigh(d, t)
    d.potw = d.potw or {}
    local n = 0
    for s = 3, 1, -1 do
        local k, w = t .. "_" .. s, 0
        for _ = 1, d.pot[k] or 0 do w = w + PT.dose(n); n = n + 1 end
        d.potw[k] = w > 0 and w or nil
    end
end
local function weights(p)
    local d = ES.data(p)
    if d.pot and not d.potw then for t = 1, MAX do weigh(d, t) end end
    return d.potw
end
local cache, cacheP = nil, nil
function PT.dirty() cache = nil end
function PT.sum(p)
    if cache and cacheP == p then return cache end
    cacheP, cache = p, {}
    local b = ES.data(p).pot and weights(p)
    if not b then return cache end
    for t = 1, MAX do for s = 1, 3 do
        local w = b[t .. "_" .. s] or 0
        if w > 0 then
            for id, v in pairs(PT.stats(t, s, w)) do
                if CUT[id] then cache[id] = 1 - (1 - (cache[id] or 0)) * (1 - v) else cache[id] = (cache[id] or 0) + v end
            end
        end
    end end
    for id, c in pairs(CAP) do if cache[id] and cache[id] > c then cache[id] = c end end
    return cache
end
ES.sources.potion = function(add) local p = ES.me(); if p and ES.data(p).pot then add(PT.sum(p), 1) end end
function PT.set(p, t, s, n) local b = book(p); weights(p); b[t .. "_" .. s] = n > 0 and n or nil; weigh(ES.data(p), t); PT.dirty(); ES.recalc() end
function PT.clear(p) local d = ES.data(p); d.pot, d.potw = nil, nil; PT.dirty(); ES.recalc() end

-- =====================================================================
-- \231\137\169\229\147\129
-- =====================================================================
function PT.of(it)
    local t = it and TIER[it:getFullType()]
    if not t then return nil end
    return t, it:getModData().espS or 2
end
function PT.name(t, s) return EndLang.en and ES.rankName(t, s) .. " Enhancement Potion" or (t >= ES.EX and ES.Tiers[t].name .. ES.SubMark[s] or PT.Keys[t] .. ES.SubMark[s] .. _L(" \231\180\154", 254)) .. _L("\229\188\183\229\140\150\232\151\165\229\138\145", 3437) end
function PT.make(t, s)
    local it = instanceItem("Base.EsperPotion" .. PT.Keys[t])
    if not it then return nil end
    it:getModData().espS = s
    it:setName(PT.name(t, s))
    return it
end
-- \232\170\170\230\152\142\239\188\154\229\185\190\232\161\140\229\173\151
local RULE = _L("\229\144\140\228\184\128\231\180\154\231\172\172\228\184\128\231\147\182 10 \230\136\144\232\151\165\230\149\136\239\188\140\231\172\172\228\186\140\231\147\182 5 \230\136\144\239\188\140\229\190\128\229\190\140\230\175\143\231\147\182\229\134\141\230\184\155\229\141\138\227\128\130", 3676)
PT.Rule = RULE
function PT.warn(t, s) return ES.wounds and ES.wounds.chance(t, s) > 0 and _L("\230\156\141\231\148\168\229\143\175\232\131\189\229\176\142\232\135\180\229\141\177\233\154\170", 3677) or nil end
local function healText(t) return _L("\233\166\172\228\184\138\230\129\162\229\190\169 ", 2876) .. PT.heal(t) .. _L(" \233\187\158\231\148\159\229\145\189", 2768) .. (t >= 7 and _L("\239\188\140\230\178\187\229\165\189\228\184\128\229\136\135\229\130\183\231\151\133\229\146\140\230\174\173\229\177\141\230\132\159\230\159\147", 3678) or t >= 5 and _L("\239\188\140\230\142\165\229\165\189\233\170\168\230\138\152", 3679) or "") end
function PT.lines(t, s)
    local l = { _L("\230\176\184\228\185\133", 3680) .. ES.statText(PT.stats(t, s), 1) .. _L("\227\128\130", 3397), PT.perkText(t, s) .. _L("\239\188\140", 1792) .. healText(t) .. _L("\227\128\130", 3397) }
    l[#l + 1] = PT.warn(t, s)
    return l
end
function PT.heal(t) return ({ 10, 15, 25, 40, 60 })[t] or 100 end

-- \232\151\165\230\149\136\231\153\188\228\189\156\239\188\154\230\179\149\233\153\163\227\128\129\230\176\163\231\132\176\227\128\129\229\141\135\231\180\154\233\159\179\230\149\136\239\188\140\232\182\138\233\171\152\231\180\154\232\182\138\229\164\184\229\188\181
local function show(p, t, s)
    local c = ES.Tiers[t].c
    local sty = { skin = FX.tierSkin(t), c = { c[1], c[2], c[3] }, k = { 0.6 + c[1] * 0.4, 0.6 + c[2] * 0.4, 0.6 + c[3] * 0.4 }, circle = t >= 7 and 5 or 7, bits = { 56, 55, 10 } }
    local x, y, z = p:getX(), p:getY(), p:getZ()
    FX.sound("potion"); if t >= 6 then FX.sound("rankup") end; if t >= 8 then FX.sound("deep") end
    FX.circle(x, y, z, 1.5 + t * 0.26, 2.4, sty, { follow = p, spin = 1.6 }); if t >= 6 then FX.circle(x, y, z, 2.4 + t * 0.35, 2.4, sty, { follow = p, spin = -0.8, inner = false, f = 15, a = 0.7 }) end
    -- \232\151\165\229\138\155\233\160\134\232\145\151\232\186\171\233\171\148\231\135\146\228\184\138\228\190\134\239\188\140\233\143\161\233\160\173\230\142\168\232\191\145\228\184\128\233\187\158
    FX.skin(p, sty, 2.8 + t * 0.12, 0.6 + t * 0.04, { inn = 0.35, out = 1.0, wave = 6 }); FX.aura(p, 2.3, sty, { h = 215 + t * 13, a = 0.45 })
    FX.push(p, 1.05 + t * 0.012, 1.7, 0.35, 0.9); FX.tint(sty, 1.4, 0.7); if t >= 6 then FX.dof(p, 1.7, 0.6, 0.18, 0.35, 0.8); FX.streak(0.9, 0.4 + t * 0.04, 0.05, 0.7) end; if t >= 8 then FX.slow(0.45, 0.35, 0.5) end
    for i = 0, 2 do ES.after(0.1 + i * 0.16, function() FX.ring(x, y, z, 0.2, 2 + t * 0.45, 0.7, i == 1 and sty.k or sty.c, i, 0.9) end) end
    FX.bits(x, y, z, sty, { n = 10 + t * 4, r = 1, sp = 0.6, vz = 210, g = 30, up = 10, size = 18, life = 1.6 })
    FX.light(x, y, z, sty.c, 4 + t, 1); FX.shake(1 + t, 0.4)
    if t >= 5 then FX.pillar(x, y, z, 40 + t * 12, 420 + t * 110, 1.4, sty, { follow = p }); FX.wave(x, y, z, 2 + t * 0.6, 0.6, 0.5 + t * 0.06, true) end
    if t >= 7 then FX.flash(sty.k, 0.3, 0.5); FX.sparks(x, y, z, sty, 14, 3) end
    FX.text(x, y, z, PT.name(t, s), c, true)
end
-- \231\156\159\230\173\163\231\148\159\230\149\136\227\128\130free = \228\191\174\230\148\185\229\153\168\232\163\161\231\155\180\230\142\165\229\150\157\239\188\154\230\175\143\231\147\182\233\131\189\230\152\175 10 \230\136\144\239\188\140\228\185\159\228\184\141\230\156\131\229\143\151\229\130\183
function PT.apply(p, t, s, free)
    local n = PT.count(p, t)
    local w = free and 1 or PT.dose(n)
    if w <= 0 then
        ES.say(p, _L("\232\186\171\233\171\148\229\183\178\231\182\147\229\174\140\229\133\168\233\129\169\230\135\137\228\186\134", 3681) .. ES.Tiers[t].name .. _L("\232\151\165\229\138\145\239\188\140\229\134\141\229\150\157\228\185\159\230\178\146\230\156\137\231\148\168", 3682), false)
        return false
    end
    local sev = not free and ES.wounds and ES.wounds.roll(t, s) or nil
    local b, k = book(p), t .. "_" .. s
    local q = weights(p)
    b[k] = (b[k] or 0) + 1
    q[k] = (q[k] or 0) + w
    PT.dirty(); ES.recalc()
    perks(p, t, s, w)
    if not sev then ES.healPlayer(p, PT.heal(t), true, t >= 7 and 3 or t >= 5 and 2 or 1) end          -- \232\186\171\233\171\148\230\142\146\230\150\165\231\154\132\230\153\130\229\128\153\239\188\140\229\155\158\232\161\128\228\185\159\230\178\146\230\156\137\228\186\134
    show(p, t, s)
    ES.say(p, PT.name(t, s) .. " \194\183 " .. PT.cheng(w) .. _L("\232\151\165\230\149\136\239\188\154", 3683) .. COUNT[t] .. _L(" \231\168\174\232\131\189\229\138\155\230\176\184\228\185\133\230\143\144\229\141\135", 3684), true)
    if sev then ES.after(1.45, function() ES.backlash(p, S.poison, sev, "drink", _L("\232\151\165\229\138\145\229\143\141\229\153\172", 3685)) end) end
    return true, sev
end

-- =====================================================================
-- \229\150\157\239\188\154\229\142\159\231\137\136\229\150\157\231\147\182\229\173\144\231\154\132\229\139\149\228\189\156\239\188\140\230\137\139\232\163\161\230\139\191\232\145\151\233\128\153\231\147\182\232\151\165\231\154\132\230\168\161\229\158\139
-- =====================================================================
EsperDrink = ISBaseTimedAction:derive("EsperDrink")
function EsperDrink:new(p, it)
    local o = ISBaseTimedAction.new(self, p)
    o.item = it
    o.stopOnWalk, o.stopOnRun = false, true
    o.maxTime = p:isTimedActionInstant() and 1 or 130
    return o
end
function EsperDrink:isValid() return self.character:getInventory():contains(self.item) end
function EsperDrink:start()
    self:setAnimVariable("FoodType", "Bourbon")
    self:setActionAnim(CharacterActionAnims.Drink)
    self:setOverrideHandModels(nil, self.item)
    self.item:setJobType(_L("\229\150\157\228\184\139", 3686))
    self.gulp = 0
end
function EsperDrink:update()
    self.item:setJobDelta(self:getJobDelta())
    if self.gulp == 0 and self:getJobDelta() > 0.30 then self.gulp = 1; self.character:playSound("Esper_gulp") end
end
function EsperDrink:stop() self.item:setJobDelta(0); ISBaseTimedAction.stop(self) end
function EsperDrink:perform()
    local p, it = self.character, self.item
    it:setJobDelta(0)
    local t, s = PT.of(it)
    if t and PT.apply(p, t, s) then
        if ES.mp then ES.send("use", { id = it:getID() }) end                    -- \230\153\174\233\128\154\231\142\169\229\174\182\232\135\170\229\183\177\229\136\170\230\157\177\232\165\191\230\156\131\232\162\171\231\149\182\230\136\144\228\189\156\229\188\138\232\184\162\229\135\186\229\142\187\239\188\140\231\148\177\230\156\141\229\139\153\229\153\168\229\136\170
        p:getInventory():Remove(it)
        if ISInventoryPage then ISInventoryPage.renderDirty = true end
    end
    ISBaseTimedAction.perform(self)
end
function PT.drink(p, it)
    if p:getVehicle() and p:getVehicle():getDriver() == p and p:getVehicle():getCurrentSpeedKmHour() > 5 then ES.say(p, _L("\229\133\136\229\129\156\232\187\138\229\134\141\229\150\157", 3687), false); return end
    if it:getContainer() ~= p:getInventory() then ISTimedActionQueue.add(ISInventoryTransferAction:new(p, it, it:getContainer(), p:getInventory())) end
    ISTimedActionQueue.add(EsperDrink:new(p, it))
end

-- \229\143\179\233\141\181\232\143\156\229\150\174
local function onMenu(i, menu, items)
    if i ~= 0 then return end
    local p, it = getSpecificPlayer(0), nil
    for _, v in ipairs(items) do
        local q = v
        if not instanceof(v, "InventoryItem") then q = v.items and v.items[1] end
        if q and PT.of(q) then it = q; break end
    end
    if not it then return end
    local t, s = PT.of(it)
    local o = menu:addOptionOnTop((t >= ES.EX and _L("\229\150\157\228\184\139", 3686) or _L("\229\150\157\228\184\139 ", 3688)) .. PT.name(t, s), it, function(q) PT.drink(p, q) end)
    o.iconTexture = it:getTex()
    local tip = ISToolTip:new()
    tip:initialise(); tip:setVisible(false)
    local n = PT.count(p, t)
    local w, bad = PT.dose(n), PT.warn(t, s)
    tip.description = _L("\230\176\184\228\185\133\229\188\183\229\140\150 ", 3689) .. COUNT[t] .. _L(" \231\168\174\232\131\189\229\138\155\239\188\140", 3690) .. PT.perkText(t, s, max(w, DOSE[#DOSE])) .. _L("\227\128\130 <LINE> ", 3691) .. (ES.conf().potFree and _L("\233\135\141\232\164\135\229\150\157\228\185\159\230\152\175 10 \230\136\144\232\151\165\230\149\136\227\128\130", 3692) or RULE) .. _L(" <LINE> \233\128\153\228\184\128\231\180\154\229\150\157\233\129\142 ", 3693) .. n .. _L(" \231\147\182", 3694) .. (w > 0 and _L("\239\188\140\233\128\153\228\184\128\231\147\182\230\156\137 ", 3695) .. PT.cheng(w) .. _L("\232\151\165\230\149\136\227\128\130", 3696) or _L("\227\128\130", 3397))
    if w <= 0 then tip.description = tip.description .. _L(" <LINE> <RGB:1,0.5,0.4> \232\186\171\233\171\148\229\183\178\231\182\147\229\174\140\229\133\168\233\129\169\230\135\137\228\186\134\239\188\140\229\134\141\229\150\157\230\178\146\230\156\137\231\148\168", 3697); o.notAvailable = true; o.onSelect = nil
    elseif bad then tip.description = tip.description .. " <LINE> <RGB:1,0.45,0.35> " .. bad end
    o.toolTip = tip
end
-- \233\188\160\230\168\153\229\129\156\229\156\168\231\137\169\229\147\129\228\184\138\231\154\132\232\170\170\230\152\142\239\188\140\230\142\165\229\156\168\229\142\159\231\137\136\232\170\170\230\152\142\228\184\139\233\157\162
if ISToolTipInv and not ES.tipP0 then
    ES.tipP0 = ISToolTipInv.render
    ISToolTipInv.render = function(self)
        ES.tipP0(self)
        if ISContextMenu.instance and ISContextMenu.instance.visibleCheck then return end
        local t, s = Esper.potion.of(self.item)
        if t then Esper.potion.tip(self, t, s, self.height + 3) end
    end
end
function PT.tip(el, t, s, y)
    local c = ES.Tiers[t].c
    local hs, n = U.height(FS), PT.count(ES.me(), t)
    local dose, bad = PT.dose(n), PT.warn(t, s)
    local key = t .. "_" .. s .. "_" .. n .. "_" .. dose .. tostring(bad) .. (ES.conf().potMul or 1)
    if el.espKey ~= key then
        local q = dose > 0 and dose or 1
        local l, w = U.split(ES.statText(PT.stats(t, s, q), 1, "\n")), 0
        for _, r in ipairs(l) do w = max(w, U.width(r)) end
        local two = #l > 8
        local foot = {}
        local function put(str, col) for _, r in ipairs(U.wrap(str, max(340, (w + 16) * (two and 2 or 1)))) do foot[#foot + 1] = { r, col } end end
        put(PT.perkText(t, s, q) .. _L("\239\188\140", 1792) .. healText(t) .. _L("\227\128\130", 3397), U.C.good)
        put(ES.conf().potFree and _L("\233\135\141\232\164\135\229\150\157\228\185\159\230\152\175 10 \230\136\144\232\151\165\230\149\136\227\128\130", 3692) or RULE, U.C.dim)
        put(_L("\233\128\153\228\184\128\231\180\154\229\150\157\233\129\142 ", 3698) .. n .. _L(" \231\147\182\227\128\130", 3699) .. (dose > 0 and _L("\229\143\179\233\141\181\229\150\157\228\184\139\227\128\130", 3700) or _L("\232\186\171\233\171\148\229\183\178\231\182\147\229\174\140\229\133\168\233\129\169\230\135\137\228\186\134\239\188\140\229\134\141\229\150\157\230\178\146\230\156\137\231\148\168\227\128\130", 3701)), dose > 0 and U.C.dim or U.C.bad)
        if bad and dose > 0 then put(bad, U.C.bad) end
        el.espKey, el.espL, el.espF, el.espW, el.espTwo = key, l, foot, w + 16, two
        el.espHead = _L("\230\176\184\228\185\133\229\188\183\229\140\150 ", 3689) .. #l .. _L(" \231\168\174\232\131\189\229\138\155\239\188\136", 3702) .. PT.cheng(q) .. _L("\232\151\165\230\149\136\239\188\137", 3703)
    end
    local rows = el.espTwo and ceil(#el.espL / 2) or #el.espL
    local w, h = max(340, el.espW * (el.espTwo and 2 or 1)) + 12, hs * (rows + 1 + #el.espF) + 24
    local x = min(0, getCore():getScreenWidth() - el:getAbsoluteX() - w)
    if el:getAbsoluteY() + y + h > getCore():getScreenHeight() then y = -h - 3 end
    el:drawRect(x, y, w, h, 0.94, 0.05, 0.055, 0.075); el:drawRectBorder(x, y, w, h, 0.9, c[1], c[2], c[3])
    U.text(el, el.espHead, x + 10, y + 7, c)
    for i, r in ipairs(el.espL) do local col = i > rows and 1 or 0; U.text(el, r, x + 10 + col * el.espW, y + 9 + (i - col * rows) * hs, U.C.text) end
    el:drawRect(x + 10, y + 13 + (rows + 1) * hs, w - 20, 1, 0.3, 1, 1, 1)
    for i, r in ipairs(el.espF) do U.text(el, r[1], x + 10, y + 17 + (rows + i) * hs, r[2]) end
end

-- =====================================================================
-- \233\135\142\229\164\150\230\142\137\232\144\189\239\188\154\229\143\170\230\156\137 F \231\180\154\239\188\140\229\185\190\231\142\135\233\157\158\229\184\184\228\189\142\239\188\155\232\151\165\229\186\151\227\128\129\233\134\171\233\153\162\227\128\129\229\175\166\233\169\151\229\174\164\227\128\129\232\187\141\231\135\159\231\168\141\229\190\174\233\171\152\228\184\128\233\187\158
-- =====================================================================
local ODDS = { 34, 26, 18, 11, 6.2, 3, 1.4, 0.7, 0.35, 0.15 }          -- \228\191\174\230\148\185\229\153\168\232\163\161\230\137\147\233\150\139\227\128\140\229\133\182\228\187\150\231\173\137\231\180\154\228\185\159\229\136\183\227\128\141\228\187\165\229\190\140\239\188\140\230\138\189\229\136\176\230\175\143\228\184\128\231\180\154\231\154\132\230\169\159\230\156\131
ES.TierOdds = ODDS
-- \230\138\189\228\184\128\231\180\154\239\188\155\229\176\143\231\180\154 - / \230\153\174\233\128\154 / + \230\152\175 45 / 40 / 15
function ES.pickTier(maxT)
    local all = 0
    for t = 1, maxT do all = all + ODDS[t] end
    local r = ZombRandFloat(0, all)
    for t = 1, maxT do if r < ODDS[t] then return t end; r = r - ODDS[t] end
    return 1
end
function PT.roll()
    local r = ZombRand(100)
    return ES.conf().potAll and ES.pickTier(MAX) or 1, r < 45 and 1 or r < 85 and 2 or 3
end
--@@potloot
local ROOM = { pharmacy = 0.008, pharmacystorage = 0.011, medical = 0.0072, medicalstorage = 0.011, medicaloffice = 0.0064, oldmedical = 0.0064, hospitalroom = 0.0048, hospitalstorage = 0.01, hospitalhallway = 0.0032, morgue = 0.0056, laboratory = 0.014,
    dentist = 0.004, dentiststorage = 0.0048, armystorage = 0.0072, armysurplus = 0.004, armytent = 0.0048, oldarmy = 0.0056, policestorage = 0.004, policegunstorage = 0.0032, druglab = 0.013, drugshack = 0.01 }
local BOX = { medicine = 0.003, militarylocker = 0.003, militarycrate = 0.003, swatlocker = 0.0024, locker = 0.00045, crate = 0.0003 }
-- \230\174\173\229\177\141\232\186\171\228\184\138\239\188\154\233\134\171\231\148\159\227\128\129\232\173\183\229\163\171\227\128\129\232\151\165\229\138\145\229\184\171\227\128\129\233\152\178\232\173\183\230\156\141\227\128\129\232\187\141\228\186\186\232\186\171\228\184\138\230\155\180\229\174\185\230\152\147\230\156\137
local MEDIC = { "doctor", "nurse", "pharmac", "hospital", "hazmat", "army", "scient", "surgeon", "paramedic", "ambulance" }
function PT.odds(room, kind)
    room, kind = tostring(room or ""):lower(), tostring(kind or ""):lower()
    if room == "zombie" then
        for _, k in ipairs(MEDIC) do if kind:find(k, 1, true) then return 0.003 end end
        return 0.0002
    end
    return max(ROOM[room] or 0, BOX[kind] or 0, 0.0003)
end
--@@potloot end
local function onFill(room, kind, box)
    local g = ES.conf()
    if g.noPotion or isClient() or not instanceof(box, "ItemContainer") then return end          -- \230\156\137\230\153\130\229\128\153\229\130\179\233\128\178\228\190\134\231\154\132\230\152\175\230\142\137\232\144\189\232\161\168\239\188\140\228\184\141\230\152\175\229\174\185\229\153\168
    if ZombRandFloat(0, 1) >= PT.odds(room, kind) * (g.potLuck or 1) then return end
    local it = PT.make(PT.roll())
    if it then box:AddItem(it) end
end
PT.onFill = onFill

-- =====================================================================
-- \232\131\189\229\138\155\231\170\151\229\143\163\232\163\161\231\154\132\227\128\140\229\188\183\229\140\150\232\151\165\229\138\145\227\128\141\233\160\129
-- =====================================================================
EsperPots = ISPanel:derive("EsperPots")
function EsperPots:new(x, y, w, h)
    local o = ISPanel.new(self, x, y, w, h)
    o.background = false
    return o
end
-- \231\149\171\232\151\165\231\147\182\239\188\136\229\131\143\231\180\160\231\149\171\239\188\137\227\128\130big = true \231\149\171 64 \229\131\143\231\180\160\231\154\132\229\164\167\229\156\150\239\188\140\228\185\159\229\143\175\228\187\165\231\155\180\230\142\165\231\181\166\229\164\167\229\176\143
function PT.icon(el, t, x, y, big, a)
    if big then local q, w = FX.tex(FX.T.potions), big == true and 64 or big; if q and q:isReady() then el:drawSubTexture(q, (t - 1) * 64, 0, 64, 64, x, y, w, w, a or 1, 1, 1, 1) end return end
    local q = getTexture("Item_EsperPotion" .. PT.Keys[t])
    if q then el:drawTexture(q, x, y, a or 1, 1, 1, 1) end
end
function EsperPots:prerender()
    local p = ES.me()
    local hs, hm = U.height(FS), U.height(FM)
    U.text(self, _L("\229\150\157\228\184\139\229\142\187\230\176\184\228\185\133\232\174\138\229\188\183\239\188\140\230\153\174\233\128\154\228\186\186\228\185\159\232\131\189\229\150\157\227\128\130", 3704) .. (ES.conf().potFree and _L("\233\135\141\232\164\135\229\150\157\228\185\159\230\152\175 10 \230\136\144\232\151\165\230\149\136\227\128\130", 3692) or RULE) .. (ES.conf().potAll and "" or _L("\233\135\142\229\164\150\229\143\170\230\156\137\230\165\181\228\189\142\231\154\132\229\185\190\231\142\135\230\137\190\229\136\176 F \231\180\154\239\188\140\229\133\182\228\187\150\231\173\137\231\180\154\229\143\170\230\156\137\228\191\174\230\148\185\229\153\168\232\131\189\231\181\166\227\128\130", 3705)), 2, 0, U.C.dim)
    local top = hs + 10
    local lw = floor(self.width * 0.62)
    local ch = floor((self.height - top) / 5) - 6
    local cw = floor((lw - 8) / 2)
    if self.wrapW ~= cw then
        self.wrapW, self.L = cw, {}
        for t = 1, MAX do self.L[t] = U.wrap(ES.statText(PT.stats(t, 2), 1, _L("\239\188\140", 1792)), cw - 94) end
    end
    local mx, my, over = self:getMouseX(), self:getMouseY(), nil
    for t = 1, MAX do
        local c = ES.Tiers[t].c
        local x, y = floor((t - 1) / 5) * (cw + 8), top + ((t - 1) % 5) * (ch + 6)
        local n = PT.count(p, t)
        local on = self:isMouseOver() and mx >= x and mx < x + cw and my >= y and my < y + ch
        if on then over = t end
        self:drawRect(x, y, cw, ch, 0.95, U.C.card[1] + (on and 0.05 or 0), U.C.card[2] + (on and 0.055 or 0), U.C.card[3] + (on and 0.07 or 0)); self:drawRectBorder(x, y, cw, ch, (on or n > 0) and 0.95 or 0.3, c[1], c[2], c[3])
        PT.icon(self, t, x + 10, y + 8, true, (on or n > 0) and 1 or 0.6)
        U.text(self, EndLang.en and ES.rankName(t, 2) or PT.name(t, 2), x + 84, y + 6, c, FM)
        local s = n > 0 and _L("\229\150\157\233\129\142 ", 3706) .. n .. _L(" \231\147\182", 3694) or _L("\230\178\146\229\150\157\233\129\142", 3707)
        U.text(self, s, x + cw - U.width(s) - 10, y + 9, n > 0 and U.C.gold or U.C.dim)
        U.text(self, _L("\229\188\183\229\140\150 ", 3708) .. COUNT[t] .. _L(" \231\168\174\232\131\189\229\138\155", 3709), x + 84, y + hm + 9, U.C.good)
        s = PT.dose(n) > 0 and _L("\228\184\139\228\184\128\231\147\182 ", 3710) .. PT.cheng(PT.dose(n)) or _L("\229\183\178\231\182\147\229\174\140\229\133\168\233\129\169\230\135\137", 3711)
        U.text(self, s, x + cw - U.width(s) - 10, y + hm + 9, PT.dose(n) > 0 and U.C.dim or U.C.bad)
        local rows = min(#self.L[t], floor((ch - hm - hs - 16) / hs))
        for i = 1, rows do U.text(self, i == rows and #self.L[t] > rows and self.L[t][i]:sub(1, #self.L[t][i] - 3) .. (EndLang.en and "..." or "......") or self.L[t][i], x + 84, y + hm + hs + 11 + (i - 1) * hs, { 0.76, 0.79, 0.84 }) end
    end
    -- \229\143\179\233\130\138\239\188\154\233\188\160\230\168\153\229\129\156\229\156\168\229\147\170\228\184\128\231\147\182\228\184\138\229\176\177\229\136\151\229\135\186\233\130\163\228\184\128\231\147\182\231\154\132\229\133\168\233\131\168\230\149\136\230\158\156\239\188\140\229\185\179\230\153\130\230\152\175\231\143\190\229\156\168\231\154\132\232\151\165\230\149\136
    local rx, rw = lw + 14, self.width - lw - 14
    local st, head, hc, bad
    if over then
        head, hc = PT.name(over, 2) .. _L("\239\188\13610 \230\136\144\232\151\165\230\149\136\239\188\137", 3712), ES.Tiers[over].c
        st = PT.perkText(over, 2) .. "\n" .. healText(over) .. "\n" .. ES.statText(PT.stats(over, 2), 1, "\n")
        bad = PT.warn(over, 1)
    else head, hc, st = _L("\231\143\190\229\156\168\231\154\132\232\151\165\230\149\136\239\188\136\229\133\177 ", 3713) .. PT.total(p) .. _L(" \231\147\182\239\188\137", 3714), U.C.good, ES.statText(PT.sum(p), 1, "\n") end
    U.text(self, head, rx, top, hc, FM)
    if self.key ~= st then self.key = st; self.R = U.wrap(st ~= "" and st or _L("\233\130\132\230\178\146\230\156\137\229\150\157\233\129\142\227\128\130\230\138\138\233\188\160\230\168\153\229\129\156\229\156\168\229\183\166\233\130\138\231\154\132\232\151\165\231\147\182\228\184\138\239\188\140\229\143\175\228\187\165\231\156\139\233\130\163\228\184\128\231\147\182\231\154\132\229\133\168\233\131\168\230\149\136\230\158\156\227\128\130", 3715), rw) end
    local y0 = top + hm + 8
    if bad then U.text(self, bad, rx, y0, U.C.bad); y0 = y0 + hs + 6 end
    for i, r in ipairs(self.R) do local y = y0 + (i - 1) * (hs + 1); if y < self.height - hs then U.text(self, r, rx, y, U.C.text) end end
end
function ES.potionPage(x, y, w, h) return EsperPots:new(x, y, w, h) end

-- =====================================================================
-- \230\142\165\228\184\138\233\129\138\230\136\178
-- =====================================================================
if ES.potionHooks then for ev, fn in pairs(ES.potionHooks) do Events[ev].Remove(fn) end end
ES.potionHooks = { OnFillInventoryObjectContextMenu = ES.guard(_L("\232\151\165\229\138\145\232\143\156\229\150\174", 3716), onMenu), OnFillContainer = ES.guard(_L("\232\151\165\229\138\145\230\142\137\232\144\189", 3717), onFill) }
for ev, fn in pairs(ES.potionHooks) do Events[ev].Add(fn) end
