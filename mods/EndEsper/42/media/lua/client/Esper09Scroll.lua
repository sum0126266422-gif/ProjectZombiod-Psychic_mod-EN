-- =====================================================================
--  \232\182\133\232\131\189\229\138\155 \194\183 \229\141\183\232\187\184\239\188\154\232\166\186\233\134\146\229\141\183\232\187\184\239\188\136\233\154\168\230\169\159\229\190\151\229\136\176\228\184\128\231\168\174\229\144\140\231\173\137\231\180\154\231\154\132\232\131\189\229\138\155\239\188\137\227\128\129\230\184\133\230\180\151\229\141\183\232\187\184\239\188\136\230\180\151\230\142\137\232\131\189\229\138\155\239\188\140\228\189\142\231\180\154\231\154\132\229\143\175\232\131\189\231\149\182\229\160\180\230\173\187\228\186\161\239\188\137
--  \233\135\142\229\164\150\231\154\132\232\166\186\233\134\146\229\141\183\232\187\184\229\143\170\230\156\137 F \231\180\154\239\188\140\229\185\190\231\142\135\229\190\136\228\189\142\239\188\140\230\155\180\233\171\152\231\154\132\229\143\170\230\156\137\228\191\174\230\148\185\229\153\168\232\131\189\231\181\166\239\188\155\231\173\137\231\180\154\232\182\138\228\189\142\239\188\140\232\166\186\233\134\146\230\153\130\232\182\138\229\174\185\230\152\147\232\162\171\229\138\155\233\135\143\229\143\141\229\153\172\229\143\151\229\130\183
--  \231\179\187\231\181\177\231\180\154\229\143\170\230\156\137\228\191\174\230\148\185\229\153\168\232\131\189\231\181\166\239\188\140\229\141\183\232\187\184\229\190\151\228\184\141\229\136\176\227\128\129\228\185\159\230\180\151\228\184\141\230\142\137
--  Project Zomboid B42 -- \229\150\174\230\169\159\227\128\129\232\129\175\230\169\159\233\131\189\232\131\189\231\148\168
-- =====================================================================
local ES = Esper
if not ES or not ES.ui or not ES.potion then return end
local FX, U, S, Z = ES.fx, ES.ui, ES.fx.S, ES.z
local T = FX.T
local floor, max, min, sin, cos, abs, pi = math.floor, math.max, math.min, math.sin, math.cos, math.abs, math.pi
local TAU = pi * 2
local at, spr, flat, band, quad, col, fade, rnd, rint = FX.at, FX.spr, FX.flat, FX.band, FX.quad, FX.col, FX.fade, FX.rnd, FX.rint
local FS, FM, FL = UIFont.Small, UIFont.Medium, UIFont.Large
local SC = {}
ES.scroll = SC
local function N(v) v = floor(v * 10 + 0.5) / 10; return tostring(v) end
local function sm(k) k = max(0, min(1, k)); return k * k * (3 - 2 * k) end
local function out(k) k = 1 - max(0, min(1, k)); return 1 - k * k * k end

-- =====================================================================
-- \230\149\184\229\128\188
-- =====================================================================
SC.Keys = { "F", "E", "D", "C", "B", "A", "S", "N", "L", "G" }          -- N \233\157\158\229\135\161 L \229\130\179\232\170\170 G \231\165\158\231\180\154
local MAX = #SC.Keys
SC.Max = MAX
local KIND = {}
for t, k in ipairs(SC.Keys) do KIND["Base.EsperScrollA" .. k] = { "A", t }; KIND["Base.EsperScrollW" .. k] = { "W", t } end
SC.Death = { 65, 55, 45, 36, 28, 20, 13, 7, 3, 0 }                      -- \230\184\133\230\180\151\229\164\177\230\149\151\227\128\129\231\149\182\229\160\180\230\173\187\228\186\161\231\154\132\230\166\130\231\142\135\239\188\136%\239\188\137
local SUB = { 45, 40, 15 }                                              -- \232\166\186\233\134\146\230\153\130\229\176\143\231\180\154 - / \230\153\174\233\128\154 / + \231\154\132\230\169\159\230\156\131
function SC.of(it)
    local q = it and KIND[it:getFullType()]
    if q then return q[1], q[2] end
end
function SC.type(kind, t) return "Base.EsperScroll" .. kind .. SC.Keys[t] end
function SC.name(kind, t) if EndLang.en then return ES.rankName(t, 2) .. " " .. (kind == "A" and _L("\232\166\186\233\134\146\229\141\183\232\187\184", 3718) or _L("\230\184\133\230\180\151\229\141\183\232\187\184", 3719)) end return (t >= ES.EX and ES.Tiers[t].name or SC.Keys[t] .. _L(" \231\180\154", 254)) .. (kind == "A" and _L("\232\166\186\233\134\146\229\141\183\232\187\184", 3718) or _L("\230\184\133\230\180\151\229\141\183\232\187\184", 3719)) end
function SC.make(kind, t)
    local it = instanceItem(SC.type(kind, t))
    if it then it:setName(SC.name(kind, t)) end
    return it
