-- =====================================================================
--  \232\182\133\232\131\189\229\138\155 \194\183 \230\173\166\229\153\168\239\188\154\231\173\137\231\180\154\239\188\136F- \229\136\176 S+\227\128\129\233\157\158\229\135\161\231\180\154\227\128\129\229\130\179\232\170\170\231\180\154\227\128\129\231\165\158\231\180\154\227\128\129\231\179\187\231\181\177\231\180\154\239\188\137\227\128\129\229\147\129\232\179\170\239\188\136\229\135\161\229\147\129\229\136\176\231\179\187\231\181\177\231\180\154\239\188\137\227\128\129\232\169\158\230\162\157
--  \231\173\137\231\180\154\227\128\129\229\147\129\232\179\170\227\128\129\232\169\158\230\162\157\229\143\170\230\156\137\228\191\174\230\148\185\229\153\168\232\131\189\231\181\166\239\188\140\233\135\142\229\164\150\230\137\190\229\136\176\231\154\132\233\131\189\230\152\175\229\142\159\231\137\136\230\173\166\229\153\168\239\188\136\228\191\174\230\148\185\229\153\168\232\163\161\229\143\175\228\187\165\230\137\147\233\150\139\227\128\140\233\135\142\229\164\150\231\154\132\230\173\166\229\153\168\228\185\159\229\184\182\231\173\137\231\180\154\227\128\141\239\188\137
--  \230\149\184\230\147\154\229\173\152\229\156\168\231\137\169\229\147\129\232\135\170\229\183\177\232\186\171\228\184\138\239\188\136modData.esw\239\188\137\239\188\140\232\183\159\232\145\151\230\173\166\229\153\168\232\181\176\239\188\154\228\184\159\230\142\137\227\128\129\230\148\190\231\174\177\229\173\144\227\128\129\229\173\152\230\170\148\233\131\189\229\156\168
--  Project Zomboid B42 -- \229\150\174\230\169\159\227\128\129\232\129\175\230\169\159\233\131\189\232\131\189\231\148\168
-- =====================================================================
local ES = Esper
if not ES or not ES.ui then return end
local FX, Z, U = ES.fx, ES.z, ES.ui
local T, S = FX.T, FX.S
local floor, max, min, sin, cos, atan2 = math.floor, math.max, math.min, math.sin, math.cos, math.atan2
local W = {}
ES.weapon = W
local function N(v) local k = v < 1 and v > -1 and 100 or 10; v = floor(v * k + 0.5) / k; return tostring(v) end

-- =====================================================================
-- \231\173\137\231\180\154\229\146\140\229\147\129\232\179\170
-- =====================================================================
-- \231\173\137\231\180\154\230\177\186\229\174\154\229\130\183\229\174\179\229\128\141\230\149\184\229\146\140\232\169\158\230\162\157\231\154\132\232\167\184\231\153\188\229\168\129\229\138\155
W.GradeDmg = { 1.04, 1.18, 1.36, 1.62, 2.0, 2.6, 3.6, 4.5, 5.6, 7.2, 18 }
W.GradePow = { 0.6, 0.75, 0.95, 1.2, 1.55, 2.1, 3, 3.8, 4.8, 6.2, 16 }
local SUBD = { 0.96, 1, 1.07 }
function W.dmgMul(t, s) return max(1, W.GradeDmg[t] * SUBD[s]) end
W.Quality = {
    { name = _L("\229\135\161\229\147\129", 3530), c = { 0.74, 0.76, 0.78 }, n = 0, w = 40, d = _L("\230\178\146\230\156\137\232\169\158\230\162\157\239\188\140\229\176\177\230\152\175\228\184\128\230\138\138\230\153\174\233\128\154\230\173\166\229\153\168", 3531) },
    { name = _L("\229\141\147\232\182\138", 3532), c = { 0.42, 0.90, 0.45 }, n = 1, w = 28, d = _L("1 \230\162\157\232\169\158\230\162\157", 3533) },
    { name = _L("\231\189\149\232\166\139", 3534), c = { 0.36, 0.66, 1 }, n = 2, w = 17, d = _L("2 \230\162\157\232\169\158\230\162\157\239\188\140\233\150\139\229\167\139\229\135\186\231\143\190\230\154\180\230\147\138\227\128\129\230\148\190\232\161\128\227\128\129\230\182\136\233\159\179", 3535) },
    { name = _L("\229\143\178\232\169\169", 3536), c = { 0.74, 0.44, 1 }, n = 3, w = 9, d = _L("3 \230\162\157\232\169\158\230\162\157\239\188\140\233\150\139\229\167\139\229\135\186\231\143\190\231\129\171\227\128\129\229\134\176\227\128\129\233\155\183\227\128\129\230\175\146\229\146\140\229\144\184\232\161\128", 3537) },
    { name = _L("\229\130\179\232\170\170", 2666), c = { 1, 0.60, 0.16 }, n = 4, w = 4.5, d = _L("4 \230\162\157\232\169\158\230\162\157\239\188\140\232\135\179\229\176\145 1 \230\162\157\229\130\179\232\170\170\232\169\158\230\162\157\239\188\140\230\175\148\229\166\130\233\128\163\233\142\150\233\150\131\233\155\187\227\128\129\229\177\141\231\136\134", 3538) },
    { name = _L("\231\165\158\231\180\154", 2663), c = { 1, 0.86, 0.34 }, n = 5, w = 1.35, d = _L("5 \230\162\157\232\169\158\230\162\157\239\188\140\232\135\179\229\176\145 1 \230\162\157\231\165\158\231\180\154\232\169\158\230\162\157\239\188\140\230\175\148\229\166\130\231\132\161\233\153\144\229\173\144\229\189\136\227\128\129\229\191\133\230\174\186\227\128\129\230\153\130\229\129\156", 3539) },
    { name = _L("\231\179\187\231\181\177\231\180\154", 2664), c = { 0.18, 0.96, 1 }, n = 99, w = 0.06, d = _L("\229\133\168\233\131\168\232\131\189\231\148\168\231\154\132\232\169\158\230\162\157\228\184\128\230\172\161\231\181\166\233\189\138\239\188\140\230\149\184\229\128\188\229\133\168\230\187\191\239\188\140\229\164\150\229\138\160\231\179\187\231\181\177\229\176\136\229\177\172\232\169\158\230\162\157\227\128\130\229\143\170\232\131\189\229\190\158\228\191\174\230\148\185\229\153\168\231\141\178\229\190\151", 3540) },
}
W.GradeW = { 34, 26, 17, 11, 6.4, 3.4, 1.5, 0.75, 0.4, 0.18 }          -- \233\135\142\229\164\150\230\137\190\229\136\176\231\154\132\230\169\159\230\156\131\239\188\140\229\136\176\231\165\158\231\180\154\231\130\186\230\173\162