end
function SC.count(p, kind, t) return p:getInventory():getCountTypeRecurse(SC.type(kind, t)) end
function SC.death(t) return ES.conf().washSafe and 0 or SC.Death[t] end
-- \233\154\168\230\169\159\230\138\189\228\184\128\231\168\174 t \231\180\154\231\154\132\232\131\189\229\138\155\229\146\140\229\176\143\231\180\154
function SC.roll(t)
    local l = ES.byTier(t)
    local r, s = ZombRand(100), 1
    if r >= SUB[1] + SUB[2] then s = 3 elseif r >= SUB[1] then s = 2 end
    return l[ZombRand(#l) + 1], s
end
-- \233\129\142\229\160\180\230\148\190\229\136\176\228\187\128\233\186\188\230\153\130\229\128\153\231\130\186\230\173\162\239\188\136\232\168\152\230\153\130\233\150\147\239\188\140\228\184\141\232\168\152\233\150\139\233\151\156\239\188\154\228\184\173\233\128\148\232\162\171\229\136\165\231\154\132\228\186\139\230\137\147\230\150\183\228\185\159\228\184\141\230\156\131\229\141\161\228\189\143\239\188\137
local till = -1
function SC.isBusy() return ES.clock() < till end
local function busy(sec) till = sec and ES.clock() + sec or -1 end
-- \231\143\190\229\156\168\232\131\189\228\184\141\232\131\189\231\148\168\239\188\155\228\184\141\232\131\189\231\154\132\232\169\177\231\172\172\228\186\140\229\128\139\229\128\188\230\152\175\229\142\159\229\155\160
function SC.can(p, kind)
    local a = ES.power(p)
    if SC.isBusy() then return false, _L("\228\184\138\228\184\128\229\188\181\229\141\183\232\187\184\233\130\132\230\178\146\232\174\128\229\174\140", 3720) end
    if p:getVehicle() then return false, _L("\229\133\136\228\184\139\232\187\138\229\134\141\232\174\128", 3721) end
    if kind == "A" then
        if a then return false, a.t == ES.SYS and _L("\231\179\187\231\181\177\231\180\154\232\131\189\229\138\155\232\166\129\229\133\136\231\148\168\228\191\174\230\148\185\229\153\168\231\167\187\233\153\164", 3722) or _L("\228\189\160\229\183\178\231\182\147\230\156\137\232\131\189\229\138\155\228\186\134\239\188\140\229\133\136\231\148\168\230\184\133\230\180\151\229\141\183\232\187\184\230\180\151\230\142\137", 3723) end
        return true
    end
    if not a then return false, _L("\228\189\160\230\152\175\230\153\174\233\128\154\228\186\186\239\188\140\230\178\146\230\156\137\232\131\189\229\138\155\229\143\175\228\187\165\230\180\151", 3724) end
    if a.t == ES.SYS then return false, _L("\231\179\187\231\181\177\231\180\154\232\131\189\229\138\155\229\175\171\229\156\168\230\156\128\229\186\149\229\177\164\239\188\140\229\141\183\232\187\184\230\180\151\228\184\141\230\142\137\239\188\140\229\143\170\232\131\189\231\148\168\228\191\174\230\148\185\229\153\168\231\167\187\233\153\164", 3725) end
    return true
end

-- =====================================================================
-- \231\149\171\233\157\162\239\188\154\229\164\167\230\168\153\233\161\140\229\173\151\227\128\129\229\177\149\233\150\139\231\154\132\229\164\167\229\141\183\232\187\184\227\128\129\231\135\131\231\135\146
-- =====================================================================
-- T.titles \231\154\132\230\160\188\229\173\144\239\188\1540\239\189\1586 = F E D C B A S\239\188\1407 \233\157\158\229\135\161 8 \229\130\179\232\170\170 9 \231\165\158 10 \231\179\187\231\181\177 11 \232\166\186\233\134\146 12 \230\184\133\230\180\151 13 \231\148\159 14 \230\173\187 15 \230\153\174\233\128\154\228\186\186
local WASH = { skin = FX.SkinId.ice, c = { 0.55, 0.85, 1 }, k = { 0.95, 1, 1 }, circle = 1, bits = { 4, 56, 10 }, mist = { 0.7, 0.9, 1 }, s = { "wash", "washok" } }
local DEATH = { skin = FX.SkinId.blood, c = { 1, 0.06, 0.05 }, k = { 1, 0.55, 0.45 }, circle = 11, bits = { 4, 56 }, black = true, mist = { 0.25, 0.02, 0.03 }, s = { "washdie", "washdie" } }
local function tierSty(t, a)
    local c = ES.Tiers[t].c
    return { skin = FX.tierSkin(t), c = { c[1], c[2], c[3] }, k = { 0.55 + c[1] * 0.45, 0.55 + c[2] * 0.45, 0.55 + c[3] * 0.45 }, circle = a and a.circle or 5, bits = { 56, 55, 10 } }
end
-- \231\149\171\233\157\162\229\150\174\228\189\141\239\188\154\230\140\137 1080 \233\171\152\231\174\151\239\188\140\230\143\155\229\136\134\232\190\168\231\142\135\227\128\129\231\184\174\230\148\190\233\143\161\233\160\173\233\131\189\228\184\128\230\168\163\229\164\167
local function unit() local W, H = FX.size(); return H / 1080, W, H end
-- \228\184\128\229\128\139\230\168\153\233\161\140\229\173\151\239\188\155h \233\171\152\229\186\166\239\188\1361080 \233\171\152\231\154\132\231\149\171\233\157\162\232\163\161\231\154\132\229\131\143\231\180\160\239\188\137\227\128\130glint 0\239\189\1581 \228\184\128\233\129\147\229\133\137\229\190\158\229\183\166\230\142\131\229\136\176\229\143\179
local function title(i, x, y, h, c, a, light)
    local u = unit()
    h = h * u
    local w = h * 2
    if light then spr(T.titles, x, y, w, h, 0, c[1], c[2], c[3], a, i) return end
    spr(T.titles, x + 3 * u, y + 5 * u, w, h, 0, 0, 0, 0, a * 0.75, i)
    spr(T.titles, x, y, w, h, 0, c[1], c[2], c[3], a, i)
end
local function glint(i, x, y, h, c, q)
    if q <= 0 or q >= 1 then return end
    local u = unit()
    h = h * u
    local w = h * 2
    for j = -2, 2 do
        local p = q * 1.3 - 0.15 + j * 0.022
        if p > 0 and p < 0.976 then
            local x1, x2 = x - w / 2 + w * p, x - w / 2 + w * (p + 0.024)
            quad(T.titles, x1, y - h / 2, x2, y - h / 2, x2, y + h / 2, x1, y + h / 2, c[1], c[2], c[3], 1 - abs(j) * 0.28, i, p, 0, p + 0.024, 1)
        end
    end
end
-- \230\143\173\230\155\137\239\188\154\231\173\137\231\180\154\229\164\167\229\173\151\231\160\184\233\128\178\228\190\134\239\188\140\228\184\128\233\129\147\229\133\137\230\142\131\233\129\142\229\142\187\239\188\140\228\184\139\233\157\162\230\152\175\232\131\189\229\138\155\231\154\132\229\144\141\229\173\151
local CARDY = 0.215                              -- \229\164\167\229\173\151\231\154\132\228\184\173\229\191\131\229\156\168\231\149\171\233\157\162\229\164\154\233\171\152\231\154\132\229\156\176\230\150\185\239\188\154\228\186\186\231\137\169\233\160\173\233\160\130\228\184\138\230\150\185\239\188\140\228\184\141\230\147\139\232\135\137
-- \229\177\133\228\184\173\229\175\171\228\184\128\232\161\140\229\173\151\239\188\140zoom \230\148\190\229\164\167\229\185\190\229\128\141
local function put(tm, font, W, y, s, c, a, zoom)
    local x = W / 2 - tm:MeasureStringX(font, s) * zoom / 2
    tm:DrawString(font, x + 2, y + 2, zoom, s, 0, 0, 0, a * 0.9); tm:DrawString(font, x, y, zoom, s, c[1], c[2], c[3], a)
end
function SC.card(i, sty, name, line, big, life)
    life = life or 4.2
    local h = big or 300
    FX.add({ life = life, w0 = function(o, k, t)
        local u, W, H = unit()
        local a = fade(o, 0.10, 0.5)
        spr(T.dark, W / 2, H * 0.23, W * 1.25, h * 2.0 * u, 0, 0, 0, 0, 0.72 * a, 1)
        local q = out(t / 0.26)
        title(i, W / 2, H * CARDY, h * (2.3 - 1.3 * q) * (1 + 0.045 * k), { 0.45 + sty.c[1] * 0.55, 0.45 + sty.c[2] * 0.55, 0.45 + sty.c[3] * 0.55 }, min(1, t / 0.12) * a)
    end, w1 = function(o, k, t)
        local u, W, H = unit()
        local a = fade(o, 0.10, 0.5)
        local q = out(t / 0.26)
        local hh = h * (2.3 - 1.3 * q) * (1 + 0.045 * k)
        spr(T.glow, W / 2, H * CARDY, W * 0.62, h * 1.5 * u, 0, sty.c[1], sty.c[2], sty.c[3], (0.16 + 0.5 * max(0, 1 - t / 0.5)) * a)
        title(i, W / 2, H * CARDY, hh, sty.c, (0.10 + 0.8 * max(0, 1 - t / 0.45)) * a, true)
        glint(i, W / 2, H * CARDY, hh, sty.k, (t - 0.55) / 0.55); glint(i, W / 2, H * CARDY, hh, sty.k, (t - 2.2) / 0.7)
        -- \229\133\169\233\130\138\230\139\137\233\150\139\231\154\132\231\180\176\231\183\154
        local L = W * 0.30 * out((t - 0.15) / 0.5)
        if L > 4 then for d = -1, 1, 2 do
            band(T.beamcore, W / 2, H * CARDY + d * h * 0.62 * u, W / 2 + L, H * CARDY + d * h * 0.62 * u, 3 * u, sty.k[1], sty.k[2], sty.k[3], 0.9 * a, 0); band(T.beamcore, W / 2, H * CARDY + d * h * 0.62 * u, W / 2 - L, H * CARDY + d * h * 0.62 * u, 3 * u, sty.k[1], sty.k[2], sty.k[3], 0.9 * a, 0)
            spr(T.flare, W / 2 + L, H * CARDY + d * h * 0.62 * u, 60 * u, 60 * u, 0, sty.k[1], sty.k[2], sty.k[3], 0.8 * a); spr(T.flare, W / 2 - L, H * CARDY + d * h * 0.62 * u, 60 * u, 60 * u, 0, sty.k[1], sty.k[2], sty.k[3], 0.8 * a)
        end end
    end })
    FX.over(life, function(k, t, tm, W, H)
        local a = min(1, max(0, (t - 0.30) / 0.3)) * min(1, (life - t) / 0.5)
        if a <= 0.01 then return end
        local y = floor(H * CARDY + h * 0.62 * H / 1080 + 14)
        local z = 1.55 + 0.5 * (1 - out((t - 0.30) / 0.25))
        put(tm, FL, W, y, name, { 0.45 + sty.k[1] * 0.55, 0.45 + sty.k[2] * 0.55, 0.45 + sty.k[3] * 0.55 }, a, z)
        if line then put(tm, FM, W, y + U.height(FL) * 1.55 + 4, line, { 0.90, 0.92, 0.95 }, a * min(1, max(0, (t - 0.7) / 0.4)), 1.15) end
    end)
end
-- \230\135\184\229\156\168\233\160\173\233\160\130\231\154\132\229\164\167\229\141\183\232\187\184\227\128\130open 0\239\189\1581 \229\177\149\233\150\139\229\164\154\229\176\145\239\188\140burn 0\239\189\1581 \229\190\158\228\184\139\229\190\128\228\184\138\231\135\146\230\142\137\229\164\154\229\176\145
local function sheet(sx, sy, w, open, burn, a, r, g, b)
    local hr, hp = w * 0.142, w * 0.698 * open
    local y0 = sy - hp / 2 - hr
    local x1, x2 = sx - w / 2, sx + w / 2
    local keep = 1 - burn
    if open * keep > 0.01 then quad(T.bigscroll, x1, y0 + hr * 0.98, x2, y0 + hr * 0.98, x2, y0 + hr + hp * keep, x1, y0 + hr + hp * keep, r, g, b, a, 0, 0, 0.206, 1, 0.206 + 0.592 * open * keep) end
    quad(T.bigscroll, x1, y0, x2, y0, x2, y0 + hr, x1, y0 + hr, r, g, b, a, 0, 0, 0.079, 1, 0.203)
    local fall = burn * burn * w * 0.5
    local v = a * max(0, 1 - burn * 1.6)
    if v > 0.01 then quad(T.bigscroll, x1, y0 + hr + hp + fall, x2, y0 + hr + hp + fall, x2, y0 + hr * 2 + hp + fall, x1, y0 + hr * 2 + hp + fall, r, g, b, v, 0, 0, 0.797, 1, 0.921) end
    return y0 + hr + hp * keep, w * 0.56          -- \231\129\171\231\183\154\231\154\132\233\171\152\229\186\166\227\128\129\231\180\153\231\154\132\229\175\172\229\186\166
end
-- \229\141\183\232\187\184\229\190\158\230\137\139\232\163\161\233\163\155\232\181\183\228\190\134\227\128\129\229\177\149\233\150\139\227\128\129\228\184\138\233\157\162\231\154\132\230\179\149\233\153\163\228\186\174\232\181\183\228\190\134\227\128\129\231\135\146\230\136\144\229\133\137
local function bigScroll(p, sty, sec, paper, seal, burnAt)
    local seed = rnd(0, 9)
    FX.add({ life = sec, w0 = function(o, k, t)
        local e = out(t / 0.45)
        local x, y, z = p:getX(), p:getY(), p:getZ()
        local sx, sy = at(x, y, z, 90 + 128 * e + 5 * sin(t * 2.4))
        local burn = sm((t - burnAt) / max(0.1, sec - burnAt - 0.05))
        o.sx, o.sy, o.w = sx, sy, 50 + 138 * e
        o.fy, o.fw = sheet(sx, sy, o.w, sm((t - 0.18) / 0.45), burn, fade(o, 0.08, 0.1), paper[1], paper[2], paper[3])
        o.burn = burn
    end, w1 = function(o, k, t)
        if not o.sx then return end
        local a = fade(o, 0.2, 0.15)
        local v = sm((t - 0.35) / 0.5) * (1 - o.burn)
        local q = o.w * 0.50
        spr(T.glow, o.sx, o.sy, o.w * 1.9, o.w * 1.9, 0, sty.c[1], sty.c[2], sty.c[3], 0.35 * a)
        if v > 0.01 then
            spr(T.circles, o.sx, o.sy, q, q, t * 0.9, sty.c[1], sty.c[2], sty.c[3], (0.75 + 0.25 * sin(t * 9)) * v * a, seal); spr(T.circles, o.sx, o.sy, q * 0.52, q * 0.52, -t * 1.6, sty.k[1], sty.k[2], sty.k[3], 0.7 * v * a, 15)
            spr(T.flare, o.sx, o.sy, q * 1.2, q * 1.2, 0, sty.k[1], sty.k[2], sty.k[3], 0.35 * v * a)
        end
        if o.burn > 0.01 and o.burn < 0.995 then
            -- \228\184\128\230\162\157\228\186\130\231\171\132\231\154\132\231\129\171\231\183\154\239\188\154\231\129\171\232\139\151\229\164\167\229\176\143\227\128\129\229\191\171\230\133\162\227\128\129\228\189\141\231\189\174\233\131\189\228\184\141\228\184\128\230\168\163
            for i = 0, 11 do
                local r1, r2 = sin(i * 12.9 + seed * 3.1), sin(i * 7.7 + seed * 5.3 + 1)
                local f = floor(t * (24 + 5 * r1) + i * 11 + seed * 7) % 32
                local fx = o.sx + (i / 11 - 0.5 + 0.03 * r2) * o.fw * 1.02
                local h = 70 + 34 * r1 + 12 * sin(t * 13 + i * 2.1)
                local dy = 9 + 5 * r2
                spr(T.flame, fx, o.fy + dy, h * 0.66, h, 0.10 * r2, sty.c[1], sty.c[2] * 0.9, sty.c[3] * 0.8, 0.70, f, 0.92); spr(T.flamecore, fx, o.fy + dy - 2, h * 0.42, h * 0.70, 0.10 * r2, sty.k[1], sty.k[2], sty.k[3], 0.55, f, 0.92)
            end
            spr(T.glow, o.sx, o.fy, o.fw * 1.5, 70, 0, sty.c[1], sty.c[2], sty.c[3], 0.7)
            if (o.next or 0) <= t then
                o.next = t + 0.02
                -- \231\135\146\228\184\139\228\190\134\231\154\132\231\180\153\231\129\176\229\146\140\231\129\171\230\152\159
                local x, y, z = p:getX(), p:getY(), p:getZ()
                local d = rnd(-0.75, 0.75)
                FX.p(col({ tex = T.bits, f = ZombRand(3) == 0 and 10 or 56, x = x + d, y = y - d, z = z, up = 218 - (o.fy - o.sy), vx = rnd(-0.5, 0.5), vy = rnd(-0.5, 0.5), vz = rnd(30, 150), life = rnd(0.6, 1.3), s0 = rnd(8, 18), s1 = 3, a = 1 }, ZombRand(2) == 0 and sty.c or sty.k))
            end
        end
    end })
end
-- \229\155\155\233\157\162\229\133\171\230\150\185\231\154\132\229\133\137\233\187\158\229\190\128\232\186\171\228\184\138\232\129\154
local function gather(p, sty, sec, rate, far)
    local nx = 0
    ES.during(sec, function(dt, t)
        local x, y, z = p:getX(), p:getY(), p:getZ()
        while nx <= t do
            nx = nx + rate * (1.4 - t / sec)
            local a, d = rnd(0, TAU), rnd(far * 0.5, far)
            local fx, fy = x + cos(a) * d, y + sin(a) * d
            local life = rnd(0.45, 0.8)
            FX.p(col({ tex = T.bits, f = ZombRand(4) == 0 and 57 or 56, x = fx, y = fy, z = z, up = rnd(0, 90), x0 = fx, y0 = fy, home = p, vz = rnd(20, 60), life = life, s0 = rnd(12, 26), s1 = 6, a = 1 }, ZombRand(3) == 0 and sty.k or sty.c))
        end
        return p:isDead()
    end)
end
-- \229\191\131\232\183\179\239\188\154\232\129\178\233\159\179\229\138\160\231\149\171\233\157\162\229\190\128\232\163\161\231\184\174\228\184\128\228\184\139
local function beat(red)
    FX.sound("heart"); FX.shake(2.2, 0.16)
    FX.screen(0.32, function(P, k) P.vig = max(P.vig, 0.75 * (1 - k)); if red then P.ts = max(P.ts, 0.45 * (1 - k)); P.tr, P.tg, P.tb = 1, 0.45, 0.42 end; P.split = max(P.split, 0.25 * (1 - k)) end)
end
-- \232\186\171\233\130\138\231\154\132\230\174\173\229\177\141\232\162\171\230\176\163\230\181\170\230\142\168\229\128\146\239\188\136\228\184\141\229\130\183\232\161\128\239\188\137
local function blow(p, r, power)
    local x, y, z = p:getX(), p:getY(), p:getZ()
    for _, o in ipairs(Z.near(x, y, z, r)) do ES.after(math.sqrt(o.d) / r * 0.12, function() if not o.z:isDead() then Z.hurt(o.z, 0.01, { src = { x = x, y = y }, push = power, down = true, quiet = true }) end end) end
end

-- =====================================================================
-- \232\166\186\233\134\146
-- =====================================================================
-- a\227\128\129sub \229\143\175\228\187\165\230\140\135\229\174\154\239\188\136\228\191\174\230\148\185\229\153\168\231\148\168\239\188\137\239\188\140\228\184\141\231\181\166\229\176\177\230\140\137\231\173\137\231\180\154\233\154\168\230\169\159\227\128\130risk = true\239\188\154\231\156\159\231\154\132\232\174\128\229\141\183\232\187\184\239\188\140\229\143\175\232\131\189\232\162\171\229\143\141\229\153\172\229\143\151\229\130\183
function SC.awaken(p, t, a, sub, risk)
    if not a then a, sub = SC.roll(t) end
    sub = sub or 2
    t = a.t
    local sty = S[a.sty] or S.force
    local hue = tierSty(t)
    local sev = risk and ES.wounds and ES.wounds.roll(t) or nil
    busy(sev and 8.5 or 6)
    p:getModData().espRead = (p:getModData().espRead or 0) + 1
    -- \230\133\162\230\133\162\232\185\178\228\184\139\232\147\132\229\138\155\239\188\140\229\136\176\233\187\158\231\140\155\229\156\176\229\188\181\233\150\139
    local dir = p:getDirectionAngle() / 57.29578
    local T1 = ES.playMove(p, "awaken", dir, hue, min(t, 9), 1.7, 0.46)
    if T1 < 0.5 then T1 = 2.2 end
    ES.safeFor(T1 + (sev and 1.9 or 2.2))
    FX.sound("awaken1"); FX.sound("scrollburn")
    if t >= 5 then ES.after(max(0, T1 - 1.6), function() FX.sound("riser") end) end
    FX.bars(T1 + 0.45, 0.4, 0.40); FX.push(p, 1.08 + t * 0.011, T1 + 0.25, T1, 0.22); FX.dof(p, T1 + 0.2, 0.75, 0.15, T1 * 0.6, 0.2)
    FX.dim(T1, 0.10 + t * 0.006, 0.7, 0.05); FX.grade(hue, T1 + 2.4, 0.85, 0.6, 1.0)
    FX.skin(p, sty, T1 + 0.2, 0.9, { inn = T1 * 0.7, out = 0.1 })
    bigScroll(p, hue, T1 - 0.05, { 1, 0.96, 0.88 }, sty.circle or 5, T1 * 0.42)
    gather(p, hue, T1 - 0.1, 0.030 - t * 0.0018, 4 + t * 0.5)
    local x, y, z = p:getX(), p:getY(), p:getZ()
    -- \232\133\179\228\184\139\231\154\132\233\153\163\228\184\128\229\177\164\228\184\128\229\177\164\233\187\158\228\186\174
    for i = 0, min(3, floor(t / 3)) do ES.after(i * 0.34, function() FX.circle(x, y, z, 1.7 + i * 1.05 + t * 0.10, T1 + 1.6 - i * 0.34, hue, { follow = p, spin = (i % 2 == 0 and 1 or -1) * (0.7 + i * 0.35), f = i == 0 and sty.circle or ({ 5, 15, 9 })[i], inner = i == 0 }) end) end
    for _, q in ipairs({ 0.15, 0.95, 1.50, 1.90 }) do if q < T1 - 0.1 then ES.after(q, function() beat() end) end end
    -- \229\144\140\231\173\137\231\180\154\231\154\132\232\131\189\229\138\155\229\144\141\229\173\151\233\163\155\229\191\171\229\156\176\231\191\187\239\188\140\230\156\128\229\190\140\229\129\156\229\156\168\230\138\189\228\184\173\231\154\132\233\130\163\229\128\139
    local pool = ES.byTier(t)
    local cur, nextT = pool[ZombRand(#pool) + 1].name, 0
    FX.over(T1, function(k, tt, tm, W, H)
        if tt >= nextT then nextT = tt + 0.045 + 0.13 * k * k * k; cur = k > 0.97 and a.name or pool[ZombRand(#pool) + 1].name end
        local v = min(1, tt / 0.4)
        local yy = floor(H * 0.70)
        put(tm, FL, W, yy, cur, hue.k, v * (0.80 + 0.20 * sin(tt * 40)), 1.7 + 0.35 * k * k)
    end)
    ES.after(T1, function()
        if p:isDead() then busy(); return end
        x, y, z = p:getX(), p:getY(), p:getZ()
        ES.setPower(p, a.id, sub, true)
        FX.sound("awaken2"); FX.sound("rankup"); if t >= 7 then FX.sound("braam"); FX.sound("deep") end; if t >= 9 then FX.sound("subdrop") end
        FX.flash(hue.k, 0.30 + t * 0.03, 0.55); FX.shake(7 + t * 1.5, 0.9 + t * 0.05); FX.kick(0, -1, 0.6 + t * 0.12)
        if t >= 6 then FX.impactFrame(0.09, hue.k, 1) end
        FX.slow(0.22, 0.16 + t * 0.025, 0.55); FX.streak(1.0, 0.5 + t * 0.05, 0.03, 0.8); FX.rays(p, 1.6, 0.45 + t * 0.05, 0.04, 1.3); FX.tint(sty, 2.2, 0.9)
        FX.push(p, 1.06, 1.1, 0.05, 1.0)
        for i = 0, 2 do ES.after(i * 0.11, function() FX.wave(x, y, z, 5 + t * 0.9 + i * 1.5, 0.8, 1, true); FX.ring(x, y, z, 0.3, 3 + t * 0.75 + i * 0.8, 0.8, i == 1 and sty.k or sty.c, i, 0.95) end) end
        FX.pillar(x, y, z, 80 + t * 17, 620 + t * 95, 2.0, sty, { follow = p }); FX.pillar(x, y, z, 30 + t * 7, 900, 2.4, hue, { follow = p })
        FX.skin(p, sty, 5, 1, { inn = 0.05, out = 1.6 }); FX.aura(p, 3.2, sty, { h = 230 + t * 14, a = 0.45 })
        FX.sparks(x, y, z, sty, 8 + t * 2, 2 + t * 0.3); FX.bits(x, y, z, sty, { n = 22 + t * 4, sp = 3 + t * 0.3, vz = 330, g = 210, up = 60, size = 20, life = 1.7 })
        if t >= 5 then FX.decal("crack", x, y, z, 1.6 + t * 0.22, 9, sty.c, rint(4) - 1, true) end
        if sty.elec or t >= 8 then for i = 0, 2 + t - 5 do ES.after(rnd(0.05, 0.9), function() local q = rnd(0, TAU); local d = rnd(1.5, 3 + t * 0.4); FX.strike(x + cos(q) * d, y + sin(q) * d, z, sty, 0.7, i > 1) end) end end
        FX.light(x, y, z, sty.c, 7 + t, 1.6)
        blow(p, 2.5 + t * 0.55, 2 + t * 0.5)
        ES.after(0.45, function()
            SC.card(t - 1, { c = ES.Tiers[t].c, k = hue.k }, ES.rankName(t, sub) .. _L("\227\128\140", 5907) .. a.name .. _L("\227\128\141", 919), a.intro, 215 + t * 7, sev and 2.4 or 4.6)
            if t >= 7 then ES.after(0.22, function() FX.sound("braam"); FX.shake(6, 0.3) end) end
        end)
        ES.after(1.7, function() ES.release() end)
        -- \232\186\171\233\171\148\230\137\191\229\143\151\228\184\141\228\189\143\239\188\154\229\144\141\229\173\151\233\130\132\230\178\146\230\149\163\229\142\187\239\188\140\229\138\155\233\135\143\229\176\177\229\143\141\229\146\172\228\184\128\229\143\163
        if sev then ES.after(2.15, function() ES.backlash(p, sty, sev, "scroll", _L("\229\138\155\233\135\143\229\143\141\229\153\172", 3726)) end) end
        ES.say(p, _L("\232\166\186\233\134\146\239\188\154", 3385) .. ES.rankName(t, sub) .. _L("\227\128\140", 5907) .. a.name .. _L("\227\128\141", 919), true)
    end)
    return a, sub
end

-- =====================================================================
-- \230\184\133\230\180\151
-- =====================================================================
-- \228\191\174\230\148\185\229\153\168\232\163\161\233\150\139\232\145\151\228\191\157\229\145\189\231\154\132\229\138\159\232\131\189\230\153\130\239\188\140\230\184\133\230\180\151\229\164\177\230\149\151\228\185\159\230\173\187\228\184\141\228\186\134
local function guarded(p)
    local ET = EndTrainer
    if not ET or not ET.has or not ET.has("trainer") or not ET.cheatOn then return nil end
    if ET.cheatOn(p, "GodMod") then return _L("\228\184\138\229\184\157\230\168\161\229\188\143", 14) end
    local d = p:getModData().EndTrainer
    if d and d.noDeath then return _L("\229\133\141\230\173\187\228\191\157\232\173\183", 886) end
end
local function die(p)
    if p:isDead() then return end
    if ES.mp then ES.send("die") end
    p:setAvoidDamage(false); p:setGodMod(false)
    p:getBodyDamage():setOverallBodyHealth(0)
    p:Kill(nil)
end
-- force\239\188\154true \228\184\128\229\174\154\230\136\144\229\138\159\239\188\140false \228\184\128\229\174\154\229\164\177\230\149\151\239\188\140nil \230\140\137\230\166\130\231\142\135
function SC.wash(p, t, force)
    local a, sub0, d = ES.power(p)
    if not a then return false end
    local chance = SC.death(t)
    local fail = force == nil and ZombRand(1000) < chance * 10 or force == false
    local sty = S[a.sty] or S.force
    local hue = tierSty(a.t)
    local seal = tierSty(t)
    busy(7.2)
    local T2 = 4.1
    local dir = p:getDirectionAngle() / 57.29578
    ES.playMove(p, "agony", dir, WASH, 5, T2 - 1.5, 1.0)
    ES.safeFor(T2 + 1.5)
    FX.sound("wash"); FX.sound("whisper")
    FX.bars(T2 + 0.35, 0.5, 0.30); FX.push(p, 1.17, T2 + 0.1, T2, 0.2); FX.dof(p, T2 + 0.1, 0.85, 0.46, 1.2, 0.2); FX.dim(T2, 0.15, 0.9, 0.05); FX.grade(WASH, T2 + 0.4, 0.75, 0.8, 0.4)
    FX.skin(p, sty, T2, 0.95, { inn = 0.3, out = 0.1, wave = 23 })
    bigScroll(p, seal, T2 - 0.05, { 0.80, 0.90, 1 }, 1, T2 * 0.60)
    local x, y, z = p:getX(), p:getY(), p:getZ()
    FX.circle(x, y, z, 1.8 + a.t * 0.16, T2, sty, { follow = p, spin = -2.4 }); FX.circle(x, y, z, 3.4, T2, WASH, { follow = p, spin = 0.8, inner = false, f = 15, a = 0.6 })
    -- \232\131\189\229\138\155\232\162\171\228\184\128\231\181\178\228\184\128\231\181\178\230\138\189\229\135\186\228\190\134\239\188\140\229\190\128\233\160\173\233\160\130\231\154\132\229\141\183\232\187\184\232\163\161\233\163\155\239\188\155\230\176\180\228\184\128\230\168\163\231\154\132\229\133\137\229\190\158\232\133\179\228\184\139\230\188\171\228\184\138\228\190\134
    local ns, nw = 0, 0
    ES.during(T2, function(dt, tt)
        x, y, z = p:getX(), p:getY(), p:getZ()
        while ns <= tt do
            ns = ns + 0.016
            local q = rnd(0, TAU)
            FX.p(col({ tex = T.bits, f = ZombRand(4) == 0 and 57 or 56, x = x + cos(q) * 0.22, y = y + sin(q) * 0.22, z = z, up = rnd(20, 125), vx = cos(q) * 0.7, vy = sin(q) * 0.7, vz = rnd(150, 330), drag = 1.4, life = rnd(0.5, 0.9), s0 = rnd(10, 24), s1 = 4, a = 1 }, ZombRand(3) == 0 and sty.k or sty.c))
        end
        if tt >= nw then nw = tt + 0.10; local q, r = rnd(0, TAU), rnd(0.5, 1.5); FX.mist(x + cos(q) * r, y + sin(q) * r, z, WASH.mist, 130, 1.1, 0.30, 8) end
        FX.bend(4, x, y, z, 60, 1.5, 0.10 * sm(tt / T2), 1)
        return p:isDead()
    end)
    -- \229\191\131\232\183\179\232\182\138\228\190\134\232\182\138\229\191\171
    local bt, gap = 0.2, 0.95
    while bt < T2 - 0.15 do ES.after(bt, function() beat(chance > 0) end); bt = bt + gap; gap = max(0.26, gap * 0.80) end
    -- \231\148\159\230\173\187\230\162\157\239\188\154\230\140\135\233\135\157\228\190\134\229\155\158\230\147\186\239\188\140\232\182\138\228\190\134\232\182\138\230\133\162\239\188\140\229\129\156\229\156\168\229\147\170\233\130\138\229\176\177\230\152\175\229\147\170\233\130\138
    local pdie = chance / 100
    local stop
    if fail then stop = pdie * rnd(0.12, 0.93) else stop = pdie + (1 - pdie) * rnd(0.08, 0.90) end
    if chance > 0 then
        FX.add({ life = T2 + 0.7, w0 = function(o, k, tt)
            local u, W, H = unit()
            local v = fade(o, 0.4, 0.3)
            local w, h, x0, y0 = 620 * u, 20 * u, W / 2 - 310 * u, H * 0.715
            spr(T.dark, W / 2, y0 + h / 2, w * 1.5, 190 * u, 0, 0, 0, 0, 0.7 * v, 1)
            FX.rect(x0 - 3 * u, y0 - 3 * u, w + 6 * u, h + 6 * u, { 0.04, 0.05, 0.07 }, 0.95 * v)
            FX.rect(x0, y0, w * pdie, h, { 0.62, 0.05, 0.05 }, v); FX.rect(x0 + w * pdie, y0, w * (1 - pdie), h, { 0.16, 0.50, 0.66 }, v)
            local off = EndLang.en and 72 or 46; title(14, x0 - off * u, y0 + h / 2, 62, { 1, 0.35, 0.30 }, v); title(13, x0 + w + off * u, y0 + h / 2, 62, { 0.55, 0.92, 1 }, v)
        end, w1 = function(o, k, tt)
            local u, W, H = unit()
            local v = fade(o, 0.4, 0.3)
            local w, h, x0, y0 = 620 * u, 20 * u, W / 2 - 310 * u, H * 0.715
            local e = 1 - (1 - min(1, tt / T2)) ^ 2.6
            local q = (10 + stop) * e
            q = q - floor(q / 2) * 2
            if q > 1 then q = 2 - q end
            local px = x0 + w * q
            local red = q < pdie
            local c = red and DEATH or WASH
            FX.rect(x0, y0 + 2 * u, w * pdie, h * 0.35, { 1, 0.25, 0.2 }, 0.35 * v); FX.rect(x0 + w * pdie, y0 + 2 * u, w * (1 - pdie), h * 0.35, { 0.5, 0.9, 1 }, 0.35 * v)
            band(T.beamcore, px, y0 - 24 * u, px, y0 + h + 24 * u, 9 * u, 1, 1, 1, v, 0); band(T.glow, px, y0 - 40 * u, px, y0 + h + 40 * u, 46 * u, c.c[1], c.c[2], c.c[3], 0.9 * v)
            spr(T.flare, px, y0 + h / 2, 120 * u, 120 * u, tt * 2, c.k[1], c.k[2], c.k[3], 0.7 * v)
        end })
        FX.over(T2 + 0.7, function(k, tt, tm, W, H)
            local v = min(1, tt / 0.4) * min(1, (T2 + 0.7 - tt) / 0.3)
            put(tm, FL, W, floor(H * 0.790), _L("\230\173\187\228\186\161\230\166\130\231\142\135 ", 3727) .. chance .. "%", { 1, 0.66, 0.55 }, v, 1.2)
        end)
    end
    ES.after(T2, function()
        if p:isDead() then busy(); return end
        x, y, z = p:getX(), p:getY(), p:getZ()
        ES.setPower(p, nil, nil, true)
        local by = fail and guarded(p)
        if fail then
            FX.sound("washdie"); FX.sound("subdrop"); FX.shake(20, 1.0); FX.flash(DEATH.k, 0.55, 0.5); FX.impactFrame(0.13, { 1, 0.10, 0.08 }, 1); FX.slow(0.18, 0.45, 0.8)
            FX.screen(2.6, function(P, k) local e = min(1, k * 8) * (1 - k); P.ts = max(P.ts, 0.8 * e); P.tr, P.tg, P.tb = 1, 0.25, 0.22; P.vig = max(P.vig, 0.9 * e) end)
            FX.screen(0.8, function(P, k) FX.bend(6, x, y, z, 60, 3.2, 0.95 * (1 - k), 1) end)
            for i = 0, 2 do ES.after(i * 0.08, function() FX.wave(x, y, z, 4 + i, 0.6, 1, true); FX.ring(x, y, z, 0.2, 3 + i, 0.6, i == 1 and DEATH.k or DEATH.c, i, 0.95) end) end
            FX.bits(x, y, z, S.blood, { n = 46, sp = 4.5, vz = 300, g = 520, up = 70, size = 20, life = 1.2 }); FX.sparks(x, y, z, DEATH, 16, 2.5); FX.decal("crack", x, y, z, 2.2, 14, { 0.7, 0.02, 0.03 }, rint(4) - 1, true)
            SC.card(14, DEATH, by and _L("\230\184\133\230\180\151\229\164\177\230\149\151\239\188\140", 3728) .. by .. _L("\228\191\157\228\189\143\228\186\134\228\189\160\231\154\132\229\145\189", 3729) or _L("\230\184\133\230\180\151\229\164\177\230\149\151", 3730), by and _L("\232\131\189\229\138\155\229\183\178\231\182\147\230\180\151\230\142\137\228\186\134", 3731) or _L("\232\131\189\229\138\155\229\146\140\228\189\160\228\184\128\232\181\183\231\135\146\230\136\144\228\186\134\231\129\176", 3732), 290, by and 3.6 or 4.4)
            if by then ES.release(); ES.say(p, _L("\230\184\133\230\180\151\229\164\177\230\149\151\239\188\140\228\189\134\230\152\175", 3733) .. by .. _L("\230\149\145\228\186\134\228\189\160", 3734), true)
            else ES.after(1.7, function() busy(); ES.stopMove(); die(p) end) end          -- \232\174\147\228\186\186\231\156\139\230\184\133\233\130\163\229\128\139\227\128\140\230\173\187\227\128\141\229\173\151\239\188\140\229\134\141\229\128\146\228\184\139
            return
        end
        FX.sound("washok"); FX.flash(WASH.k, 0.5, 0.8); FX.shake(8, 0.5); FX.slow(0.30, 0.18, 0.5); FX.rays(p, 1.8, 0.8, 0.05, 1.5); FX.streak(1.0, 0.7, 0.03, 0.8); FX.tint(WASH, 1.8, 0.8)
        FX.screen(0.6, function(P, k) FX.bend(6, x, y, z, 60, 2.4, 0.7 * (1 - k), 1) end)
        FX.pillar(x, y, z, 150, 1000, 1.7, WASH, { follow = p })
        for i = 0, 2 do ES.after(i * 0.14, function() FX.wave(x, y, z, 5 + i * 1.6, 0.8, 0.8, true); FX.ring(x, y, z, 0.3, 3.4 + i, 0.9, i == 1 and WASH.k or WASH.c, i, 0.9) end) end
        FX.bits(x, y, z, sty, { n = 40, sp = 4, vz = 260, g = 90, up = 70, size = 20, life = 1.8 }); FX.skin(p, WASH, 2.2, 0.9, { inn = 0.05, out = 1.2 })
        blow(p, 4, 2.5); FX.light(x, y, z, WASH.c, 12, 1.2)
        ES.after(0.25, function() SC.card(12, { c = { 0.62, 0.88, 1 }, k = { 0.95, 1, 1 } }, _L("\227\128\140", 53) .. a.name .. _L("\227\128\141\229\183\178\231\182\147\230\180\151\230\142\137", 3735), _L("\228\189\160\229\143\136\230\152\175\230\153\174\233\128\154\228\186\186\228\186\134\239\188\140\229\143\175\228\187\165\233\135\141\230\150\176\232\166\186\233\134\146", 3736), 230, 3.8) end)
        ES.release()
        ES.say(p, _L("\230\184\133\230\180\151\230\136\144\229\138\159\239\188\140\232\131\189\229\138\155\227\128\140", 3737) .. a.name .. _L("\227\128\141\230\178\146\230\156\137\228\186\134", 3738), true)
    end)
    return true
end

-- =====================================================================
-- \232\174\128\239\188\154\233\155\153\230\137\139\230\138\138\229\141\183\232\187\184\229\177\149\233\150\139\239\188\140\231\156\139\229\174\140\229\134\141\231\153\188\229\139\149\227\128\130\232\181\176\229\139\149\227\128\129\230\140\168\230\137\147\230\156\131\228\184\173\230\150\183\239\188\140\229\141\183\232\187\184\233\130\132\229\156\168
-- =====================================================================
EsperRead = ISBaseTimedAction:derive("EsperRead")
function EsperRead:new(p, it)
    local o = ISBaseTimedAction.new(self, p)
    o.item = it
    o.stopOnWalk, o.stopOnRun, o.stopOnAim = true, true, true
    o.maxTime = p:isTimedActionInstant() and 1 or 125
    return o
end
function EsperRead:isValid() return self.character:getInventory():contains(self.item) and not self.character:getVehicle() end
function EsperRead:start()
    self.character:setVariable("EspSpeed", 0.62)
    self:setActionAnim("Esp_read")
    self:setOverrideHandModels(self.item, nil)
    self.item:setJobType(_L("\233\150\177\232\174\128", 3739))
    self.character:playSound("Esper_scroll")
    self.t0 = ES.clock()
end
function EsperRead:update()
    self.item:setJobDelta(self:getJobDelta())
    -- \231\180\153\233\157\162\228\184\138\231\154\132\229\133\137\231\133\167\229\136\176\232\135\137\228\184\138\239\188\140\229\173\151\228\184\128\229\128\139\229\128\139\233\163\132\232\181\183\228\190\134
    local t = ES.clock()
    if t - (self.nt or 0) > 0.07 then
        self.nt = t
        local kind, g = SC.of(self.item)
        if kind then
            local p = self.character
            local sty = kind == "A" and tierSty(g) or WASH
            local q = p:getDirectionAngle() / 57.29578
            local x, y = p:getX() + cos(q) * 0.5, p:getY() + sin(q) * 0.5
            FX.p(col({ tex = T.bits, f = 16 + ZombRand(24), x = x + rnd(-0.2, 0.2), y = y + rnd(-0.2, 0.2), z = p:getZ(), up = rnd(60, 95), vz = rnd(40, 90), life = rnd(0.6, 1), s0 = 20, s1 = 12, a = 0.9 }, ZombRand(2) == 0 and sty.c or sty.k))
        end
    end
end
function EsperRead:stop() self.item:setJobDelta(0); ISBaseTimedAction.stop(self) end
function EsperRead:perform()
    local p, it = self.character, self.item
    it:setJobDelta(0)
    local kind, t = SC.of(it)
    local ok, why = SC.can(p, kind)
    ISBaseTimedAction.perform(self)
    if not ok then ES.say(p, why, false); return end
    if ES.mp then ES.send("use", { id = it:getID() }) end
    p:getInventory():Remove(it)
    if ISInventoryPage then ISInventoryPage.renderDirty = true end
    ES.after(0.05, function() if kind == "A" then SC.awaken(p, t, nil, nil, true) else SC.wash(p, t) end end)
end
function SC.read(p, it)
    local kind = SC.of(it)
    local ok, why = SC.can(p, kind)
    if not ok then ES.say(p, why, false); return false end
    if it:getContainer() ~= p:getInventory() then ISTimedActionQueue.add(ISInventoryTransferAction:new(p, it, it:getContainer(), p:getInventory())) end
    ISTimedActionQueue.add(EsperRead:new(p, it))
    return true
end

-- =====================================================================
-- \229\143\179\233\141\181\232\143\156\229\150\174\227\128\129\233\188\160\230\168\153\232\170\170\230\152\142
-- =====================================================================
function SC.warn(t) return ES.wounds and ES.wounds.chance(t) > 0 and _L("\233\150\177\232\174\128\229\143\175\232\131\189\229\176\142\232\135\180\229\141\177\233\154\170", 3740) or nil end
-- \232\170\170\230\152\142\239\188\154{ \230\150\135\229\173\151, \233\161\143\232\137\178 } \228\184\128\232\161\140\228\184\128\232\161\140
function SC.lines(kind, t)
    if kind == "A" then
        local bad = SC.warn(t)
        return { { _L("\232\174\128\229\174\140\228\187\165\229\190\140\233\154\168\230\169\159\232\166\186\233\134\146\228\184\128\231\168\174", 3741) .. ((t >= ES.EX or EndLang.en) and "" or " ") .. ES.rankName(t, 2) .. _L("\232\131\189\229\138\155\239\188\140\228\184\128\229\133\177 ", 3742) .. #ES.byTier(t) .. _L(" \231\168\174\239\188\140\229\176\143\231\180\154\239\188\136-\227\128\129\230\153\174\233\128\154\227\128\129+\239\188\137\228\185\159\230\152\175\233\154\168\230\169\159\231\154\132\227\128\130", 3743) }, { _L("\229\183\178\231\182\147\230\156\137\232\131\189\229\138\155\231\154\132\228\186\186\232\166\129\229\133\136\231\148\168\230\184\133\230\180\151\229\141\183\232\187\184\230\180\151\230\142\137\239\188\140\230\137\141\232\131\189\229\134\141\232\166\186\233\134\146\227\128\130", 3744), U.C.dim }, bad and { bad, U.C.bad } }
    end
    local q = SC.death(t)
    return { { _L("\230\180\151\230\142\137\232\186\171\228\184\138\231\154\132\232\131\189\229\138\155\239\188\140\232\174\138\229\155\158\230\153\174\233\128\154\228\186\186\239\188\140\228\185\139\229\190\140\229\143\175\228\187\165\233\135\141\230\150\176\232\166\186\233\134\146\227\128\130", 3745) }, q > 0 and { _L("\230\173\187\228\186\161\230\166\130\231\142\135 ", 3727) .. q .. _L("%\239\188\154\230\184\133\230\180\151\229\164\177\230\149\151\230\156\131\231\149\182\229\160\180\230\173\187\228\186\161\227\128\130\229\141\183\232\187\184\231\173\137\231\180\154\232\182\138\233\171\152\232\182\138\229\174\137\229\133\168\239\188\140\231\165\158\231\180\154\228\184\141\230\156\131\230\173\187\227\128\130", 3746), U.C.bad } or { _L("\233\128\153\229\188\181\229\141\183\232\187\184\228\184\141\230\156\131\230\173\187\228\186\186\227\128\130", 3747), U.C.good }, { _L("\229\188\183\229\140\150\232\151\165\229\138\145\231\154\132\230\149\136\230\158\156\228\184\141\229\143\151\229\189\177\233\159\191\227\128\130\231\179\187\231\181\177\231\180\154\232\131\189\229\138\155\230\180\151\228\184\141\230\142\137\227\128\130", 3748), U.C.dim } }
end
local function onMenu(i, menu, items)
    if i ~= 0 then return end
    local p, it = getSpecificPlayer(0), nil
    for _, v in ipairs(items) do
        local q = v
        if not instanceof(v, "InventoryItem") then q = v.items and v.items[1] end
        if q and SC.of(q) then it = q; break end
    end
    if not it then return end
    local kind, t = SC.of(it)
    local ok, why = SC.can(p, kind)
    local o = menu:addOptionOnTop((t >= ES.EX and _L("\233\150\177\232\174\128", 3739) or _L("\233\150\177\232\174\128 ", 3749)) .. SC.name(kind, t), it, function(q) SC.read(p, q) end)
    o.iconTexture = it:getTex()
    local tip = ISToolTip:new()
    tip:initialise(); tip:setVisible(false)
    local l = {}
    for _, r in ipairs(SC.lines(kind, t)) do local c = r[2]; l[#l + 1] = (c and "<RGB:" .. N(c[1]) .. "," .. N(c[2]) .. "," .. N(c[3]) .. "> " or "<RGB:1,1,1> ") .. r[1] end
    tip.description = table.concat(l, " <LINE> ")
    if not ok then tip.description = tip.description .. " <LINE> <RGB:1,0.5,0.4> " .. why; o.notAvailable = true; o.onSelect = nil end
    o.toolTip = tip
end
if ISToolTipInv and not ES.tipS0 then
    ES.tipS0 = ISToolTipInv.render
    ISToolTipInv.render = function(self)
        ES.tipS0(self)
        if ISContextMenu.instance and ISContextMenu.instance.visibleCheck then return end
        local kind, t = Esper.scroll.of(self.item)
        if kind then Esper.scroll.tip(self, kind, t, self.height + 3) end
    end
end
function SC.tip(el, kind, t, y)
    local c = ES.Tiers[t].c
    local hs = U.height(FS)
    local key = kind .. t .. SC.death(t) .. tostring(SC.warn(t))
    if el.espKey ~= key then
        local l = {}
        for _, r in ipairs(SC.lines(kind, t)) do for _, q in ipairs(U.wrap(r[1], 330)) do l[#l + 1] = { q, r[2] or U.C.text } end end
        l[#l + 1] = { _L("\229\143\179\233\141\181\233\150\177\232\174\128\227\128\130\232\174\128\231\154\132\230\153\130\229\128\153\232\181\176\229\139\149\230\156\131\228\184\173\230\150\183\239\188\140\229\141\183\232\187\184\233\130\132\229\156\168\227\128\130", 3750), U.C.gold }
        el.espKey, el.espL = key, l
    end
    local w, h = 350, #el.espL * hs + 16
    local x = min(0, getCore():getScreenWidth() - el:getAbsoluteX() - w)
    if el:getAbsoluteY() + y + h > getCore():getScreenHeight() then y = -h - 3 end
    el:drawRect(x, y, w, h, 0.94, 0.05, 0.055, 0.075); el:drawRectBorder(x, y, w, h, 0.9, c[1], c[2], c[3])
    for i, r in ipairs(el.espL) do U.text(el, r[1], x + 10, y + 8 + (i - 1) * hs, r[2]) end
end

-- =====================================================================
-- \233\135\142\229\164\150\230\142\137\232\144\189\239\188\154\229\185\190\231\142\135\233\157\158\229\184\184\228\189\142\239\188\140\229\156\150\230\155\184\233\164\168\227\128\129\230\155\184\229\186\151\227\128\129\230\149\153\229\160\130\227\128\129\231\149\182\233\139\170\227\128\129\229\175\166\233\169\151\229\174\164\231\168\141\229\190\174\233\171\152\228\184\128\233\187\158\227\128\130\232\166\186\233\134\146\229\141\183\232\187\184\229\143\170\230\156\137 F \231\180\154\239\188\140\230\184\133\230\180\151\229\141\183\232\187\184\229\144\132\231\180\154\233\131\189\230\156\137\239\188\140\232\182\138\233\171\152\231\180\154\232\182\138\231\168\128\230\156\137
-- =====================================================================
-- \229\133\169\229\128\139\233\150\139\233\151\156\229\156\168\228\191\174\230\148\185\229\153\168\232\163\161\239\188\154awkAll = \232\166\186\233\134\146\229\141\183\232\187\184\229\133\182\228\187\150\231\173\137\231\180\154\228\185\159\229\136\183\239\188\140washF = \230\184\133\230\180\151\229\141\183\232\187\184\228\185\159\229\143\170\229\136\183 F \231\180\154
function SC.find()
    local g = ES.conf()
    local kind = ZombRand(2) == 0 and "A" or "W"
    local only = kind == "W" and g.washF
    if kind == "A" then only = not g.awkAll end
    return kind, only and 1 or ES.pickTier(MAX)
end
--@@scrloot
local ROOM = { library = 0.0048, universitylibrary = 0.0064, policelibrary = 0.004, bookstore = 0.004, church = 0.0096, officechurch = 0.0096, pawnshop = 0.004, pawnshopstorage = 0.0056, laboratory = 0.0056, schoollab = 0.004, morgue = 0.0048, coroneroffice = 0.0048,
    artstore = 0.0024, theatre = 0.0024, theatrestorage = 0.004, comicstore = 0.0024, comicstorage = 0.0032, musicschool = 0.0016, classroom = 0.00096, secondaryclassroom = 0.00096, elementaryclassroom = 0.00064, judgematthassset = 0.0064, mayorwestpointoffice = 0.0064,
    hoarderbedroom = 0.0024, hoarderoffice = 0.0024, policearchive = 0.004, attic = 0.004, giftstore = 0.0012, armystorage = 0.0032, armytent = 0.0024, oldarmy = 0.004 }
function SC.odds(room, kind)
    room, kind = tostring(room or ""):lower(), tostring(kind or ""):lower()
    if room == "zombie" then
        for _, k in ipairs({ "priest", "nun", "monk", "wizard", "scient", "professor", "librar" }) do if kind:find(k, 1, true) then return 0.0025 end end
        return 0.00015
    end
    if ROOM[room] then return ROOM[room] end
    if kind == "shelves" or kind == "bookshelf" then return 0.0006 end
    return 0.0002
end
--@@scrloot end
local function onFill(room, kind, box)
    local g = ES.conf()
    if g.noScroll or isClient() or not instanceof(box, "ItemContainer") then return end
    if ZombRandFloat(0, 1) >= SC.odds(room, kind) * (g.scrLuck or 1) then return end
    local k, t = SC.find()
    local it = SC.make(k, t)
    if it then box:AddItem(it) end
end
SC.onFill = onFill

-- =====================================================================
-- \232\131\189\229\138\155\231\170\151\229\143\163\232\163\161\231\154\132\227\128\140\229\141\183\232\187\184\227\128\141\233\160\129
-- =====================================================================
EsperScrolls = ISPanel:derive("EsperScrolls")
function EsperScrolls:new(x, y, w, h)
    local o = ISPanel.new(self, x, y, w, h)
    o.background = false
    return o
end
function SC.icon(el, kind, t, x, y, size, a)
    local q = FX.tex(T.scrolls)
    if q and q:isReady() then el:drawSubTexture(q, (t - 1) * 64, kind == "A" and 0 or 64, 64, 64, x, y, size or 64, size or 64, a or 1, 1, 1, 1) end
end
function EsperScrolls:layout()
    local hs, hm = U.height(FS), U.height(FM)
    local cw = floor((self.width - 9 * 6) / 10)
    local ch = 64 + hm + hs * 2 + 18
    local y1 = hs * 2 + 14 + hm
    return cw, ch, y1, y1 + ch + 14 + hm, hs, hm
end
function EsperScrolls:hit()
    local cw, ch, y1, y2 = self:layout()
    local mx, my = self:getMouseX(), self:getMouseY()
    if not self:isMouseOver() then return end
    local kind, y = nil, nil
    if my >= y1 and my < y1 + ch then kind, y = "A", y1 elseif my >= y2 and my < y2 + ch then kind, y = "W", y2 end
    if not kind then return end
    local t = floor(mx / (cw + 6)) + 1
    if t >= 1 and t <= MAX and mx - (t - 1) * (cw + 6) < cw then return kind, t end
end
function EsperScrolls:onMouseDown(x, y)
    local kind, t = self:hit()
    if not kind then return ISPanel.onMouseDown(self, x, y) end
    local p = ES.me()
    local it = p:getInventory():getFirstTypeRecurse(SC.type(kind, t))
    if not it then ES.say(p, _L("\232\186\171\228\184\138\230\178\146\230\156\137", 2554) .. SC.name(kind, t), false); return true end
    if SC.read(p, it) and ES.win then ES.win:close() end
    return true
end
function EsperScrolls:prerender()
    local p = ES.me()
    local cw, ch, y1, y2, hs, hm = self:layout()
    if not self.nT or getTimestampMs() - self.nT > 500 then
        self.nT, self.n = getTimestampMs(), { A = {}, W = {} }
        for t = 1, MAX do self.n.A[t], self.n.W[t] = SC.count(p, "A", t), SC.count(p, "W", t) end
    end
    U.text(self, (ES.mp and _L("\232\129\175\230\169\159\230\153\130\239\188\140\229\141\183\232\187\184\231\148\177\230\156\141\228\184\187\231\148\168\228\191\174\230\148\185\229\153\168\231\181\166\227\128\130", 5952) or ES.conf().awkAll and _L("\233\135\142\229\164\150\229\143\170\230\156\137\230\165\181\228\189\142\231\154\132\229\185\190\231\142\135\230\137\190\229\136\176\229\141\183\232\187\184\227\128\130", 3751) or _L("\233\135\142\229\164\150\229\143\170\230\156\137\230\165\181\228\189\142\231\154\132\229\185\190\231\142\135\230\137\190\229\136\176\229\141\183\232\187\184\239\188\140\232\166\186\233\134\146\229\141\183\232\187\184\229\143\170\230\156\137 F \231\180\154\239\188\140\230\155\180\233\171\152\231\154\132\229\143\170\230\156\137\228\191\174\230\148\185\229\153\168\232\131\189\231\181\166\227\128\130", 3752)) .. _L("\233\187\158\228\186\174\232\145\151\231\154\132\229\141\183\232\187\184\229\176\177\232\131\189\232\174\128\227\128\130", 3753), 2, 0, U.C.dim)
    U.text(self, _L("\232\166\186\233\134\146\229\141\183\232\187\184\239\188\154\230\153\174\233\128\154\228\186\186\232\174\128\228\186\134\233\154\168\230\169\159\229\190\151\229\136\176\228\184\128\231\168\174\229\144\140\231\173\137\231\180\154\231\154\132\232\131\189\229\138\155\239\188\140\231\173\137\231\180\154\232\182\138\228\189\142\232\182\138\229\174\185\230\152\147\229\143\151\229\130\183", 3754), 2, y1 - hm - 6, U.C.gold, FM)
    U.text(self, _L("\230\184\133\230\180\151\229\141\183\232\187\184\239\188\154\230\180\151\230\142\137\231\143\190\229\156\168\231\154\132\232\131\189\229\138\155\239\188\140\232\182\138\228\189\142\231\180\154\232\182\138\229\174\185\230\152\147\230\173\187", 3755), 2, y2 - hm - 6, { 0.55, 0.85, 1 }, FM)
    local hk, ht = self:hit()
    for _, kind in ipairs({ "A", "W" }) do
        local y = kind == "A" and y1 or y2
        for t = 1, MAX do
            local c, n = ES.Tiers[t].c, self.n[kind][t]
            local x, on = (t - 1) * (cw + 6), hk == kind and ht == t
            self:drawRect(x, y, cw, ch, 0.95, U.C.card[1] + (on and 0.05 or 0), U.C.card[2] + (on and 0.055 or 0), U.C.card[3] + (on and 0.07 or 0)); self:drawRectBorder(x, y, cw, ch, (on or n > 0) and 0.95 or 0.28, c[1], c[2], c[3])
            SC.icon(self, kind, t, floor(x + (cw - 64) / 2), y + 6, 64, (on or n > 0) and 1 or 0.5)
            local cx = x + cw / 2
            self:drawTextCentre(EndLang.en and ES.Tiers[t].name or ES.rankName(t, 2), cx, y + 74, c[1], c[2], c[3], 1, FM)
            local q = SC.death(t)
            local s = kind == "A" and #ES.byTier(t) .. _L(" \231\168\174\232\131\189\229\138\155", 5895) or q > 0 and _L("\230\173\187\228\186\161 ", 3756) .. q .. "%" or _L("\228\184\141\230\156\131\230\173\187", 3757)
            local cc = kind == "A" and U.C.dim or q > 0 and { 1, 0.42 + 0.4 * (1 - q / 65), 0.36 } or U.C.good
            self:drawTextCentre(s, cx, y + 76 + hm, cc[1], cc[2], cc[3], 1, FS)
            s = n > 0 and _L("\232\186\171\228\184\138\230\156\137 ", 3758) .. n .. _L(" \229\188\181", 3759) or _L("\230\178\146\230\156\137", 3760)
            cc = n > 0 and U.C.gold or { 0.42, 0.44, 0.5 }
            self:drawTextCentre(s, cx, y + 77 + hm + hs, cc[1], cc[2], cc[3], 1, FS)
        end
    end
    -- \228\184\139\233\157\162\239\188\154\233\188\160\230\168\153\229\129\156\232\145\151\231\154\132\233\130\163\229\188\181\231\154\132\232\170\170\230\152\142\239\188\155\229\185\179\230\153\130\229\175\171\231\143\190\229\156\168\231\154\132\231\139\128\230\133\139
    local a, sub = ES.power(p)
    local y = y2 + ch + 14
    local key = (hk or "-") .. (ht or 0) .. (a and a.id .. sub or "") .. tostring(ES.conf().washSafe)
    if key ~= self.key then
        self.key, self.L = key, {}
        local function put(s, c2) for _, r in ipairs(U.wrap(s, self.width - 4)) do self.L[#self.L + 1] = { r, c2 } end end
        if hk then
            self.head, self.hc = SC.name(hk, ht), ES.Tiers[ht].c
            for _, r in ipairs(SC.lines(hk, ht)) do put(r[1], r[2] or U.C.text) end
            if hk == "A" then
                local l = {}
                for _, q in ipairs(ES.byTier(ht)) do l[#l + 1] = q.name end
                put(_L("\229\143\175\232\131\189\229\190\151\229\136\176\239\188\154", 3761) .. table.concat(l, _L("\227\128\129", 70)), { 0.74, 0.77, 0.83 })
            end
        else
            self.head, self.hc = _L("\228\189\160\231\143\190\229\156\168\239\188\154", 3762) .. (a and ES.rankName(a.t, sub) .. _L("\227\128\140", 5907) .. a.name .. _L("\227\128\141", 919) or _L("\230\153\174\233\128\154\228\186\186", 3415)), a and ES.Tiers[a.t].c or U.C.text
            put(not a and _L("\230\137\190\228\184\128\229\188\181\232\166\186\233\134\146\229\141\183\232\187\184\228\190\134\232\174\128\239\188\140\229\176\177\232\131\189\229\190\151\229\136\176\232\131\189\229\138\155\227\128\130", 3763) or a.t == ES.SYS and _L("\231\179\187\231\181\177\231\180\154\232\131\189\229\138\155\229\141\183\232\187\184\230\180\151\228\184\141\230\142\137\239\188\140\232\166\129\230\143\155\232\131\189\229\138\155\232\171\139\231\148\168\228\191\174\230\148\185\229\153\168\227\128\130", 3764) or _L("\230\131\179\230\143\155\228\184\128\229\128\139\232\131\189\229\138\155\239\188\154\229\133\136\232\174\128\230\184\133\230\180\151\229\141\183\232\187\184\230\138\138\231\143\190\229\156\168\231\154\132\230\180\151\230\142\137\239\188\140\229\134\141\232\174\128\232\166\186\233\134\146\229\141\183\232\187\184\227\128\130\230\184\133\230\180\151\231\154\132\230\153\130\229\128\153\231\173\137\231\180\154\232\182\138\228\189\142\231\154\132\229\141\183\232\187\184\232\182\138\229\174\185\230\152\147\232\166\129\229\145\189\239\188\140\230\137\139\232\163\161\230\178\146\230\156\137\233\171\152\231\180\154\231\154\132\229\176\177\229\136\165\229\134\146\233\154\170\227\128\130", 3765), U.C.text)
            put(_L("\230\138\138\233\188\160\230\168\153\229\129\156\229\156\168\229\141\183\232\187\184\228\184\138\231\156\139\232\169\179\231\180\176\232\170\170\230\152\142\227\128\130", 3766), U.C.dim)
        end
    end
    U.text(self, self.head, 2, y, self.hc, FM)
    for i, r in ipairs(self.L) do local yy = y + hm + 4 + (i - 1) * (hs + 1); if yy < self.height - hs + 4 then U.text(self, r[1], 2, yy, r[2]) end end
end
function ES.scrollPage(x, y, w, h) return EsperScrolls:new(x, y, w, h) end

-- =====================================================================
-- \230\142\165\228\184\138\233\129\138\230\136\178
-- =====================================================================
if ES.scrollHooks then for ev, fn in pairs(ES.scrollHooks) do Events[ev].Remove(fn) end end
ES.scrollHooks = { OnFillInventoryObjectContextMenu = ES.guard(_L("\229\141\183\232\187\184\232\143\156\229\150\174", 3767), onMenu), OnFillContainer = ES.guard(_L("\229\141\183\232\187\184\230\142\137\232\144\189", 3768), onFill), OnGameStart = function() busy() end, OnPlayerDeath = function(who) if who == ES.me() then busy() end end }
for ev, fn in pairs(ES.scrollHooks) do Events[ev].Add(fn) end

-- =====================================================================
-- \229\144\141\229\173\151\232\183\159\232\145\151\232\135\170\229\183\177\231\154\132\232\170\158\232\168\128\232\181\176\239\188\154\230\156\141\229\139\153\229\153\168\227\128\129\229\136\165\231\154\132\231\142\169\229\174\182\227\128\129\228\187\165\229\137\141\231\148\168\229\143\166\228\184\128\231\168\174\232\170\158\232\168\128\229\129\154\229\135\186\228\190\134\231\154\132\232\151\165\229\138\145\227\128\129\229\141\183\232\187\184\227\128\129\230\173\166\229\153\168\239\188\140\230\137\147\233\150\139\232\131\140\229\140\133\230\153\130\230\143\155\230\136\144\231\143\190\229\156\168\231\154\132\232\170\158\232\168\128
-- =====================================================================
local function wide(t) return t and t:find("[^%z\1-\127]") ~= nil end
function ES.fixNames(box)
    local W = ES.weapon
    local n, l = 0, box:getItems()
    for i = 0, l:size() - 1 do
        local it, want = l:get(i), nil
        local t, s = ES.potion.of(it)
        local k, r = SC.of(it)
        if t then want = not it:isCustomName() and ES.potion.name(t, s)
        elseif k then want = not it:isCustomName() and SC.name(k, r)
        elseif W and instanceof(it, "HandWeapon") and it:hasModData() and it:getModData().esw then
            local cn = it:getName():find("\227\128\144", 1, true) ~= nil                 -- \229\144\141\229\173\151\229\137\141\233\157\162\230\152\175\228\184\173\230\150\135\231\154\132\230\139\172\232\153\159
            local e = (cn == (EndLang.en ~= nil)) and (cn or it:getName():find("[", 1, true)) and W.data(it)
            if e then
                local own = it:getScriptItem() and it:getScriptItem():getDisplayName()
                if own and wide(e.n) ~= wide(own) then e.n = own end
                want = W.label(e) .. (e.n or own or "")
            end
        end
        if want and not it:getName():find(want, 1, true) then it:setName(want); n = n + 1 end
    end
    return n
end