-- =====================================================================
-- \232\169\158\230\162\157
-- =====================================================================
-- A(\231\183\168\232\153\159, \229\144\141\229\173\151, \231\168\128\230\156\137\229\186\166, \231\148\168\229\156\168\229\147\170 "m" \232\191\145\230\136\176 "g" \230\167\141 "a" \233\131\189\232\161\140, \230\156\128\229\176\143\229\128\188, \230\156\128\229\164\167\229\128\188, \229\187\186\233\128\160\229\135\189\230\149\184(v) -> \229\177\172\230\128\167, \232\167\184\231\153\188\230\138\128)
local L, BY = {}, {}
W.Affix, W.ById = L, BY
local function A(id, name, r, on, lo, hi, make, say) local a = { id = id, name = name, r = r, on = on, lo = lo, hi = hi, make = make, say = say, idx = #L + 1 }; L[#L + 1] = a; BY[id] = a end
local function st(k) return function(v) return { [k] = v } end end
-- \231\168\128\230\156\137\229\186\166 1\239\188\136\229\141\147\232\182\138\232\181\183\239\188\137
A("sharp", _L("\233\139\146\229\136\169", 3541), 1, "m", 0.12, 0.24, st("melee"))
A("power", _L("\229\188\183\229\139\129", 3542), 1, "g", 0.12, 0.24, st("ranged"))
A("quick", _L("\232\188\149\229\183\167", 3543), 1, "m", 0.08, 0.16, st("aspd"))
A("steady", _L("\231\169\169\229\174\154", 3544), 1, "g", 0.15, 0.32, st("recoil"))
A("tough", _L("\229\160\133\229\155\186", 3545), 1, "a", 0.25, 0.50, st("durab"))
A("load", _L("\229\191\171\232\163\157", 3546), 1, "g", 0.20, 0.42, st("reload"))
A("focus", _L("\233\128\159\231\158\132", 3547), 1, "g", 0.20, 0.45, st("aim"))
A("heavy", _L("\230\178\137\233\135\141", 3548), 1, "m", 0.08, 0.18, st("knock"))
A("ease", _L("\231\156\129\229\138\155", 3549), 1, "m", 0.12, 0.26, st("stamina"))
-- \231\168\128\230\156\137\229\186\166 2\239\188\136\231\189\149\232\166\139\232\181\183\239\188\137
A("crit", _L("\232\135\180\229\145\189", 3550), 2, "a", 0.08, 0.18, st("crit"))
A("savage", _L("\230\174\152\230\154\180", 3551), 2, "a", 0.30, 0.75, st("critx"))
A("sweep", _L("\230\169\171\230\142\131", 3552), 2, "m", 0.25, 0.50, st("cleave"))
A("save", _L("\231\175\128\229\189\136", 3553), 2, "g", 0.15, 0.32, st("ammo"))
A("silent", _L("\230\182\136\233\159\179", 3554), 2, "g", 0.45, 0.75, function(v) return nil, nil, { sound = 1 - v } end, function(v) return _L("\230\167\141\232\129\178\229\130\179\230\146\173\232\183\157\233\155\162 -", 3555) .. N(v * 100) .. "%" end)
A("long", _L("\233\149\183\230\159\132", 3556), 2, "m", 0.12, 0.28, function(v) return nil, nil, { range = 1 + v } end, function(v) return _L("\230\148\187\230\147\138\232\183\157\233\155\162 +", 3557) .. N(v * 100) .. "%" end)
A("bleed", _L("\230\148\190\232\161\128", 3558), 2, "a", 0.25, 0.45, function(v) return nil, { { on = "hit", chance = v, st = "bleed", sec = 6 } } end)
A("haste", _L("\231\150\190\232\161\140", 3559), 2, "a", 0.05, 0.12, st("speed"))
A("guard", _L("\230\160\188\230\147\139", 3560), 2, "a", 0.07, 0.16, st("guard"))
A("loot", _L("\229\176\139\229\175\182", 3561), 2, "a", 0.08, 0.18, st("loot"))
A("wise", _L("\230\130\159\230\128\167", 3562), 2, "a", 0.12, 0.26, st("xp"))
-- \231\168\128\230\156\137\229\186\166 3\239\188\136\229\143\178\232\169\169\232\181\183\239\188\137
A("fire", _L("\231\131\136\231\132\176", 3563), 3, "a", 0.28, 0.5, function(v) return nil, { { on = "hit", chance = v, st = "burn", sec = 5 } } end)
A("ice", _L("\229\175\146\233\156\156", 3564), 3, "a", 0.16, 0.32, function(v) return nil, { { on = "hit", chance = v, st = "freeze", sec = 2.5 } } end)
A("venom", _L("\229\138\135\230\175\146", 3565), 3, "a", 0.28, 0.5, function(v) return nil, { { on = "hit", chance = v, st = "poison", sec = 8 } } end)
A("bolt", _L("\233\155\183\233\179\180", 3566), 3, "a", 0.16, 0.30, function(v) return nil, { { on = "hit", chance = v, cd = 0.4, cast = { kind = "bolt", sty = "thunder", n = 1, r = 0.4, area = 1.3, dmg = 1.1 }, castName = _L("\232\144\189\233\155\183", 3567) } } end)
A("leech", _L("\229\151\156\232\161\128", 3568), 3, "a", 0.04, 0.10, st("steal"))
A("exec", _L("\232\153\149\230\177\186", 3569), 3, "a", 0.35, 0.8, function(v) return nil, { { on = "hit", fn = function(p, c, w) if c and c.z and not c.z:isDead() and c.z:getHealth() < v * w then FX.text(c.z:getX(), c.z:getY(), c.z:getZ(), _L("\232\153\149\230\177\186", 3569), { 1, 0.3, 0.3 }, true); Z.hurt(c.z, 999, { raw = true, quiet = true, src = { x = p:getX(), y = p:getY() }, push = 1.5 }) end end, text = _L("\232\161\128\233\135\143\228\189\142\230\150\188 ", 3570) .. floor(v * 100) .. _L("\239\188\136\233\154\168\231\173\137\231\180\154\230\143\144\233\171\152\239\188\137\231\154\132\231\155\180\230\142\165\230\174\186\230\173\187", 3571) } } end)
A("burst", _L("\231\136\134\232\163\130", 3572), 3, "g", 0.14, 0.28, function(v) return nil, { { on = "hit", chance = v, cd = 0.3, cast = { kind = "nova", sty = "fire", r = 1.8, dmg = 0.8 }, castName = _L("\229\176\143\231\136\134\231\130\184", 3573) } } end)
A("edge", _L("\229\138\141\230\176\163", 2793), 3, "m", 0.22, 0.40, function(v) return nil, { { on = "hit", chance = v, cd = 0.4, cast = { kind = "proj", sty = "wind", look = "blade", dmg = 0.9, spd = 20, size = 32, pierce = true, wide = 1, range = 8 }, castName = _L("\229\138\141\230\176\163", 2793) } } end)
A("stun", _L("\233\156\135\232\149\169", 3574), 3, "a", 0.14, 0.28, function(v) return nil, { { on = "hit", chance = v, st = "stun", sec = 2.5 } } end)
A("hunt", _L("\231\141\181\230\174\186", 3575), 3, "a", 1.5, 4, st("killheal"))
-- \231\168\128\230\156\137\229\186\166 4\239\188\136\229\130\179\232\170\170\232\181\183\239\188\137
A("chain", _L("\233\128\163\233\142\150\233\150\131\233\155\187", 3576), 4, "a", 0.22, 0.40, function(v) return nil, { { on = "hit", chance = v, cd = 0.4, cast = { kind = "chain", sty = "thunder", n = 6, dmg = 1 }, castName = _L("\233\150\131\233\155\187", 3577) } } end)
A("boom", _L("\229\177\141\231\136\134", 3578), 4, "a", 0.35, 0.6, function(v) return nil, { { on = "kill", chance = v, cd = 0.2, cast = { kind = "nova", sty = "fire", r = 2.4, dmg = 1.3 }, castName = _L("\229\177\141\233\171\148\231\136\134\231\130\184", 3579) } } end)
A("frenzy", _L("\231\139\130\231\134\177", 3580), 4, "a", 0.06, 0.12, function(v) return nil, { { on = "kill", buff = { dmg = v, aspd = v * 0.5, reload = v }, sec = 9, stack = 10 } } end)
A("revenge", _L("\229\143\141\230\147\138", 3581), 4, "a", 1.2, 2.4, function(v) return nil, { { on = "hurt", cd = 5, cast = { kind = "nova", sty = "light", r = 3.4, dmg = v, push = 3.5 }, castName = _L("\232\161\157\230\147\138\230\179\162", 3582) } } end)
A("phantom", _L("\229\185\187\229\189\177", 3583), 4, "a", 0.10, 0.22, st("dodge"))
A("pierce", _L("\232\178\171\231\169\191", 3584), 4, "g", 0.35, 0.6, function(v) return nil, { { on = "hit", chance = v, cd = 0.25, cast = { kind = "proj", sty = "light", look = "needle", dmg = 1, spd = 34, size = 24, pierce = true, wide = 0.7, range = 14 }, castName = _L("\232\178\171\231\169\191\229\133\137\229\189\136", 3585) } } end)
A("flying", _L("\233\163\155\229\138\141\232\173\183\233\171\148", 3586), 4, "a", 3.2, 6, function(v) return nil, { { on = "every", cd = max(1.2, 7.5 - v), cast = { kind = "proj", sty = "metal", look = "sword", dmg = 1.3, spd = 22, size = 24, homing = true, range = 14 }, castName = _L("\233\163\155\229\138\141", 2794) } } end)
A("breaker", _L("\231\160\180\231\148\178", 3587), 4, "a", 0.5, 1.1, st("dmg"))
A("quake", _L("\229\180\169\229\156\176", 3588), 4, "m", 0.14, 0.26, function(v) return nil, { { on = "hit", chance = v, cd = 1, cast = { kind = "spikes", sty = "earth", range = 6, dmg = 1.2, width = 1.3 }, castName = _L("\229\156\176\229\136\186", 3589) } } end)
-- \231\168\128\230\156\137\229\186\166 5\239\188\136\231\165\158\231\180\154\232\181\183\239\188\137\239\188\154\231\137\185\230\174\138\232\131\189\229\138\155
A("infinite", _L("\231\132\161\233\153\144\229\173\144\229\189\136", 3590), 5, "g", 1, 1, function() return { infinite = true } end)
A("eternal", _L("\230\176\184\228\184\141\231\163\168\230\144\141", 3591), 5, "a", 1, 1, function() return { nobreakw = true, stamina = 0.5 } end)
A("reaper", _L("\229\191\133\230\174\186", 2362), 5, "a", 0.10, 0.22, function(v) return nil, { { on = "hit", chance = v, fn = function(p, c) if c and c.z and not c.z:isDead() then FX.text(c.z:getX(), c.z:getY(), c.z:getZ(), _L("\229\191\133\230\174\186", 2362), { 1, 0.2, 0.2 }, true); FX.slash(c.z:getX(), c.z:getY(), c.z:getZ(), FX.rnd(0, 6.28), 260, S.blood, { life = 0.3 }); Z.hurt(c.z, 9999, { raw = true, quiet = true, src = { x = p:getX(), y = p:getY() }, push = 4 }) end end, text = _L("\231\155\180\230\142\165\230\174\186\230\173\187\239\188\140\228\184\141\231\174\161\229\164\154\229\176\145\232\161\128", 3592) } } end)
A("space", _L("\231\169\186\233\150\147\230\150\172", 3593), 5, "a", 0.25, 0.45, function(v) return nil, { { on = "hit", chance = v, cd = 0.5, cast = { kind = "proj", sty = "space", look = "blade", dmg = 2, spd = 26, size = 64, pierce = true, wide = 2, range = 16, ghost = true }, castName = _L("\231\169\186\233\150\147\229\136\135\229\137\178", 3594) } } end)
A("wrath", _L("\229\164\169\231\189\176", 3595), 5, "a", 0.22, 0.4, function(v) return nil, { { on = "hit", chance = v, cd = 0.8, cast = { kind = "judge", sty = "thunder", r = 7, n = 6, dmg = 1.6 }, castName = _L("\231\165\158\233\155\183", 2968) } } end)
A("freeze", _L("\230\153\130\229\129\156", 3596), 5, "a", 0.08, 0.16, function(v) return nil, { { on = "kill", chance = v, cd = 25, cast = { kind = "timestop", sty = "time", sec = 3 }, castName = _L("\230\153\130\233\150\147\229\129\156\230\173\162", 3597) } } end)
A("rebirth", _L("\233\135\141\231\148\159", 3598), 5, "a", 240, 420, function(v) return nil, { { on = "death", cd = 660 - v, word = _L("\231\165\158\229\153\168\232\173\183\228\184\187", 3599), cast = { kind = "nova", sty = "fire", r = 6, dmg = 2 } } } end)
A("meteor", _L("\233\154\149\232\144\189", 3600), 5, "a", 0.12, 0.22, function(v) return nil, { { on = "hit", chance = v, cd = 1.2, cast = { kind = "rain", sty = "fire", n = 1, r = 0.5, area = 3, dmg = 2.6, size = 150, st = "burn", stSec = 5 }, castName = _L("\233\154\149\231\159\179", 2841) } } end)
A("soul", _L("\229\153\172\233\173\130", 3601), 5, "a", 0.15, 0.28, function(v) return { steal = v }, { { on = "kill", buff = { dmg = 0.12, crit = 0.02 }, sec = 15, stack = 20 } } end)
A("godspeed", _L("\231\165\158\233\128\159", 3602), 5, "a", 0.5, 0.9, function(v) return { aspd = v, reload = v * 2, recoil = v, aim = v * 2 } end)
A("unseen", _L("\231\132\161\229\189\177", 3603), 5, "a", 0.45, 0.75, function(v) return { stealth = v, noise = v, dodge = v * 0.3 }, nil, { sound = 0.15 } end)
-- \231\168\128\230\156\137\229\186\166 6\239\188\136\231\179\187\231\181\177\231\180\154\229\176\136\229\177\172\239\188\137
A("x_del", _L("\231\179\187\231\181\177\194\183\230\138\185\233\153\164", 3604), 6, "a", 0.5, 0.5, function(v) return nil, { { on = "hit", chance = v, cd = 0.4, cast = { kind = "banish", sty = "system", r = 3.5, n = 12, lookName = _L("\229\155\158\230\148\182\231\171\153", 3605) }, castName = _L("\229\136\170\233\153\164", 3606) } } end)
A("x_all", _L("\231\179\187\231\181\177\194\183\229\162\158\229\185\133", 3607), 6, "a", 5, 5, st("dmg"))
A("x_see", _L("\231\179\187\231\181\177\194\183\229\133\168\231\159\165", 3608), 6, "a", 1, 1, function() return { sense = 45, crit = 1, critx = 2 } end)
A("x_inf", _L("\231\179\187\231\181\177\194\183\230\176\184\229\139\149", 3609), 6, "a", 1, 1, function() return { infinite = true, nobreakw = true, notire = true } end)
A("x_aim", _L("\231\179\187\231\181\177\194\183\232\135\170\229\139\149\232\191\189\232\185\164", 3610), 6, "a", 1, 1, function() return nil, { { on = "hit", cd = 0.25, cast = { kind = "proj", sty = "system", look = "needle", n = 6, spread = 120, dmg = 1.4, spd = 24, homing = true, size = 20 }, castName = _L("\232\191\189\232\185\164\229\189\136", 3611) } } end)
A("x_god", _L("\231\179\187\231\181\177\194\183\229\174\191\228\184\187\228\191\157\232\173\183", 3612), 6, "a", 1, 1, function() return { guard = 0.9, regen = 8 }, { { on = "death", cd = 60, word = _L("\231\179\187\231\181\177\239\188\154\229\174\191\228\184\187\230\173\187\228\186\161\229\183\178\230\146\164\233\138\183", 3613) } } end)

-- \232\169\158\230\162\157\229\156\168\233\128\153\230\138\138\230\173\166\229\153\168\228\184\138\231\154\132\229\175\166\233\154\155\230\149\184\229\128\188\239\188\154\231\173\137\231\180\154\232\182\138\233\171\152\232\182\138\229\188\183
function W.value(a, v, t)
    if a.lo == a.hi then return v end
    return v * (0.86 + min(t, 7) * 0.035 + max(0, t - 7) * 0.0175)
end
-- \228\184\128\230\162\157\232\169\158\230\162\157\231\154\132\232\170\170\230\152\142
function W.affixText(id, v, t, s)
    local a = BY[id]
    if not a then return "" end
    v = W.value(a, v, t)
    if a.say then return a.say(v) end
    local x, pr = a.make(v)
    local w, o = W.GradePow[t] * SUBD[s or 2], {}
    if x then o[1] = ES.statText(x, 1) end
    for _, q in ipairs(pr or {}) do o[#o + 1] = ES.procText(q, w) end
    return table.concat(o, _L("\239\188\155", 634))
end

-- =====================================================================
-- \233\145\146\229\174\154\227\128\129\228\191\174\230\148\185
-- =====================================================================
function W.ok(it)
    return it and instanceof(it, "HandWeapon") and not it:isBareHands() and not it:isUseSelf() and not it:isExplosive() and (it:isRanged() or it:getMaxDamage() >= 0.5)
end
-- \232\136\138\229\173\152\230\170\148\232\163\161\231\154\132\230\173\166\229\153\168\239\188\154\228\187\165\229\137\141\231\165\158\231\180\154\230\142\146\231\172\172 8\227\128\129\231\179\187\231\181\177\231\180\154\230\142\146\231\172\172 9\239\188\140\231\143\190\229\156\168\230\152\175\231\172\172 10\227\128\129\231\172\172 11\227\128\130\231\172\172\228\184\128\230\172\161\231\156\139\229\136\176\229\176\177\230\143\155\231\174\151\229\165\189\239\188\140\229\144\141\229\173\151\228\185\159\230\148\185\229\176\141
local function fresh(it, e)
    if e and e.q and not e.v then
        e.v = 2
        if e.t == 8 then e.t = ES.GOD elseif e.t == 9 then e.t = ES.SYS end
        if e.n then it:setName(W.label(e) .. e.n) end
    end
    return e
end
function W.data(it) local e = it and W.ok(it) and fresh(it, it:getModData().esw); return e and e.q and e or nil end
local function weighted(l, luck)
    local best = nil
    for _ = 1, 1 + (luck or 0) do                     -- \233\129\139\230\176\163\239\188\154\229\164\154\230\138\189\229\185\190\230\172\161\229\143\150\230\156\128\229\165\189\231\154\132
        local sum = 0
        for _, v in ipairs(l) do sum = sum + v end
        local r = ZombRandFloat(0, sum)
        for i, v in ipairs(l) do r = r - v; if r <= 0 or i == #l then if not best or i > best then best = i end; break end end
    end
    return best
end
local QW = {}
for i = 1, 6 do QW[i] = W.Quality[i].w end          -- \231\179\187\231\181\177\231\180\154\229\147\129\232\179\170\228\184\141\230\156\131\232\135\170\229\183\177\229\135\186\231\143\190
-- \233\128\153\230\138\138\230\173\166\229\153\168\232\131\189\231\148\168\229\147\170\228\186\155\232\169\158\230\162\157\239\188\155r \230\156\128\233\171\152\231\168\128\230\156\137\229\186\166
function W.pool(it, r)
    local on, o = it:isRanged() and "g" or "m", {}
    for _, a in ipairs(L) do if a.r <= r and (a.on == "a" or a.on == on) then o[#o + 1] = a end end
    return o
end
local function rollValue(a, best) return best and a.hi or a.lo + (a.hi - a.lo) * ZombRandFloat(0, 1) end
-- \230\140\137\229\147\129\232\179\170\230\138\189\232\169\158\230\162\157
function W.rollAffix(it, q)
    local out, used = {}, {}
    if q >= 7 then for _, a in ipairs(W.pool(it, 6)) do out[#out + 1] = { a.id, a.hi } end; return out end
    local top = q - 1
    local function pick(lo, hi)
        local l, w = {}, {}
        for _, a in ipairs(W.pool(it, hi)) do if a.r >= lo and not used[a.id] then l[#l + 1] = a; w[#w + 1] = 1 + a.r * 0.6 end end
        if #l == 0 then return end
        local a = l[weighted(w)]
        used[a.id] = true
        out[#out + 1] = { a.id, rollValue(a) }
    end
    for i = 1, W.Quality[q].n do if i == 1 and top >= 1 then pick(top, top) else pick(1, top) end end        -- \231\172\172\228\184\128\230\162\157\228\184\128\229\174\154\230\152\175\233\128\153\229\128\139\229\147\129\232\179\170\231\154\132\230\139\155\231\137\140
    return out
end
function W.label(e) return _L("\227\128\144", 3614) .. W.Quality[e.q].name .. "\194\183" .. (e.t >= ES.EX and not EndLang.en and ES.rankName or ES.rankShort)(e.t, e.s) .. _L("\227\128\145", 3615) end          -- \229\147\129\232\179\170\194\183\231\173\137\231\180\154
function W.rename(it)
    local e = it:getModData().esw
    if not e or not e.q then return end
    e.n = e.n or it:getName()
    it:setName(W.label(e) .. e.n)
    it:setCustomName(true)
end
-- t \229\164\167\231\180\154 s \229\176\143\231\180\154 q \229\147\129\232\179\170\239\188\155\228\184\141\231\181\166\229\176\177\233\154\168\230\169\159\227\128\130wild = true\239\188\154\233\135\142\229\164\150\232\135\170\229\139\149\229\184\182\228\184\138\231\154\132\239\188\140\228\184\141\230\152\175\228\191\174\230\148\185\229\153\168\231\181\166\231\154\132
function W.set(it, t, s, q, aff, wild)
    if not W.ok(it) then return nil end
    local md = it:getModData()
    local e = fresh(it, md.esw) or { n = it:getName() }
    e.v, e.by = 2, not wild or nil                                       -- by\239\188\154\228\191\174\230\148\185\229\153\168\231\181\166\231\154\132\239\188\140\228\184\128\231\155\180\231\149\153\232\145\151
    local newQ = q and q ~= e.q
    e.t, e.s, e.q = t or e.t or 1, s or e.s or 2, q or e.q or 1
    if aff then e.a = aff elseif not e.a or newQ then e.a = W.rollAffix(it, e.q) end
    md.esw = e
    W.rename(it)
    W.dirty = true
    return e
end
function W.roll(it, luck, wild)
    if not W.ok(it) then return nil end
    return W.set(it, weighted(W.GradeW, luck), ZombRand(3) + 1, weighted(QW, luck), nil, wild)
end
-- \232\174\138\229\155\158\230\153\174\233\128\154\230\173\166\229\153\168
function W.clear(it)
    local md = it and it:getModData()
    if not md or not md.esw then return end
    if md.esw.n then it:setName(md.esw.n) end
    md.esw = { off = true, n = md.esw.n }             -- \232\168\152\232\145\151\239\188\154\229\136\165\229\134\141\232\135\170\229\139\149\233\145\146\229\174\154
    W.dirty = true
end
-- \228\187\165\229\137\141\231\154\132\231\137\136\230\156\172\230\156\131\231\181\166\230\137\190\229\136\176\231\154\132\230\175\143\230\138\138\230\173\166\229\153\168\233\131\189\229\184\182\228\184\138\231\173\137\231\180\154\239\188\140\233\128\153\231\168\174\232\166\129\233\130\132\229\142\159\230\136\144\229\142\159\231\137\136\239\188\154\229\144\141\229\173\151\227\128\129\229\176\132\231\168\139\227\128\129\230\167\141\232\129\178\227\128\129\230\149\184\230\147\154\229\133\168\233\131\168\233\130\132\229\155\158\229\142\187
-- \228\191\174\230\148\185\229\153\168\231\181\166\231\154\132\239\188\136by\239\188\137\231\149\153\232\145\151\239\188\155\232\136\138\230\149\184\230\147\154\230\178\146\230\156\137\233\128\153\229\128\139\232\168\152\232\153\159\239\188\140\228\189\134\230\152\175\231\179\187\231\181\177\231\180\154\231\154\132\231\173\137\231\180\154\227\128\129\229\147\129\232\179\170\229\143\170\230\156\137\228\191\174\230\148\185\229\153\168\231\181\166\229\190\151\229\135\186\228\190\134\239\188\140\228\185\159\231\149\153\232\145\151
local dress
local function wild(e) return e and e.q and not e.by and e.t ~= ES.SYS and e.q < 7 end
function W.plain(it)
    local md = it:getModData()
    local e = md.esw
    if not wild(e) then return false end
    dress(it, false)
    local own = it:getScriptItem() and it:getScriptItem():getDisplayName() or nil
    if own and (not e.n or e.n:sub(1, #own) == own) then it:setName(own); it:setCustomName(false) elseif e.n then it:setName(e.n) end
    md.esw = nil
    W.dirty = true
    return true
end
-- \231\156\139\229\136\176\231\154\132\230\173\166\229\153\168\239\188\154\229\185\179\230\153\130\230\138\138\228\187\165\229\137\141\232\135\170\229\139\149\229\184\182\228\184\138\231\154\132\231\173\137\231\180\154\230\139\191\230\142\137\239\188\155\230\137\147\233\150\139\228\186\134\227\128\140\233\135\142\229\164\150\231\154\132\230\173\166\229\153\168\228\185\159\229\184\182\231\173\137\231\180\154\227\128\141\230\137\141\231\181\166\230\150\176\232\166\139\229\136\176\231\154\132\230\137\147\228\184\138
local function identify(box)
    if not box or ES.mp then return end                                  -- \232\129\175\230\169\159\230\153\130\231\137\169\229\147\129\230\173\184\230\156\141\229\139\153\229\153\168\231\174\161\239\188\140\233\130\163\233\130\138\230\156\172\228\190\134\229\176\177\228\184\141\230\156\131\232\135\170\229\139\149\229\184\182\231\173\137\231\180\154
    local on = ES.conf().wildWpn
    local l = box:getItems()
    local n = 0
    for i = 0, l:size() - 1 do
        local it = l:get(i)
        if instanceof(it, "HandWeapon") then
            if it:getModData().esw then if on then fresh(it, it:getModData().esw) elseif W.plain(it) then n = n + 1 end
            elseif on and ES.conf().weapons and W.ok(it) then
                local lk = ZombRandFloat(0, 1) < (ES.sum.loot or 0) and 1 or 0
                W.roll(it, lk, true); n = n + 1
            end
        end
    end
    return n
end
W.identify = identify
-- \232\186\171\228\184\138\231\154\132\239\188\136\229\140\133\230\139\172\229\140\133\232\163\161\231\154\132\229\140\133\239\188\137\229\133\168\233\131\168\231\156\139\228\184\128\233\129\141
function W.sweep(p)
    local n = 0
    if ES.mp then return n end
    local function go(box)
        n = n + (identify(box) or 0)
        local l = box:getItems()
        for i = 0, l:size() - 1 do local it = l:get(i); if instanceof(it, "InventoryContainer") then go(it:getInventory()) end end
    end
    go(p:getInventory())
    return n
end
-- \233\128\160\228\184\128\230\138\138\233\171\152\229\147\129\232\179\170\231\154\132\239\188\136\229\137\181\228\184\150\232\128\133\231\154\132\227\128\140\231\165\158\229\133\181\229\164\169\233\153\141\227\128\141\239\188\137
function ES.makeWeapon(p)
    local ids = { "Base.Katana", "Base.Axe", "Base.Machete", "Base.AssaultRifle", "Base.Shotgun", "Base.Pistol2", "Base.Sledgehammer", "Base.HuntingRifle" }
    local it = instanceItem(ids[ZombRand(#ids) + 1])
    if not it then return nil end
    W.set(it, ES.EX + ZombRand(3), ZombRand(3) + 1, ZombRand(3) == 0 and 6 or 5)
    if it:isRanged() then it:setCurrentAmmoCount(it:getMaxAmmo()); if it:haveChamber() then it:setRoundChambered(true) end end
    p:getInventory():AddItem(it)
    return it
end

-- =====================================================================
-- \231\148\159\230\149\136\239\188\154\230\137\139\228\184\138\231\154\132\230\173\166\229\153\168
-- =====================================================================
local cur, curAt, src = nil, nil, {}
-- \230\156\137\229\185\190\230\162\157\232\166\129\231\155\180\230\142\165\230\148\185\230\173\166\229\153\168\230\156\172\232\186\171\231\154\132\239\188\136\229\176\132\231\168\139\227\128\129\230\167\141\232\129\178\239\188\137\239\188\154\230\143\155\228\184\139\228\190\134\229\176\177\233\130\132\229\142\159
function dress(it, on)
    local e = it:getModData().esw
    if not e or not e.a then return end
    local rg, snd = 1, 1
    if on then for _, q in ipairs(e.a) do local a = BY[q[1]]; if a then local _, _, x = a.make(W.value(a, q[2], e.t)); if x then rg = rg * (x.range or 1); snd = snd * (x.sound or 1) end end end end
    if rg ~= 1 or e.rg then e.rg = e.rg or it:getMaxRange(); it:setMaxRange(e.rg * rg); if not on then e.rg = nil end end
    if snd ~= 1 or e.sr then e.sr = e.sr or it:getSoundRadius(); it:setSoundRadius(floor(e.sr * snd)); if not on then e.sr = nil end end
end
function W.refresh()
    local p = ES.me()
    local it = p and p:getPrimaryHandItem()
    if it == cur and not W.dirty then return end
    if cur and cur ~= it then dress(cur, false) end
    cur, W.dirty = it, false
    src = {}
    local e = W.data(it)
    if not e or not e.a or not ES.conf().weapons then return end
    dress(it, true)
    src[1] = { { dmg = W.dmgMul(e.t, e.s) - 1 }, 1 }
    local w = W.GradePow[e.t] * SUBD[e.s]
    for _, q in ipairs(e.a) do
        local a = BY[q[1]]
        if a then
            local x, pr = a.make(W.value(a, q[2], e.t))
            for _, o in ipairs(pr or {}) do if o.cast then o.cast.t = e.t; o.cast.name = o.castName or a.name end end
            if x then src[#src + 1] = { x, 1, nil, a.id } end
            if pr then src[#src + 1] = { nil, w, pr, "w_" .. a.id } end
        end
    end
    W.curE = e
end
ES.sources.weapon = function(add) W.refresh(); for _, q in ipairs(src) do add(q[1], q[2], q[3], q[4]) end end
function ES.hasAny() return ES.hasPower() or W.data(cur) ~= nil and #src > 0 end

-- ---------------- \229\135\186\230\137\139\231\154\132\229\133\137\230\149\136\239\188\154\229\143\178\232\169\169\228\187\165\228\184\138\231\154\132\229\136\128\229\133\137\227\128\129\230\167\141\229\143\163\231\129\171\229\133\137 ----------------
local EL = { fire = "fire", ice = "ice", bolt = "thunder", chain = "thunder", venom = "poison", leech = "blood", soul = "blood", space = "space", wrath = "thunder", meteor = "fire", burst = "fire", edge = "wind", freeze = "time", x_del = "system" }
function W.style(e)
    for i = #(e.a or {}), 1, -1 do local k = EL[e.a[i][1]]; if k then return S[k] end end
    local c = W.Quality[e.q].c
    return { c = c, k = { 1, 1, 1 }, bits = { 10, 56 }, s = { "slash", "impact" }, circle = 15 }
end
function ES.onSwing(p, w)
    local e = W.data(w)
    if not e or e.q < 4 or p:isDoShove() then return end
    local sty = W.style(e)
    if w:isRanged() then
        local a = p:getDirectionAngle() / 57.29578
        local x, y, z = p:getX() + cos(a) * 0.7, p:getY() + sin(a) * 0.7, p:getZ()
        FX.burst(x, y, z, 88, 90 + e.q * 12, sty.c, 0.14); FX.bits(x, y, z, sty, { n = 3, sp = 4, vz = 60, up = 86, size = 12, life = 0.3 })
        local rg = 11
        FX.add({ life = 0.12, w1 = function(s, k) local ax, ay = FX.at(x, y, z, 86); local bx, by = FX.at(x + cos(a) * rg, y + sin(a) * rg, z, 70); FX.band(T.beam, ax, ay, bx, by, 20 * (1 - k), sty.c[1], sty.c[2], sty.c[3], 0.8 * (1 - k), 0); FX.band(T.beamcore, ax, ay, bx, by, 9 * (1 - k), sty.k[1], sty.k[2], sty.k[3], 1 - k, 0) end })
    else
        ES.after(0.22, function()
            local a = p:getDirectionAngle() / 57.29578
            FX.slash(p:getX() + cos(a) * 0.55, p:getY() + sin(a) * 0.55, p:getZ(), a, 190 + e.q * 16, sty, { life = 0.24, flip = ZombRand(2) == 0 })
            if e.q >= 6 then FX.bits(p:getX() + cos(a) * 0.9, p:getY() + sin(a) * 0.9, p:getZ(), sty, { n = 5, sp = 2.4, vz = 90, up = 66, size = 15, life = 0.5 }) end
        end)
    end
end
-- \230\139\191\232\145\151\229\130\179\232\170\170\228\187\165\228\184\138\231\154\132\230\173\166\229\153\168\239\188\140\230\137\139\233\130\138\230\156\131\230\156\137\228\184\128\233\187\158\233\187\158\229\133\137
local glowT = 0
function ES.onWeaponTick(p, dt, t)
    if t < glowT or not cur then return end
    glowT = t + 0.28
    local e = W.data(cur)
    if e and e.q >= 5 and #src > 0 and not p:getVehicle() then
        local a = p:getDirectionAngle() / 57.29578 + 0.7
        FX.bits(p:getX() + cos(a) * 0.3, p:getY() + sin(a) * 0.3, p:getZ(), W.style(e), { n = 1, r = 0.12, sp = 0.2, vz = 55, g = 0, up = 62, size = 11 + e.q, life = 0.9 })
    end
end

-- =====================================================================
-- \231\137\169\229\147\129\230\143\144\231\164\186\239\188\154\231\173\137\231\180\154\227\128\129\229\147\129\232\179\170\227\128\129\230\175\143\230\162\157\232\169\158\230\162\157\231\154\132\228\189\156\231\148\168
-- =====================================================================
function W.lines(e, w)
    local o = {}
    local q = W.Quality[e.q]
    o[1] = { q.name .. " \194\183 " .. ES.rankName(e.t, e.s) .. _L("\230\173\166\229\153\168", 83), q.c, UIFont.Medium }
    o[2] = { _L("\229\130\183\229\174\179 +", 3616) .. N((W.dmgMul(e.t, e.s) - 1) * 100) .. "%", U.C.gold }
    for i, a in ipairs(e.a or {}) do
        local d = BY[a[1]]
        if d and i <= 14 then
            local c = W.Quality[min(7, d.r + 1)].c
            for j, s in ipairs(U.wrap(d.name .. _L("\239\188\154", 916) .. W.affixText(a[1], a[2], e.t, e.s), w - 20)) do o[#o + 1] = { j > 1 and _L("\227\128\128", 3617) .. s or s, c } end
        end
    end
    if #(e.a or {}) > 14 then o[#o + 1] = { _L("......\233\130\132\230\156\137 ", 3618) .. (#e.a - 14) .. _L(" \230\162\157\239\188\136\232\131\189\229\138\155\231\170\151\229\143\163\231\154\132\227\128\140\230\173\166\229\153\168\232\169\158\230\162\157\227\128\141\232\163\161\230\156\137\229\133\168\233\131\168\228\187\139\231\180\185\239\188\137", 3619), U.C.dim } end
    return o
end
function W.tip(el, e, y0)
    local w = max(300, el.width)
    if el.espE ~= e or el.espN ~= #(e.a or {}) or el.espK ~= e.t * 100 + e.s * 10 + e.q then el.espE, el.espN, el.espK = e, #(e.a or {}), e.t * 100 + e.s * 10 + e.q; el.espL = W.lines(e, w) end
    local hs = U.height(UIFont.Small)
    local h = U.height(UIFont.Medium) + (#el.espL - 1) * hs + 16
    local y = y0
    -- \228\184\139\233\157\162\230\148\190\228\184\141\228\184\139\229\176\177\230\148\190\229\136\176\228\184\138\233\157\162
    if el:getAbsoluteY() + y + h > getCore():getScreenHeight() - 4 then y = -h - 3 end
    if el:getAbsoluteY() + y < 2 then y = 2 - el:getAbsoluteY() end
    local c = W.Quality[e.q].c
    el:drawRect(0, y, w, h, 0.93, 0.045, 0.05, 0.07); el:drawRectBorder(0, y, w, h, 0.95, c[1], c[2], c[3]); el:drawRect(0, y, w, 3, 0.9, c[1], c[2], c[3])
    local yy = y + 7
    for _, l in ipairs(el.espL) do el:drawText(l[1], 10, yy, l[2][1], l[2][2], l[2][3], 1, l[3] or UIFont.Small); yy = yy + (l[3] and U.height(l[3]) or hs) end
end
if ISToolTipInv and not ES.tip0 then
    ES.tip0 = ISToolTipInv.render
    ISToolTipInv.render = function(self)
        ES.tip0(self)
        if ISContextMenu.instance and ISContextMenu.instance.visibleCheck then return end
        local e = self.item and Esper.weapon.data(self.item)
        if e and e.a and e.q then Esper.weapon.tip(self, e, self.height + 3) end
    end
end

-- =====================================================================
-- \229\156\150\233\145\146\239\188\154\231\173\137\231\180\154\227\128\129\229\147\129\232\179\170\227\128\129\229\133\168\233\131\168\232\169\158\230\162\157
-- =====================================================================
EsperText = ISPanel:derive("EsperText")
-- rows\239\188\154{ \230\150\135\229\173\151, \233\161\143\232\137\178, \229\173\151\233\171\148, \231\184\174\233\128\178 }
function EsperText:new(x, y, w, h, rows)
    local o = ISPanel.new(self, x, y, w, h)
    o.background, o.src, o.scroll = false, rows, 0
    return o
end
function EsperText:prerender()
    if not self.rows then
        self.rows, self.full = {}, 6
        for _, r in ipairs(self.src) do
            local f, ind = r[3] or UIFont.Small, r[4] or 8
            if r.gap then self.full = self.full + r.gap end
            for _, s in ipairs(U.wrap(r[1], self.width - ind - 20, f)) do self.rows[#self.rows + 1] = { s, r[2] or U.C.text, f, ind, self.full }; self.full = self.full + U.height(f) end
        end
    end
    self:drawRect(0, 0, self.width, self.height, 0.92, U.C.bg[1], U.C.bg[2], U.C.bg[3]); self:drawRectBorder(0, 0, self.width, self.height, 0.22, 1, 1, 1)
    local lim = max(0, self.full - self.height + 12)
    if self.scroll > lim then self.scroll = lim end
    self:setStencilRect(1, 1, self.width - 2, self.height - 2)
    for _, r in ipairs(self.rows) do local y = r[5] - self.scroll; if y > -40 and y < self.height then self:drawText(r[1], r[4], y, r[2][1], r[2][2], r[2][3], 1, r[3]) end end
    self:clearStencilRect()
    if lim > 0 then local h = max(24, self.height * self.height / self.full); self:drawRect(self.width - 6, 2 + (self.height - 4 - h) * self.scroll / lim, 4, h, 0.7, 1, 1, 1) end
end
function EsperText:onMouseWheel(d) self.scroll = max(0, self.scroll + d * 48); return true end
local ON = { m = _L("\232\191\145\230\136\176", 1984), g = _L("\230\167\141\230\162\176", 3620), a = _L("\233\128\154\231\148\168", 3621) }
function W.guideRows()
    local G, D, M = U.C.gold, U.C.dim, UIFont.Medium
    local r = { { _L("\230\173\166\229\153\168\231\173\137\231\180\154\239\188\154\230\177\186\229\174\154\229\130\183\229\174\179\229\138\160\229\164\154\229\176\145\239\188\140\232\169\158\230\162\157\231\154\132\229\168\129\229\138\155\228\185\159\232\183\159\232\145\151\230\188\178", 3622), G, M } }
    for t = 1, ES.SYS do r[#r + 1] = { ES.Tiers[t].name .. _L("\227\128\128\229\130\183\229\174\179 +", 3623) .. N((W.dmgMul(t, 1) - 1) * 100) .. _L("% \239\189\158 +", 3624) .. N((W.dmgMul(t, 3) - 1) * 100) .. "%" .. (t == ES.SYS and _L("\239\188\136\229\143\170\232\131\189\229\190\158\228\191\174\230\148\185\229\153\168\231\141\178\229\190\151\239\188\137", 3625) or ""), ES.Tiers[t].c } end
    r[#r + 1] = { _L("\230\173\166\229\153\168\229\147\129\232\179\170\239\188\154\230\177\186\229\174\154\230\156\137\229\185\190\230\162\157\232\169\158\230\162\157\227\128\129\232\131\189\229\135\186\229\164\154\231\168\128\230\156\137\231\154\132\232\169\158\230\162\157", 3626), G, M, gap = 14 }
    for _, q in ipairs(W.Quality) do r[#r + 1] = { q.name .. _L("\227\128\128", 3617) .. q.d, q.c } end
    r[#r + 1] = { _L("\233\135\142\229\164\150\230\137\190\229\136\176\231\154\132\233\131\189\230\152\175\229\142\159\231\137\136\230\173\166\229\153\168\239\188\140\230\156\137\231\173\137\231\180\154\229\146\140\229\147\129\232\179\170\231\154\132\229\143\170\230\156\137\228\191\174\230\148\185\229\153\168\232\131\189\231\181\166\239\188\155\233\188\160\230\168\153\230\148\190\229\136\176\230\173\166\229\153\168\228\184\138\229\176\177\232\131\189\231\156\139\229\136\176\230\175\143\230\162\157\232\169\158\230\162\157\231\154\132\228\189\156\231\148\168\227\128\130\230\149\184\229\128\188\230\140\137 S \231\180\154\230\173\166\229\153\168\232\136\137\228\190\139\239\188\140\231\173\137\231\180\154\232\182\138\233\171\152\232\182\138\229\188\183\227\128\130", 3627), D, nil, gap = 6 }
    local HEAD = { _L("\230\153\174\233\128\154\232\169\158\230\162\157\239\188\136\229\141\147\232\182\138\232\181\183\239\188\137", 3628), _L("\231\189\149\232\166\139\232\169\158\230\162\157", 3629), _L("\229\143\178\232\169\169\232\169\158\230\162\157", 3630), _L("\229\130\179\232\170\170\232\169\158\230\162\157", 3631), _L("\231\165\158\231\180\154\232\169\158\230\162\157\239\188\154\231\137\185\230\174\138\232\131\189\229\138\155", 3632), _L("\231\179\187\231\181\177\231\180\154\229\176\136\229\177\172\232\169\158\230\162\157", 3633) }
    for k = 1, 6 do
        r[#r + 1] = { HEAD[k], W.Quality[k + 1].c, M, gap = 14 }
        for _, a in ipairs(L) do if a.r == k then
            local lo, hi = W.affixText(a.id, a.lo, 7, 2), W.affixText(a.id, a.hi, 7, 2)
            r[#r + 1] = { "[" .. ON[a.on] .. "] " .. a.name .. _L("\239\188\154", 916) .. (lo == hi and hi or hi .. _L("\239\188\136\230\156\128\233\171\152\239\188\137", 3634)), { 0.84, 0.86, 0.90 }, nil, 16 }
        end end
    end
    return r
end
function ES.weaponGuide(x, y, w, h) return EsperText:new(x, y, w, h, W.guideRows()) end

-- =====================================================================
-- \230\142\165\228\184\138\233\129\138\230\136\178
-- =====================================================================
local function onRefresh(page, state)
    if state ~= "end" or not page or not page.inventoryPane then return end
    local n = (identify(page.inventoryPane.inventory) or 0) + (ES.fixNames and ES.fixNames(page.inventoryPane.inventory) or 0)
    if n > 0 and page.inventoryPane.refreshContainer then page.inventoryPane:refreshContainer() end
end
local function onFillW(room, kind, box) if instanceof(box, "ItemContainer") then identify(box) end end          -- \230\156\137\230\153\130\229\128\153\229\130\179\233\128\178\228\190\134\231\154\132\230\152\175\230\142\137\232\144\189\232\161\168\239\188\140\228\184\141\230\152\175\229\174\185\229\153\168
if ES.weaponHooks then for ev, fn in pairs(ES.weaponHooks) do Events[ev].Remove(fn) end end
ES.weaponHooks = { OnRefreshInventoryWindowContainers = ES.guard(_L("\233\145\146\229\174\154", 3635), onRefresh), OnFillContainer = ES.guard(_L("\233\145\146\229\174\154", 3635), onFillW) }
for ev, fn in pairs(ES.weaponHooks) do Events[ev].Add(fn) end
local un = ES.unload1 or ES.unload
ES.unload1 = un
function ES.unload() un(); if cur then dress(cur, false); cur = nil end end
