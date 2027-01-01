-- =====================================================================
--  \232\182\133\232\131\189\229\138\155 \194\183 \231\137\185\230\149\136\229\188\149\230\147\142   Project Zomboid B42 -- \229\150\174\230\169\159\227\128\129\232\129\175\230\169\159\233\131\189\232\131\189\231\148\168
--
--  \229\133\168\233\131\168\231\149\171\229\156\168\228\184\150\231\149\140\231\149\171\233\157\162\232\163\161\239\188\136\232\183\159\232\145\151\233\143\161\233\160\173\227\128\129\231\184\174\230\148\190\232\181\176\239\188\137\239\188\140\228\184\141\230\152\175\231\149\140\233\157\162\227\128\130\229\136\134\229\155\155\229\177\164\239\188\154
--    g0 \229\156\176\233\157\162\230\153\174\233\128\154\239\188\136\232\163\130\231\184\171\227\128\129\231\132\166\231\151\149\239\188\137  g1 \229\156\176\233\157\162\231\153\188\229\133\137\239\188\136\230\179\149\233\153\163\227\128\129\229\133\137\229\156\136\239\188\137  w0 \231\171\139\233\171\148\230\153\174\233\128\154\239\188\136\229\134\176\233\140\144\227\128\129\229\183\150\231\159\179\227\128\129\231\133\153\239\188\137  w1 \231\171\139\233\171\148\231\153\188\229\133\137\239\188\136\231\129\171\227\128\129\233\155\187\227\128\129\229\133\137\239\188\137
--  \228\189\141\231\189\174\231\148\168\230\160\188\229\173\144\229\157\144\230\168\153 x, y, z\239\188\136z = \230\168\147\229\177\164\239\188\137\239\188\140up = \233\155\162\229\156\176\229\164\154\229\176\145\229\131\143\231\180\160\227\128\130
-- =====================================================================
Esper = Esper or {}
local ES = Esper
local FX = {}
ES.fx = FX
local floor, sin, cos, sqrt, abs, max, min, atan2, pi = math.floor, math.sin, math.cos, math.sqrt, math.abs, math.max, math.min, math.atan2, math.pi
local TAU = pi * 2
local function rnd(a, b) return a + (b - a) * ZombRandFloat(0, 1) end
local function rint(n) return ZombRand(n) + 1 end
FX.rnd, FX.rint = rnd, rint

-- ---------------- \232\178\188\229\156\150 ----------------
-- \229\144\141\229\173\151 = { \229\136\151, \232\161\140, \229\185\190\230\160\188 }
local SHEETS = { px = { 1, 1 }, glyph32 = { 8, 16 }, potions = { 10, 1 }, scrolls = { 10, 2 }, titles = { 4, 4 }, rank = { 11, 1 }, dragon = { 2, 1 }, dragonseg = { 2, 1 }, phoenix = { 6, 1 }, glow = { 1, 1 }, flame = { 8, 4 }, flamecore = { 8, 4 }, boom = { 8, 6 }, boomcore = { 8, 6 }, boomsmoke = { 8, 6 }, smoke = { 8, 4 }, nuke = { 8, 6 }, nukecore = { 8, 6 }, nukesmoke = { 8, 6 },
    tornado = { 8, 2 }, tornadocore = { 8, 2 }, bolt = { 8, 1 }, boltcore = { 8, 1 }, arc = { 1, 8 }, arccore = { 1, 8 }, auraring = { 8, 4 }, flare = { 1, 1 }, rays = { 2, 1 },
    rings = { 4, 1 }, burst = { 2, 2 }, mist = { 2, 2 }, crystal = { 8, 1 }, rock = { 8, 1 }, thorn = { 8, 1 }, bone = { 8, 1 }, boulder = { 4, 1 },
    slash = { 4, 1 }, slashcore = { 4, 1 }, beam = { 1, 2 }, beamcore = { 1, 2 }, pillar = { 4, 1 }, dome = { 2, 1 }, swirl = { 2, 1 }, dark = { 2, 1 },
    wall = { 8, 1 }, foam = { 8, 1 }, splash = { 8, 2 }, arms = { 8, 1 }, glyph = { 8, 16 }, bits = { 8, 8 }, circles = { 4, 4 }, crack = { 2, 2 }, scorch = { 2, 1 },
    human = { 4, 1 }, beast = { 4, 2 },
    -- \228\184\137\231\182\173\230\184\178\230\159\147\229\135\186\228\190\134\231\154\132\229\164\167\228\187\182
    palm = { 1, 1 }, bigsword = { 1, 1 }, bell = { 1, 1 }, train = { 3, 1 }, moon = { 1, 1 }, chess = { 3, 1 }, crow = { 8, 1 }, wolf = { 8, 1 }, skhand = { 4, 1 }, coffin = { 1, 1 }, plane = { 1, 1 }, bombs = { 4, 1 }, ball = { 1, 1 },
    fist = { 1, 1 }, guard = { 6, 1 }, asteroid = { 4, 1 }, surf = { 4, 1 }, tree = { 2, 1 }, thrown = { 4, 1 }, drone = { 8, 1 }, missile = { 1, 1 }, bigscroll = { 1, 1 }, wings = { 3, 1 }, frost = { 1, 1 }, staff = { 2, 1 },
    petal = { 8, 1 }, lotus = { 1, 1 }, gate = { 1, 1 }, cocoon = { 1, 1 }, web = { 1, 1 }, bubble = { 1, 1 }, clockface = { 4, 1 }, eye = { 2, 2 }, links = { 1, 1 }, space = { 1, 1 },
    -- \230\155\184\230\179\149\229\173\151\227\128\129\231\172\166\231\180\153\227\128\129\230\176\180\229\162\168\227\128\129\229\160\177\233\140\175\231\170\151\229\143\163\227\128\129\228\187\163\231\162\188\233\155\168
    kanji = { 8, 4 }, paper = { 4, 1 }, stroke = { 2, 2 }, splat = { 4, 1 }, wash = { 4, 1 }, windows = { 2, 4 }, code = { 8, 1 } }
local T = {}
FX.T = T
for name, s in pairs(SHEETS) do
    local t = { name = name, n = s[1] * s[2], uv = {} }
    for i = 0, t.n - 1 do
        local c, r = i % s[1], floor(i / s[1])
        local e = 0.0008
        t.uv[i] = { c / s[1] + e, r / s[2] + e, (c + 1) / s[1] - e, (r + 1) / s[2] - e }
    end
    T[name] = t
end
local WORDS = { titles = true, windows = true }                       -- \228\184\138\233\157\162\229\175\171\232\145\151\229\173\151\231\154\132\232\178\188\229\156\150\239\188\140\232\139\177\230\150\135\229\143\166\230\156\137\228\184\128\229\188\181
local function tex(t)
    local x = t.tex
    if x == nil then x = getTexture("media/textures/esper/" .. t.name .. (EndLang.en and WORDS[t.name] and "_en" or "") .. ".png") or false; t.tex = x end
    -- \233\161\175\229\141\161\229\143\170\232\170\141 2 \231\154\132\230\149\180\230\149\184\230\172\161\230\150\185\229\176\186\229\175\184\239\188\140\229\136\165\231\154\132\229\176\186\229\175\184\233\129\138\230\136\178\230\156\131\232\163\156\231\169\186\231\153\189\233\130\138\227\128\130\232\174\128\229\165\189\228\187\165\229\190\140\230\140\137\229\175\166\233\154\155\230\175\148\228\190\139\230\138\138\230\175\143\228\184\128\230\160\188\231\154\132\229\157\144\230\168\153\231\184\174\228\184\128\230\172\161
    if x and not t.fit and x:isReady() then
        t.fit = true
        local ex, ey = x:getXEnd(), x:getYEnd()
        if ex < 0.999 or ey < 0.999 then for i = 0, t.n - 1 do local u = t.uv[i]; u[1], u[3], u[2], u[4] = u[1] * ex, u[3] * ex, u[2] * ey, u[4] * ey end end
    end
    return x
end
FX.tex = tex
-- \232\178\188\229\156\150\230\152\175\229\190\140\232\135\186\230\133\162\230\133\162\232\174\128\231\154\132\227\128\130\232\133\179\230\156\172\228\184\128\232\188\137\229\133\165\239\188\136\233\130\132\229\156\168\228\184\187\232\143\156\229\150\174\239\188\137\229\176\177\229\133\168\233\131\168\229\143\171\228\184\128\233\129\141\239\188\140\231\173\137\233\128\178\228\186\134\233\129\138\230\136\178\231\172\172\228\184\128\230\172\161\230\148\190\230\138\128\232\131\189\230\153\130\229\183\178\231\182\147\232\174\128\229\165\189
for _, t in pairs(T) do tex(t) end
-- \229\156\150\230\168\153\229\144\141 -> \231\172\172\229\185\190\230\160\188\239\188\136\229\146\140 glyph.png \231\154\132\233\160\134\229\186\143\228\184\128\232\135\180\239\188\137
FX.Glyph = {}
for i, k in ipairs({ "fist", "eye", "ear", "foot", "heart", "shield", "drop", "food", "moon", "clover", "brain", "hand", "feather", "snow", "flame", "flask",
    "bolt", "wind", "rock", "sun", "leaf", "sword", "aim", "skull", "clock", "cube", "spiral", "scale", "chain", "magnet", "note", "ghost",
    "wing", "bat", "star", "crown", "gear", "gem", "bone", "claw", "dragon", "paw", "plus", "dna", "loop", "yin", "dice", "key",
    "up", "boom", "orb", "whirl", "wave", "meteor", "clone", "sleep", "nose", "runner", "bag", "wrench", "book", "mask", "lock", "hourglass",
    "bug", "pause", "trash", "window", "monitor", "floppy", "cursor", "copy", "undo", "brick", "signal", "search", "train", "crow", "web", "spider",
    "petal", "talisman", "brush", "king", "mirror", "mushroom", "gate", "drum", "bell", "plane", "missile", "pistol", "bullet", "grenade", "hammer", "axe",
    "spear", "bow", "shuriken", "snake", "wolf", "tree", "tomb", "coffin", "candle", "lantern", "umbrella", "guitar", "fan", "card", "coin", "vial",
    "syringe", "pill", "hat", "wand", "compass", "puppet", "bubble", "cat", "fish", "palm", "pan", "mug", "glove", "megaphone", "ball", "firework" }) do FX.Glyph[k] = i - 1 end
-- \230\155\184\230\179\149\229\164\167\229\173\151 -> \231\172\172\229\185\190\230\160\188
FX.Kanji = { ban = 0, seal = 1, cut = 2, wipe = 3, die = 4, still = 5, fix = 6, thunder = 7, fire = 8, ice = 9, wind = 10, earth = 11, time = 12, void = 13, dream = 14, punish = 15,
    buddha = 16, dao = 17, god = 18, demon = 19, dragon = 20, sword = 21, war = 22, smash = 23, life = 24, fate = 25, kneel = 26, away = 27, stop = 28, delete = 29, order = 30, none = 31 }

-- ---------------- \230\143\155\231\174\151 ----------------
local R, BX, BY, PX, PY, PZ, ZOOM, SW, SH = nil, 0, 0, 0, 0, 0, 1, 1920, 1080
local function begin(p)
    R = getRenderer()
    PX, PY, PZ = p:getX(), p:getY(), p:getZ()
    local core = getCore()
    ZOOM = core:getZoom(0)
    SW, SH = core:getScreenWidth() * ZOOM, core:getScreenHeight() * ZOOM
    BX, BY = isoToScreenX(0, PX, PY, PZ) * ZOOM, isoToScreenY(0, PX, PY, PZ) * ZOOM
end
-- \230\160\188\229\173\144\229\157\144\230\168\153 -> \231\149\171\233\157\162\229\157\144\230\168\153
local function at(x, y, z, up)
    local dx, dy = x - PX, y - PY
    return BX + (dx - dy) * 64, BY + (dx + dy) * 32 - (z - PZ) * 192 - (up or 0)
end
FX.at = at

-- ---------------- \231\149\171\228\184\128\229\188\181 ----------------
-- ay\239\188\154\232\178\188\229\156\150\231\154\132\229\147\170\229\128\139\233\171\152\229\186\166\229\176\141\230\186\150\233\128\153\228\184\128\233\187\158\239\188\1360.5 \230\173\163\228\184\173\239\188\1401 \229\186\149\233\130\138\239\188\137
-- AM\239\188\154\231\153\188\229\133\137\229\177\164\231\154\132\231\184\189\228\186\174\229\186\166\227\128\130\229\164\156\232\163\161\232\131\140\230\153\175\233\187\145\239\188\140\229\144\140\230\168\163\231\154\132\229\133\137\231\150\138\229\185\190\229\177\164\229\176\177\231\179\138\230\136\144\228\184\128\231\137\135\231\153\189\239\188\140\230\137\128\228\187\165\232\135\170\229\139\149\229\163\147\230\154\151\228\184\128\228\186\155
local AM, NIGHT = 1, 1
local ADD, GL = false, 0          -- \230\173\163\229\156\168\231\149\171\231\153\188\229\133\137\229\177\164\239\188\155\233\128\153\228\184\128\229\185\128\228\184\128\229\133\177\229\138\160\228\186\134\229\164\154\229\176\145\229\133\137\239\188\136\230\184\172\229\133\137\231\148\168\239\188\137
local function spr(t, sx, sy, w, h, rot, r, g, b, a, f, ay)
    local x = tex(t)
    if not x or a <= 0.006 then return end
    local far = abs(w) + abs(h)                       -- \230\149\180\229\188\181\233\131\189\229\156\168\231\149\171\233\157\162\229\164\150\233\157\162\239\188\154\228\184\141\231\149\171
    if sx + far < 0 or sx - far > SW or sy + far < 0 or sy - far > SH then return end
    a = a * AM
    if ADD then GL = GL + min(SW, abs(w)) * min(SH, abs(h)) * a * (r + g + b) end
    local uv = t.uv[f or 0] or t.uv[0]
    local u0, v0, u1, v1 = uv[1], uv[2], uv[3], uv[4]
    local hw, top = w * 0.5, -h * (ay or 0.5)
    local bot = top + h
    if not rot or rot == 0 then
        R:renderPoly(x, sx - hw, sy + top, sx + hw, sy + top, sx + hw, sy + bot, sx - hw, sy + bot, r, g, b, a, u0, v0, u1, v0, u1, v1, u0, v1)
        return
    end
    local c, s = cos(rot), sin(rot)
    local ax, ay2, bx, by = hw * c, hw * s, -s, c
    R:renderPoly(x, sx - ax + bx * top, sy - ay2 + by * top, sx + ax + bx * top, sy + ay2 + by * top,
        sx + ax + bx * bot, sy + ay2 + by * bot, sx - ax + bx * bot, sy - ay2 + by * bot, r, g, b, a, u0, v0, u1, v0, u1, v1, u0, v1)
end
-- \229\185\179\233\139\170\229\156\168\229\156\176\228\184\138\239\188\154\229\141\138\229\190\145\231\148\168\230\160\188\229\173\144
local function flat(t, x, y, z, rad, rot, r, g, b, a, f, up)
    local tx = tex(t)
    if not tx or a <= 0.006 then return end
    local cx, cy = at(x, y, z, up)
    if cx + rad * 128 < 0 or cx - rad * 128 > SW or cy + rad * 64 < 0 or cy - rad * 64 > SH then return end
    a = a * AM
    if ADD then GL = GL + min(SW, rad * 181) * min(SH, rad * 90) * a * (r + g + b) end
    local uv = t.uv[f or 0] or t.uv[0]
    local u0, v0, u1, v1 = uv[1], uv[2], uv[3], uv[4]
    local sx, sy = cx, cy
    local c, s = cos((rot or 0) - 0.7854) * rad * 1.41421, sin((rot or 0) - 0.7854) * rad * 1.41421
    -- \229\155\155\229\128\139\232\167\146\239\188\136\232\189\137\229\155\155\229\136\134\228\185\139\228\184\128\229\156\136\229\176\177\230\152\175\228\184\139\228\184\128\229\128\139\232\167\146\239\188\137
    local x1, y1 = (s - c) * 64, (-c - s) * 32
    local x2, y2 = (s + c) * 64, (s - c) * 32
    R:renderPoly(tx, sx + x1, sy + y1, sx + x2, sy + y2, sx - x1, sy - y1, sx - x2, sy - y2, r, g, b, a, u0, v0, u1, v0, u1, v1, u0, v1)
end
-- \229\133\169\233\187\158\228\185\139\233\150\147\230\139\137\228\184\128\230\162\157\239\188\136\231\149\171\233\157\162\229\157\144\230\168\153\239\188\137
local function band(t, x1, y1, x2, y2, w, r, g, b, a, f, ua, ub)
    local tx = tex(t)
    if not tx or a <= 0.006 then return end
    if max(x1, x2) + w < 0 or min(x1, x2) - w > SW or max(y1, y2) + w < 0 or min(y1, y2) - w > SH then return end
    a = a * AM
    local dx, dy = x2 - x1, y2 - y1
    local L = sqrt(dx * dx + dy * dy)
    if L < 1 then return end
    if ADD then GL = GL + min(SW, L) * min(SH, w) * a * (r + g + b) end
    local nx, ny = -dy / L * w * 0.5, dx / L * w * 0.5
    local uv = t.uv[f or 0] or t.uv[0]
    local u0, u1 = uv[1], uv[3]
    if ua then local d = u1 - u0; u1 = u0 + d * ub; u0 = u0 + d * ua end
    R:renderPoly(tx, x1 + nx, y1 + ny, x2 + nx, y2 + ny, x2 - nx, y2 - ny, x1 - nx, y1 - ny, r, g, b, a, u0, uv[2], u1, uv[2], u1, uv[4], u0, uv[4])
end
-- \233\128\144\229\185\128\229\139\149\231\149\171\239\188\154fk \229\143\175\228\187\165\229\184\182\229\176\143\230\149\184\239\188\140\229\133\169\229\185\128\228\185\139\233\150\147\230\140\137\230\175\148\228\190\139\230\183\183\229\144\136\239\188\140\230\133\162\230\148\190\228\185\159\228\184\141\232\183\179
local function film(t, sx, sy, w, h, rot, r, g, b, a, fk, ay)
    fk = max(0, min(t.n - 1, fk))
    local f = floor(fk)
    local q = fk - f
    if q < 0.04 or f >= t.n - 1 then spr(t, sx, sy, w, h, rot, r, g, b, a, f, ay); return end
    spr(t, sx, sy, w, h, rot, r, g, b, a * (1 - q), f, ay); spr(t, sx, sy, w, h, rot, r, g, b, a * q, f + 1, ay)
end
-- \229\190\170\231\146\176\229\139\149\231\149\171
local function cycle(t, sx, sy, w, h, rot, r, g, b, a, fk, ay)
    fk = fk % t.n
    local f = floor(fk)
    local q = fk - f
    spr(t, sx, sy, w, h, rot, r, g, b, a * (1 - q), f, ay); spr(t, sx, sy, w, h, rot, r, g, b, a * q, (f + 1) % t.n, ay)
end
FX.film, FX.cycle = film, cycle
FX.spr, FX.flat, FX.band = spr, flat, band
-- \230\156\131\230\181\129\229\139\149\231\154\132\233\149\183\229\133\137\230\157\159\239\188\154\229\136\134\230\174\181\232\178\188\239\188\140\231\180\139\231\144\134\228\184\128\231\155\180\229\190\128\229\137\141\232\183\145
local function flow(t, x1, y1, x2, y2, w, r, g, b, a, row, time, speed)
    local dx, dy = x2 - x1, y2 - y1
    local L = sqrt(dx * dx + dy * dy)
    if L < 2 then return end
    dx, dy = dx / L, dy / L
    local seg = max(120, w * 3)
    local pos = -((time * speed) % 1) * seg
    while pos < L do
        local p, q = max(pos, 0), min(pos + seg, L)
        band(t, x1 + dx * p, y1 + dy * p, x1 + dx * q, y1 + dy * q, w, r, g, b, a, row, (p - pos) / seg, (q - pos) / seg)
        pos = pos + seg
    end
end
FX.flow = flow
-- \228\187\187\230\132\143\229\155\155\229\128\139\232\167\146\239\188\136\231\149\171\233\157\162\229\157\144\230\168\153\239\188\137\239\188\140\229\143\150\232\178\188\229\156\150\231\172\172 f \230\160\188\232\163\161 u0\239\189\158u1\227\128\129v0\239\189\158v1 \233\130\163\228\184\128\229\161\138\227\128\130\231\191\133\232\134\128\227\128\129\230\151\151\229\173\144\233\128\153\233\161\158\230\156\131\229\189\142\231\154\132\230\157\177\232\165\191\228\184\128\230\174\181\228\184\128\230\174\181\230\139\188
local function quad(t, x1, y1, x2, y2, x3, y3, x4, y4, r, g, b, a, f, u0, v0, u1, v1)
    local tx = tex(t)
    if not tx or a <= 0.004 then return end
    a = a * AM
    local q = t.uv[f or 0] or t.uv[0]
    local w, h = q[3] - q[1], q[4] - q[2]
    local ua, va, ub, vb = q[1] + w * (u0 or 0), q[2] + h * (v0 or 0), q[1] + w * (u1 or 1), q[2] + h * (v1 or 1)
    R:renderPoly(tx, x1, y1, x2, y2, x3, y3, x4, y4, r, g, b, a, ua, va, ub, va, ub, vb, ua, vb)
end
FX.quad = quad

-- \231\149\171\233\157\162\229\157\144\230\168\153\232\163\161\231\154\132\231\180\148\232\137\178\230\150\185\229\161\138\227\128\129\230\150\185\230\161\134\239\188\136\229\160\177\233\140\175\227\128\129\233\129\184\230\161\134\227\128\129\230\150\185\229\161\138\231\162\142\229\177\145\231\148\168\239\188\137\239\188\155\229\156\176\228\184\138\231\154\132\228\184\128\230\160\188
local function rect(x, y, w, h, c, a)
    local t = tex(T.px)
    if t and a > 0.004 then R:renderPoly(t, x, y, x + w, y, x + w, y + h, x, y + h, c[1], c[2], c[3], a, 0.25, 0.25, 0.75, 0.25, 0.75, 0.75, 0.25, 0.75) end
end
local function frame(x, y, w, h, q, c, a) rect(x, y, w, q, c, a); rect(x, y + h - q, w, q, c, a); rect(x, y, q, h, c, a); rect(x + w - q, y, q, h, c, a) end
local function tile(ix, iy, z, c, a)
    local t = tex(T.px)
    if not t or a <= 0.004 then return end
    local x1, y1 = at(ix, iy, z)
    R:renderPoly(t, x1, y1, x1 + 64, y1 + 32, x1, y1 + 64, x1 - 64, y1 + 32, c[1], c[2], c[3], a, 0.25, 0.25, 0.75, 0.25, 0.75, 0.75, 0.25, 0.75)
end
FX.rect, FX.frame, FX.tile = rect, frame, tile
function FX.size() return SW, SH end

-- ---------------- \230\188\148\229\147\161\239\188\154\230\156\137\229\163\189\229\145\189\231\154\132\231\137\185\230\149\136 ----------------
-- { life = \231\167\146, g0/g1/w0/w1 = function(self, k, t) }\239\188\140k = 0 -> 1 \232\181\176\229\174\140\228\184\128\231\148\159
local acts = {}
FX.acts = acts
-- \230\173\163\229\156\168\230\188\148\231\154\132\230\152\175\229\185\190\231\180\154\231\154\132\230\138\128\232\131\189\239\188\154\230\148\190\230\138\128\232\131\189\230\153\130\232\168\173\229\165\189\239\188\140\229\174\131\229\184\182\229\135\186\228\190\134\231\154\132\231\137\185\230\149\136\227\128\129\229\174\154\230\153\130\228\187\187\229\139\153\233\131\189\232\168\152\232\145\151\227\128\130D\227\128\129C \231\180\154\239\188\1364 \228\187\165\228\184\139\239\188\137\230\152\175\229\135\161\228\186\186\231\154\132\230\139\155\229\188\143\239\188\154\230\178\146\230\156\137\230\179\149\233\153\163\227\128\129\229\133\137\230\159\177\227\128\129\233\150\131\229\177\143\239\188\140
-- \229\133\137\230\183\161\228\184\128\229\141\138\239\188\140\229\143\170\230\156\137\229\161\181\229\156\159\227\128\129\233\162\168\229\146\140\231\156\159\231\154\132\230\157\177\232\165\191\239\188\155B \231\180\154\230\148\182\232\145\151\228\184\128\233\187\158\239\188\155\232\182\138\229\190\128\228\184\138\232\182\138\233\139\170\229\188\181\227\128\130\230\178\146\230\156\137\231\173\137\231\180\154\231\154\132\239\188\136nil\239\188\137\231\133\167\229\142\159\230\168\163
FX.G = nil
local function low() local g = FX.G; return g ~= nil and g <= 4 end
FX.low = low
function FX.add(a)
    a.t = a.t or 0
    if a.G == nil then a.G = FX.G end
    if FX.R then a.R = true end                        -- \232\129\175\230\169\159\239\188\154\233\128\153\230\152\175\229\156\168\230\188\148\229\136\165\228\186\186\230\148\190\231\154\132\230\138\128\232\131\189
    acts[#acts + 1] = a
    return a
end
-- \230\143\144\229\137\141\231\181\144\230\157\159\239\188\154\229\137\169\228\184\139\231\154\132\230\153\130\233\150\147\228\184\141\232\182\133\233\129\142 s \231\167\146
function FX.stop(a, s)
    if not a or a.dead then return end
    s = s or 0.3
    if a.life - a.t > s then a.life = a.t + s; a.closing = true; a.closeAt = a.t; a.closeFor = s end
end
-- \230\183\161\229\133\165\230\183\161\229\135\186\239\188\154\229\137\141 i \231\167\146\227\128\129\229\190\140 o \231\167\146
local function fade(a, i, o)
    local v = 1
    if i and a.t < i then v = a.t / i end
    local left = a.life - a.t
    if o and left < o then v = v * max(0, left / o) end
    return v
end
FX.fade = fade

-- ---------------- \231\178\146\229\173\144 ----------------
local parts, addp = {}, {}
FX.MAX = 620
function FX.p(o)
    local l = o.add == false and parts or addp
    if #parts + #addp > FX.MAX * (FX.quality or 1) then return end
    o.t = 0
    o.f = o.f or 0
    o.s1 = o.s1 or 0
    o.a = o.a or 1
    o.rot = o.rot or 0
    l[#l + 1] = o
    return o
end
local function drawParts(l, dt)
    local n, j = #l, 0
    for i = 1, n do
        local p = l[i]
        local t = p.t + dt
        if t < p.life then
            p.t = t
            local k = t / p.life
            local vz = p.vz
            if vz then
                p.up = (p.up or 0) + vz * dt
                if p.g then p.vz = vz - p.g * dt end
                if p.up < 0 then p.up = 0; if p.bounce then p.vz = -p.vz * 0.4 else p.vz = 0; p.vx, p.vy = (p.vx or 0) * 0.6, (p.vy or 0) * 0.6 end end
            end
            if p.vx then
                p.x, p.y = p.x + p.vx * dt, p.y + p.vy * dt
                if p.drag then local d = max(0, 1 - p.drag * dt); p.vx, p.vy = p.vx * d, p.vy * d end
            end
            local home = p.home                    -- \233\163\155\229\144\145\228\184\128\229\128\139\230\156\131\229\139\149\231\154\132\230\157\177\232\165\191
            if home then
                local q = k * k * (3 - 2 * k)
                p.x, p.y = p.x0 + (home:getX() - p.x0) * q, p.y0 + (home:getY() - p.y0) * q
            end
            if p.vr then p.rot = p.rot + p.vr * dt end
            local s = p.s0 + (p.s1 - p.s0) * k
            local a = p.a
            if p.fin then a = k < p.fin and a * k / p.fin or a * (1 - (k - p.fin) / (1 - p.fin)) else a = a * (1 - k * k) end
            local f = p.f
            if p.anim then f = floor(p.anim * k) if f >= p.anim then f = p.anim - 1 end elseif p.loop then f = floor(t * 30 + p.f) % p.loop end
            local sx, sy = at(p.x, p.y, p.z, p.up)
            if sx > -200 and sy > -300 and sx < SW + 200 and sy < SH + 300 then
                spr(p.tex, sx, sy, s * (p.w or 1), s * (p.h or 1), p.rot, p.r, p.g2 or p.gg, p.b, a, f, p.ay)
            end
            j = j + 1
            if j ~= i then l[j] = p end
        end
    end
    for i = j + 1, n do l[i] = nil end
end
-- \233\161\143\232\137\178\229\175\171\232\181\183\228\190\134\231\159\173\228\184\128\233\187\158\239\188\154c = { r, g, b }
local function col(o, c) o.r, o.gg, o.b = c[1], c[2], c[3]; return o end
FX.col = col

-- ---------------- \233\156\135\229\177\143\227\128\129\233\150\131\229\133\137\227\128\129\231\135\136\229\133\137\227\128\129\229\130\183\229\174\179\230\149\184\229\173\151 ----------------
local shake = { p = 0, t = 0, life = 1 }
function FX.shake(power, life)
    if FX.G and FX.G <= 5 then power = power * (FX.G == 5 and 0.8 or 0.6) end
    if FX.noShake then return end
    if power >= shake.p * (1 - shake.t / shake.life) then shake.p, shake.t, shake.life = power, 0, life or 0.35 end
end
local flash = nil
function FX.flash(c, a, life) if FX.low() then return elseif FX.G == 5 then a = a * 0.5 end if not FX.noFlash then flash = { c = c, a = a, life = life or 0.25, t = 0 } end end
-- \231\189\169\229\156\168\230\149\180\229\128\139\228\184\150\231\149\140\231\149\171\233\157\162\228\184\138\231\154\132\228\184\128\229\177\164\233\161\143\232\137\178\239\188\136\230\153\130\229\129\156\231\154\132\231\129\176\231\153\189\227\128\129\229\164\162\229\162\131\231\154\132\231\178\137......\239\188\137\239\188\140\230\133\162\230\133\162\232\174\138\233\129\142\229\142\187\227\128\130FX.veil() \230\148\182\230\142\137
local veil = { r = 1, g = 1, b = 1, a = 0, to = 0, sp = 1 }
function FX.veil(c, a, sec)
    if c then veil.r, veil.g, veil.b = c[1], c[2], c[3] end
    veil.to = a or 0
    veil.sp = abs(veil.to - veil.a) / max(0.05, sec or 0.4)
end
local lights = {}
function FX.light(x, y, z, c, rad, life)
    if FX.noLight then return end
    if low() then rad = min(4, rad * 0.5) end
    if #lights >= 7 then local o = table.remove(lights, 1); getCell():removeLamppost(o.li) end
    local li = IsoLightSource.new(floor(x), floor(y), floor(z), c[1], c[2], c[3], floor(rad))
    getCell():addLamppost(li)
    local o = { li = li, left = life or 0.4 }
    lights[#lights + 1] = o
    return o
end
function FX.unlight(o) if o then o.left = 0 end end
local texts = {}
function FX.text(x, y, z, s, c, big)
    if FX.noText or #texts > 40 then return end
    texts[#texts + 1] = { x = x, y = y, z = z, s = s, c = c, t = 0, life = big and 1.3 or 0.9, big = big, dx = rnd(-14, 14) }
end
function FX.sound(name, x, y, z)
    local p = getSpecificPlayer(0)
    if not p then return end
    if x then
        local sq = getCell():getGridSquare(floor(x), floor(y), floor(z or 0))
        if sq then sq:playSound("Esper_" .. name); return end
    end
    p:playSound("Esper_" .. name)
end

-- ---------------- \231\149\171\233\157\162\231\180\154\231\137\185\230\149\136 ----------------
-- \232\161\157\230\147\138\230\179\162\230\137\173\230\155\178\227\128\129\229\143\141\232\137\178\227\128\129\230\179\155\229\133\137\227\128\129\233\187\145\230\180\158\233\128\143\233\143\161\227\128\129\230\149\133\233\154\156\231\149\171\233\157\162\233\131\189\229\156\168\232\135\170\229\183\177\231\154\132\232\145\151\232\137\178\229\153\168\232\163\161\231\174\151\239\188\136media/shaders/screen.frag\239\188\137\227\128\130
-- \232\145\151\232\137\178\229\153\168\230\148\182\228\184\141\229\136\176 Lua \231\154\132\230\149\184\229\173\151\239\188\140\230\137\128\228\187\165\230\138\138\230\149\184\229\173\151\231\149\171\230\136\144\231\149\171\233\157\162\229\183\166\228\184\138\232\167\146\228\184\128\230\142\146 4 \229\131\143\231\180\160\231\154\132\229\176\143\232\137\178\229\161\138\239\188\140\232\145\151\232\137\178\229\153\168\232\174\128\229\174\140\229\176\177\230\138\138\229\174\131\229\128\145\232\147\139\230\142\137\227\128\130\230\178\146\230\156\137\231\137\185\230\149\136\230\153\130\228\184\128\229\128\139\232\137\178\229\161\138\233\131\189\228\184\141\231\149\171
local POST = {}                      -- \233\128\153\228\184\128\229\185\128\231\154\132\230\149\184\229\128\188\239\188\140\230\175\143\229\185\128\229\190\158 0 \233\150\139\229\167\139\231\180\175\229\138\160
FX.post = POST
local screens, bends = {}, {}        -- \230\156\137\229\163\189\229\145\189\231\154\132\231\149\171\233\157\162\230\149\136\230\158\156\239\188\155\233\128\153\228\184\128\229\185\128\232\166\129\229\189\142\230\138\152\231\154\132\229\156\176\230\150\185
local bloomNow, postSeen = 0, false
local ZERO = { inv = 0, gray = 0, keep = 0, r1 = 0, r2 = 0, soft = 0.15, bloom = 0, gr = 3, vig = 0, glitch = 0, scan = 0, ts = 0, split = 0, zoom = 0, pix = 0, bsod = 0, cx = 0.5, cy = 0.5, tr = 1, tg = 1, tb = 1 }
-- fn(P, k, t)\239\188\154\230\175\143\229\185\128\230\148\185 P \232\163\161\231\154\132\230\149\184\229\128\188\239\188\140k = 0 -> 1
function FX.screen(life, fn, done) if FX.low() and life < 9 then return { t = 0, life = life } end local o = { t = 0, life = life, fn = fn, done = done }; screens[#screens + 1] = o; return o end
-- \228\184\150\231\149\140\229\157\144\230\168\153 -> \231\149\171\233\157\162\230\175\148\228\190\139\239\188\1360\239\189\1581\239\188\140\229\183\166\228\184\138\232\167\146\232\181\183\239\188\137
local function frac(x, y, z, up) local sx, sy = at(x, y, z, up); return sx / SW, sy / SH end
FX.frac = frac
-- \233\128\153\228\184\128\229\185\128\229\156\168\233\128\153\232\163\161\229\189\142\228\184\128\228\184\139\227\128\130kind\239\188\1541 \231\169\186\228\184\173\231\154\132\232\161\157\230\147\138\230\179\162\231\146\176 2 \232\178\188\229\156\176\231\154\132\231\146\176 3 \233\187\145\230\180\158 4 \230\188\169\230\184\166 5 \231\134\177\230\181\170 6 \231\149\171\233\157\162\231\162\142\232\163\130\227\128\130r \229\141\138\229\190\145\239\188\136\230\160\188\239\188\137\239\188\140s \229\188\183\229\186\166 0\239\189\1581\239\188\140w \231\146\176\229\175\172\239\188\136\230\160\188\239\188\137
function FX.bend(kind, x, y, z, up, r, s, w)
    if FX.noPost or #bends >= 6 or s <= 0.004 then return end
    local px, py = frac(x, y, z, up)
    if px < -0.9 or px > 1.9 or py < -0.9 or py > 1.9 then return end
    bends[#bends + 1] = { kind, px, py, r * 90.5 / SH, min(1, s), (w or 0.8) * 90.5 / SH }
end
-- \229\190\128\229\164\150\232\183\145\231\154\132\232\161\157\230\147\138\230\179\162\239\188\154\230\138\138\232\131\140\229\190\140\231\154\132\231\149\171\233\157\162\230\142\168\230\173\170\227\128\130ground = \232\178\188\232\145\151\229\156\176\233\157\162
function FX.wave(x, y, z, r, life, s, ground, up)
    if FX.low() then s = (s or 1) * 0.5 end
    if FX.noPost then return end
    return FX.add({ life = life or 0.5, w1 = function(o, k)
        local q = 1 - (1 - k) * (1 - k)
        FX.bend(ground and 2 or 1, x, y, z, up or (ground and 0 or 40), 0.2 + r * q, (s or 0.8) * (ground and 0.55 or 0.8) * min(1, k * 7) * (1 - k) * (1 - k * 0.4), 0.40 + r * 0.10)
    end })
end
local function hl(v, m) v = floor(max(0, min(1, v / m)) * 65535 + 0.5); local h = floor(v / 256); return h, v - h * 256 end
local function by(v) return floor(max(0, min(1, v)) * 255 + 0.5) end
-- \233\143\161\233\160\173\230\139\137\233\129\160\230\139\137\232\191\145\230\153\130\231\149\171\233\157\162\229\164\167\229\176\143\228\184\141\232\174\138\227\128\129\232\163\161\233\157\162\231\154\132\230\157\177\232\165\191\232\183\159\232\145\151\231\184\174\230\148\190\239\188\140\230\137\128\228\187\165\232\137\178\229\161\138\232\166\129\228\185\152\228\184\138\233\143\161\233\160\173\229\128\141\230\149\184\239\188\140\229\136\176\228\186\134\232\145\151\232\137\178\229\153\168\233\130\163\232\163\161\230\137\141\228\184\128\231\155\180\230\152\175 4 \229\128\139\229\131\143\231\180\160
local function cell(i, r, g, b) local q = 4 * ZOOM; R:renderPoly(tex(T.px), i * q, 0, i * q + q, 0, i * q + q, q, i * q, q, (r + 0.3) / 255, (g + 0.3) / 255, (b + 0.3) / 255, 1, 0.25, 0.25, 0.75, 0.25, 0.75, 0.75, 0.25, 0.75) end
-- \233\155\187\229\189\177\229\177\164\231\154\132\230\149\184\229\128\188\239\188\136Esper01FxCine \232\163\161\231\174\151\239\188\137\239\188\140\230\142\165\229\156\168\229\189\142\230\138\152\229\190\140\233\157\162\229\134\141\231\149\171 15 \229\128\139\229\176\143\232\137\178\229\161\138
local FILM = { on = false }
FX.F = FILM
local MID, MID3 = 128 / 255, { 1, 1, 1 }
local function filmCells(i)
    local F = FILM
    local h, l = hl(F.zoom - 1, 1)
    cell(i, 97, 23, 151)
    cell(i + 1, h, l, by(MID + F.tilt / 0.70))
    h, l = hl(F.fx + 1, 3); cell(i + 2, h, l, by(MID + F.ox / 0.16))
    h, l = hl(F.fy + 1, 3); cell(i + 3, h, l, by(MID + F.oy / 0.16))
    cell(i + 4, by(F.rays), by(F.dof), by(F.dofr))
    h, l = hl((F.rx or 0.5) + 1, 3); cell(i + 5, h, l, by(F.grain))
    h, l = hl((F.ry or 0.5) + 1, 3); cell(i + 6, h, l, by(F.streak))
    cell(i + 7, by(F.ga[1]), by(F.ga[2]), by(F.ga[3])); cell(i + 8, by(F.gb[1]), by(F.gb[2]), by(F.gb[3])); cell(i + 9, by(F.gm), by(F.gc), by(F.gs))
    cell(i + 10, by(MID + F.mx), by(MID + F.my), by(F.mb)); cell(i + 11, by(F.imp), by(F.impT), by(F.impL)); cell(i + 12, by(F.bars), by(F.exp), by(F.fl))
    local c = F.tc or MID3
    cell(i + 13, by(c[1]), by(c[2]), by(c[3])); cell(i + 14, by(F.tw), 0, 0)
end
local function runScreens(dt)
    for k, v in pairs(ZERO) do POST[k] = v end
    local n, j = #screens, 0
    for i = 1, n do
        local o = screens[i]
        o.t = o.t + dt
        if o.t < o.life and not o.dead then o.fn(POST, o.t / o.life, o.t, o); j = j + 1; if j ~= i then screens[j] = o end
        elseif o.done then o.done(o) end
    end
    for i = j + 1, n do screens[i] = nil end
end
-- \230\156\137\231\137\185\230\149\136\229\156\168\231\153\188\229\133\137\230\153\130\239\188\140\228\186\174\231\154\132\229\156\176\230\150\185\229\144\145\229\145\168\229\156\141\230\154\136\233\150\139\239\188\155\230\133\162\230\133\162\229\138\160\228\184\138\229\142\187\227\128\129\230\133\162\230\133\162\230\148\182\230\142\137
local function drawPost(dt)
    local want = FX.noPost and 0 or (#acts > 0 or #addp > 0) and 0.16 or 0
    bloomNow = bloomNow + (want - bloomNow) * min(1, dt * 4)
    local P = POST
    P.bloom = min(1, P.bloom + bloomNow)
    if FX.noPost then return end
    if #bends == 0 and P.bloom < 0.01 and P.inv + P.gray + P.vig + P.glitch + P.scan + P.ts + P.split + P.zoom + P.pix + P.bsod < 0.004 and not FILM.on then return end
    local h, l = hl(P.r1, 3)
    cell(0, 83, 171, 29); cell(1, by(P.inv), by(P.gray), by(P.keep)); cell(2, h, l, by(P.soft / 0.8))
    h, l = hl(P.r2, 3); cell(3, h, l, by(P.bloom))
    h, l = hl(P.gr, 3); cell(4, h, l, by(P.vig))
    h, l = hl(P.cx + 1, 3); cell(5, h, l, by(P.glitch))
    h, l = hl(P.cy + 1, 3); cell(6, h, l, by(P.scan))
    cell(7, by(P.tr), by(P.tg), by(P.tb)); cell(8, by(P.ts), by(P.split), by(P.zoom)); cell(9, by(P.pix), by(P.bsod), by(FX.quality or 1))
    h, l = hl((getTimestampMs() % 64000) / 1000, 64); cell(10, h, l, #bends)
    for i = 1, #bends do
        local b = bends[i]
        h, l = hl(b[2] + 1, 3); cell(8 + i * 3, h, l, by(b[5]))
        h, l = hl(b[3] + 1, 3); cell(9 + i * 3, h, l, by(b[6] / 0.5))
        h, l = hl(b[4], 3); cell(10 + i * 3, h, l, b[1])
    end
    if FILM.on then filmCells(11 + #bends * 3) end
end

-- ---------------- \230\175\143\229\185\128 ----------------
local last, clock = 0, 0
FX.dt = 0
function FX.time() return clock end
local function paint(field)
    for i = 1, #acts do
        local a = acts[i]
        local fn = a[field]
        if fn and not a.dead then fn(a, a.t / a.life, a.t) end
    end
end
local function guard(what, fn)
    return function(...)
        local ok, err = pcall(fn, ...)
        if not ok then
            print(_L("[\232\182\133\232\131\189\229\138\155] ", 2645) .. what .. _L(" \229\135\186\233\140\175: ", 12) .. tostring(err))
            for i = #acts, 1, -1 do acts[i] = nil end          -- \231\149\171\229\163\158\228\186\134\229\176\177\229\133\168\233\131\168\230\148\182\230\142\137\239\188\140\229\136\165\230\175\143\229\185\128\229\160\177
        end
    end
end
-- \231\181\166\229\136\165\231\154\132\233\131\168\229\136\134\231\148\168\231\154\132\239\188\154\229\143\170\230\148\148\228\189\143\233\140\175\232\170\164\239\188\140\228\184\141\229\139\149\230\173\163\229\156\168\230\146\173\231\154\132\231\137\185\230\149\136
function ES.guard(what, fn)
    return function(...)
        local ok, err = pcall(fn, ...)
        if not ok then print(_L("[\232\182\133\232\131\189\229\138\155] ", 2645) .. what .. _L(" \229\135\186\233\140\175: ", 12) .. tostring(err)) end
    end
end
-- \229\133\137\229\156\136\239\188\154\230\137\128\230\156\137\231\153\188\229\133\137\231\154\132\232\178\188\229\156\150\229\138\160\232\181\183\228\190\134\229\164\170\228\186\174\230\153\130\232\135\170\229\139\149\230\148\182\229\176\143\239\188\140\230\154\151\228\184\139\228\190\134\229\134\141\230\133\162\230\133\162\230\148\190\233\150\139\239\188\140\232\183\159\230\148\157\229\189\177\230\169\159\228\184\128\230\168\163\227\128\130\233\128\153\230\168\163\229\134\141\229\164\154\231\137\185\230\149\136\231\150\138\229\156\168\228\184\128\232\181\183\228\185\159\231\156\139\229\190\151\230\184\133\233\161\143\232\137\178\229\146\140\229\177\164\230\172\161\239\188\140\228\184\141\230\156\131\231\179\138\230\136\144\228\184\128\231\137\135\231\153\189
local IRIS, FULL = 1, 1.05
local function meter(dt)
    local l = GL / (SW * SH)
    GL = 0
    FX.load = l
    local want = l > FULL and max(0.16, (FULL / l) ^ 0.85) or 1
    -- \233\135\143\229\136\176\231\154\132\229\183\178\231\182\147\230\152\175\230\148\182\233\129\142\229\133\137\229\156\136\231\154\132\228\186\174\229\186\166\239\188\140\229\133\136\233\130\132\229\142\159
    if IRIS < 1 then local raw = l / IRIS; want = raw > FULL and max(0.16, (FULL / raw) ^ 0.85) or 1 end
    IRIS = IRIS + (want - IRIS) * min(1, dt * (want < IRIS and 34 or 5))
    FX.iris = IRIS
end
local function blend(add) R:glBlendFunc(770, add and 1 or 771); ADD = add; AM = add and NIGHT * 0.70 * IRIS or 1 end
local flatShadow = function() end                -- \229\136\134\232\186\171\232\133\179\228\184\139\231\154\132\229\189\177\229\173\144\239\188\136flat \229\175\171\229\165\189\228\187\165\229\190\140\230\143\155\230\136\144\231\156\159\231\154\132\239\188\137
function FX.setShadow(fn) flatShadow = fn end
local function ready()
    R:StartShader(0, 0)
    R:glDisable(2929)
end
-- \229\188\149\230\147\142\229\133\136\231\149\171\228\189\160\239\188\140\229\134\141\232\188\170\229\136\176\229\156\176\233\157\162\231\137\185\230\149\136\239\188\140\230\179\149\233\153\163\230\156\131\232\147\139\229\156\168\228\189\160\232\186\171\228\184\138\227\128\130\230\137\128\228\187\165\230\156\137\229\156\176\233\157\162\231\137\185\230\149\136\231\154\132\230\153\130\229\128\153\239\188\154\233\128\153\228\184\128\229\185\128\230\155\180\230\150\176\229\174\140\229\133\136\230\138\138\228\189\160\229\190\158\231\185\170\232\163\189\229\144\141\229\150\174\232\163\161\230\139\191\229\135\186\228\190\134\239\188\140
-- \229\156\176\233\157\162\231\137\185\230\149\136\231\149\171\229\174\140\231\148\177\233\128\153\232\163\161\232\163\156\231\149\171\239\188\140\233\166\172\228\184\138\230\148\190\229\155\158\229\144\141\229\150\174\227\128\130\228\184\137\229\128\139\229\156\176\230\150\185\233\131\189\230\156\131\230\170\162\230\159\165\230\156\137\230\178\146\230\156\137\230\148\190\229\155\158\229\142\187\239\188\140\228\184\128\229\185\128\233\131\189\228\184\141\230\156\131\230\188\143
local off = nil
local function showMe()
    if not off then return end
    local c = getCell()
    local l = c and c:getObjectList()
    if l and not l:contains(off) and off:getCurrentSquare() then l:add(off) end
    off = nil
end
FX.showMe = showMe
function FX.hideMe()
    if off or FX.noRedraw then return end
    local any = false
    for i = 1, #acts do if acts[i].g0 or acts[i].g1 then any = true; break end end
    if not any then return end
    local p = getSpecificPlayer(0)
    if not p or p:getVehicle() or p:isDead() or not p:getCurrentSquare() then return end
    local l = getCell():getObjectList()
    if l:contains(p) then l:remove(p); off = p end
end
-- \231\156\159\228\186\186\229\136\134\232\186\171\227\128\129\230\174\152\229\189\177\239\188\154\230\138\138\228\189\160\232\135\170\229\183\177\231\154\132 3D \230\168\161\229\158\139\229\156\168\229\136\165\231\154\132\228\189\141\231\189\174\229\134\141\231\149\171\228\184\128\233\129\141\239\188\140\232\161\163\230\156\141\227\128\129\229\139\149\228\189\156\227\128\129\229\133\137\231\133\167\233\131\189\229\146\140\230\156\172\228\186\186\228\184\128\230\168\163\239\188\140\230\174\173\229\177\141\229\146\140\231\137\134\231\133\167\230\168\163\230\156\131\230\147\139\228\189\143\229\174\131\227\128\130
-- \231\137\185\230\149\136\231\154\132 g0 \232\163\161\230\175\143\229\185\128\229\143\171\228\184\128\230\172\161 FX.body\239\188\140\229\156\176\233\157\162\231\137\185\230\149\136\231\149\171\229\174\140\228\187\165\229\190\140\231\181\177\228\184\128\231\149\171\227\128\130\229\188\149\230\147\142\230\140\137\228\186\186\231\137\169\231\143\190\229\156\168\231\154\132\229\157\144\230\168\153\231\149\171\239\188\140\230\137\128\228\187\165\231\149\171\231\154\132\233\130\163\228\184\128\228\184\139\232\135\168\230\153\130\230\140\170\233\129\142\229\142\187\239\188\140\231\149\171\229\174\140\233\166\172\228\184\138\230\140\170\229\155\158\228\190\134
local bodies, nBody = {}, 0
function FX.body(x, y, z)
    if nBody >= 16 then return end
    nBody = nBody + 1
    bodies[nBody] = { x, y, z }
    flatShadow(x, y, z)
end
local function drawBodies(p)
    if nBody == 0 then return end
    local n = nBody
    nBody = 0
    local sq = p:getCurrentSquare()
    if not sq or p:getVehicle() or p:isDead() then return end
    local x, y, z, li = p:getX(), p:getY(), p:getZ(), sq:getLightInfo(0)
    local ok, err = pcall(function()
        for i = 1, n do
            local b = bodies[i]
            p:setX(b[1]); p:setY(b[2]); p:setZ(b[3])
            p:render(b[1], b[2], b[3], li, true, false, nil)
        end
    end)
    p:setX(x); p:setY(y); p:setZ(z)
    if not ok then print(_L("[\232\182\133\232\131\189\229\138\155] \229\136\134\232\186\171 \229\135\186\233\140\175: ", 2646) .. tostring(err)) end
end
local groundPass = guard(_L("\229\156\176\233\157\162\231\137\185\230\149\136", 2647), function(pi)
    if pi ~= 0 then return end
    local me = off
    showMe()
    if #acts == 0 and not me then return end
    local p = getSpecificPlayer(0)
    if not p then return end
    begin(p)
    local lift = FX.lift or 0                                    -- \232\183\179\229\156\168\229\141\138\231\169\186\239\188\136\229\185\190\229\177\164\230\168\147\233\171\152\239\188\137
    if me then me:renderShadow(PX, PY, PZ) end
    ready()
    blend(false); paint("g0")
    blend(true); paint("g1")
    blend(false)
    local sq = me and me:getCurrentSquare()
    if sq then me:render(PX, PY, PZ + lift, sq:getLightInfo(0), true, false, nil) end
    drawBodies(p)
end)
local worldPass = guard(_L("\231\137\185\230\149\136", 2648), function()
    showMe()
    local p = getSpecificPlayer(0)
    if not p then return end
    local t = getTimestampMs()
    local dt = min(0.05, max(0, (t - last) / 1000))
    last = t
    if isGamePaused() then dt = 0 end
    local rdt = dt                                -- \231\156\159\229\175\166\230\153\130\233\150\147\239\188\155\231\137\185\230\149\136\231\154\132\230\153\130\233\150\147\232\183\159\232\145\151\230\133\162\229\139\149\228\189\156\228\184\128\232\181\183\230\133\162
    dt = dt * (FX.ts or 1)
    clock = clock + dt
    FX.dt = dt
    FILM.fl, FILM.fc = 0, nil
    if flash then
        flash.t = flash.t + rdt                    -- \233\150\131\229\133\137\230\140\137\231\156\159\229\175\166\230\153\130\233\150\147\232\181\176\239\188\140\230\133\162\229\139\149\228\189\156\232\163\161\228\185\159\228\184\128\233\150\131\229\176\177\233\129\142
        local k = 1 - flash.t / flash.life
        if k <= 0 then flash = nil else FILM.fl, FILM.fc = flash.a * k * k, flash.c end
    end
    local film = FX.filmTick and not FX.noPost and FX.filmTick(rdt)
    -- \229\144\140\230\153\130\231\149\171\231\154\132\230\157\177\232\165\191\229\164\170\229\164\154\230\153\130\228\185\159\229\163\147\228\184\128\233\187\158\239\188\140\229\185\190\229\141\129\233\161\134\233\154\149\231\159\179\228\184\128\232\181\183\231\130\184\230\137\141\231\156\139\229\190\151\230\184\133
    NIGHT = (1 - 0.30 * getGameTime():getNight()) * (1 - 0.25 * min(1, max(0, #acts - 40) / 80))
    -- \231\135\136\229\133\137
    for i = #lights, 1, -1 do
        local o = lights[i]
        o.left = o.left - dt
        if o.left <= 0 then getCell():removeLamppost(o.li); table.remove(lights, i) end
    end
    if veil.a < veil.to then veil.a = min(veil.to, veil.a + veil.sp * dt) elseif veil.a > veil.to then veil.a = max(veil.to, veil.a - veil.sp * dt) end
    if #acts == 0 and #parts == 0 and #addp == 0 and not flash and veil.a <= 0.003 and #screens == 0 and bloomNow < 0.01 and not film then return end
    begin(p)
    for i = #bends, 1, -1 do bends[i] = nil end
    runScreens(dt)
    -- \232\181\176\230\153\130\233\150\147\239\188\140\229\142\187\230\142\137\230\173\187\230\142\137\231\154\132
    local n, j = #acts, 0
    for i = 1, n do
        local a = acts[i]
        a.t = a.t + dt
        FX.G, FX.R = a.G, a.R
        if a.step and not a.dead then a.step(a, dt) end
        if a.t >= a.life or a.dead then a.dead = true; if a.done then a.done(a) end
        else j = j + 1; if j ~= i then acts[j] = a end end
    end
    FX.G, FX.R = nil, nil
    -- step / done \232\163\161\229\143\175\232\131\189\229\143\136\229\138\160\228\186\134\230\150\176\231\154\132\239\188\140\230\142\165\229\156\168\229\190\140\233\157\162
    local m = #acts
    for i = n + 1, m do j = j + 1; if j ~= i then acts[j] = acts[i] end end
    for i = j + 1, m do acts[i] = nil end
    ready()
    blend(false)
    if veil.a > 0.003 then R:renderPoly(tex(T.px), 0, 0, SW, 0, SW, SH, 0, SH, veil.r, veil.g, veil.b, veil.a, 0.25, 0.25, 0.75, 0.25, 0.75, 0.75, 0.25, 0.75) end
    paint("w0"); drawParts(parts, dt)
    blend(true); paint("w1"); drawParts(addp, dt)
    -- \233\150\131\229\133\137\229\185\179\230\153\130\229\156\168\232\145\151\232\137\178\229\153\168\232\163\161\229\129\154\239\188\154\230\149\180\229\128\139\231\149\171\233\157\162\230\140\137\230\175\148\228\190\139\232\174\138\228\186\174\239\188\140\231\156\139\229\190\151\230\184\133\232\188\170\229\187\147\239\188\155\233\151\156\230\142\137\231\149\171\233\157\162\231\137\185\230\149\136\230\153\130\230\137\141\232\147\139\228\184\128\229\177\164\233\161\143\232\137\178
    if flash and (FX.noPost or FX.noFilm) then R:renderPoly(tex(T.px), 0, 0, SW, 0, SW, SH, 0, SH, flash.c[1], flash.c[2], flash.c[3], FILM.fl * 0.6, 0.25, 0.25, 0.75, 0.25, 0.75, 0.75, 0.25, 0.75) end
    blend(false)
    meter(rdt)
    drawPost(dt)
end)
-- \231\149\171\229\156\168\231\149\140\233\157\162\229\177\164\231\154\132\230\157\177\232\165\191\239\188\136\231\148\168\229\177\143\229\185\149\229\131\143\231\180\160\239\188\140\228\184\141\232\183\159\232\145\151\233\143\161\233\160\173\232\181\176\239\188\137\239\188\154fn(k, t, tm, W, H)
local overs, logs = {}, {}
function FX.over(life, fn) local o = { t = 0, life = life, fn = fn }; overs[#overs + 1] = o; return o end
-- \230\142\167\229\136\182\232\135\186\229\173\151\229\185\149\239\188\154\228\184\128\229\128\139\229\173\151\228\184\128\229\128\139\229\173\151\230\137\147\229\135\186\228\190\134\239\188\140\229\129\156\228\184\128\230\156\131\229\133\146\229\134\141\230\183\161\230\142\137
function FX.log(s, c) logs[#logs + 1] = { s = s, c = c or { 0.35, 1, 1 }, t = 0 }; if #logs > 7 then table.remove(logs, 1) end end
local function drawOver(dt)
    local tm = getTextManager()
    local W, H = getCore():getScreenWidth(), getCore():getScreenHeight()
    local n, j = #overs, 0
    for i = 1, n do
        local o = overs[i]
        o.t = o.t + dt
        if o.t < o.life and not o.dead then o.fn(o.t / o.life, o.t, tm, W, H, o); j = j + 1; if j ~= i then overs[j] = o end end
    end
    for i = j + 1, n do overs[i] = nil end
    n, j = #logs, 0
    local x, y = floor(W * 0.5 + 110), floor(H * 0.5 - 190)
    for i = 1, n do
        local o = logs[i]
        o.t = o.t + dt
        if o.t < 3.4 then
            local a = o.t > 2.6 and (3.4 - o.t) / 0.8 or 1
            local k = min(#o.s, floor(o.t * 46) + 1)
            local s = o.s:sub(1, k) .. ((k < #o.s or floor(o.t * 3) % 2 == 0 and i == n) and "_" or "")
            tm:DrawString(UIFont.Medium, x + 1, y + 1, s, 0, 0, 0, a * 0.9); tm:DrawString(UIFont.Medium, x, y, s, o.c[1], o.c[2], o.c[3], a)
            y = y + 24
            j = j + 1
            if j ~= i then logs[j] = o end
        end
    end
    for i = j + 1, n do logs[i] = nil end
end
local textPass = guard(_L("\229\130\183\229\174\179\230\149\184\229\173\151", 2649), function()
    local n = #texts
    if #overs > 0 or #logs > 0 then drawOver(FX.dt) end
    if n == 0 then return end
    local tm, dt, j = getTextManager(), FX.dt, 0
    for i = 1, n do
        local o = texts[i]
        o.t = o.t + dt
        if o.t < o.life then
            local k = o.t / o.life
            local x, y = isoToScreenX(0, o.x, o.y, o.z), isoToScreenY(0, o.x, o.y, o.z)
            local up = (70 + 46 * sqrt(k)) / getCore():getZoom(0)
            local a = k > 0.6 and (1 - k) / 0.4 or 1
            local fnt = o.big and UIFont.Large or UIFont.Medium
            tm:DrawStringCentre(fnt, x + o.dx + 1, y - up + 1, o.s, 0, 0, 0, a * 0.8)
            tm:DrawStringCentre(fnt, x + o.dx, y - up, o.s, o.c[1], o.c[2], o.c[3], a)
            j = j + 1
            if j ~= i then texts[j] = o end
        end
    end
    for i = j + 1, n do texts[i] = nil end
end)
local shakeStep = guard(_L("\233\156\135\229\177\143", 2650), function()
    if shake.p <= 0 then return end
    shake.t = shake.t + 0.016
    local k = 1 - shake.t / shake.life
    if k <= 0 then shake.p = 0; return end
    local q = shake.p * k * k
    if not FX.noPost and not FX.noFilm then return end          -- \229\185\179\230\153\130\231\148\177\232\145\151\232\137\178\229\153\168\229\185\179\230\187\145\229\156\176\230\153\131\239\188\136Esper01FxCine\239\188\137\239\188\140\233\151\156\230\142\137\231\149\171\233\157\162\231\137\185\230\149\136\230\153\130\230\137\141\231\155\180\230\142\165\230\140\170\233\143\161\233\160\173
    IsoCamera.setOffX(IsoCamera.getOffX() + rnd(-q, q)); IsoCamera.setOffY(IsoCamera.getOffY() + rnd(-q, q))
end)
function FX.shakeNow() if shake.p <= 0 then return 0 end; local k = 1 - shake.t / shake.life; return k > 0 and shake.p * k * k or 0 end
function FX.clear()
    if FX.clearFilm then FX.clearFilm() end
    -- \229\133\136\229\133\168\233\131\168\230\145\152\228\184\139\228\190\134\229\134\141\230\148\182\229\176\190\239\188\154\230\148\182\229\176\190\230\153\130\229\143\136\229\134\146\229\135\186\228\190\134\231\154\132\230\150\176\231\137\185\230\149\136\239\188\136\231\136\134\231\130\184\228\185\139\233\161\158\239\188\137\228\185\159\228\184\128\232\181\183\228\184\159\230\142\137\239\188\140\228\184\141\232\131\189\229\156\168\229\136\151\232\161\168\232\163\161\231\149\153\231\169\186\230\180\158
    local old = {}
    for i = #acts, 1, -1 do old[#old + 1] = acts[i]; acts[i] = nil end
    for _, a in ipairs(old) do a.dead = true; if a.done then pcall(a.done, a) end end
    for i = #acts, 1, -1 do acts[i] = nil end
    for i = #parts, 1, -1 do parts[i] = nil end
    for i = #addp, 1, -1 do addp[i] = nil end
    for i = #lights, 1, -1 do getCell():removeLamppost(lights[i].li); lights[i] = nil end
    flash = nil
    veil.a, veil.to = 0, 0
    shake.p = 0
    for i = #screens, 1, -1 do screens[i] = nil end
    for i = #overs, 1, -1 do overs[i] = nil end
    for i = #logs, 1, -1 do logs[i] = nil end
    bloomNow = 0
end
function FX.count() return #acts, #parts + #addp, #lights end
-- \233\135\141\232\164\135\232\188\137\229\133\165\230\153\130\229\133\136\230\145\152\230\142\137\232\136\138\231\154\132
if ES.fxHooks then for ev, fn in pairs(ES.fxHooks) do Events[ev].Remove(fn) end end
ES.fxHooks = { RenderOpaqueObjectsInWorld = groundPass, OnPostRender = worldPass, OnPreUIDraw = textPass, OnTick = shakeStep,
    OnTickEvenPaused = guard(_L("\232\163\156\231\149\171", 2651), function() showMe(); if isGamePaused() then FX.hideMe() end end) }
for ev, fn in pairs(ES.fxHooks) do Events[ev].Add(fn) end

-- =====================================================================
-- \229\133\131\231\180\160\233\162\168\230\160\188\239\188\154\233\161\143\232\137\178\227\128\129\231\148\168\229\147\170\228\186\155\231\180\160\230\157\144
-- =====================================================================
-- c \228\184\187\232\137\178  k \233\171\152\229\133\137  circle \231\172\172\229\185\190\231\168\174\230\179\149\233\153\163  bits \229\176\143\231\178\146\229\173\144\239\188\136bits.png \231\172\172\229\185\190\230\160\188\239\188\137  spike \229\156\176\229\136\186  mist \233\156\167\231\154\132\233\161\143\232\137\178  s \232\129\178\233\159\179 { \231\153\188\229\139\149, \229\145\189\228\184\173 }  st \233\153\132\229\184\182\231\139\128\230\133\139
local S = {
    fire    = { c = { 1, 0.36, 0.06 }, k = { 1, 0.82, 0.42 }, circle = 0, bits = { 57, 56 }, flame = true, smoke = true, spike = "rock", s = { "fire", "boom" }, st = "burn" },
    ice     = { c = { 0.42, 0.78, 1 }, k = { 0.92, 1, 1 }, circle = 1, bits = { 2, 3, 6, 7 }, spike = "crystal", mist = { 0.75, 0.9, 1 }, s = { "ice", "icebreak" }, st = "freeze" },
    thunder = { c = { 0.35, 0.52, 1 }, k = { 1, 1, 1 }, circle = 2, bits = { 57, 63 }, elec = true, s = { "zap", "thunder" }, st = "shock" },
    wind    = { c = { 0.55, 0.92, 0.78 }, k = { 0.95, 1, 0.98 }, circle = 3, bits = { 57, 0 }, mist = { 0.8, 0.95, 0.9 }, s = { "wind", "wind" }, st = "push" },
    earth   = { c = { 0.95, 0.66, 0.30 }, k = { 1, 0.92, 0.7 }, circle = 4, bits = { 61, 61, 56 }, spike = "rock", solid = { 1, 0.84, 0.62 }, mist = { 0.72, 0.60, 0.44 }, s = { "rock", "rock" }, st = "down" },
    water   = { c = { 0.16, 0.50, 1 }, k = { 0.75, 0.93, 1 }, circle = 1, bits = { 4, 5 }, water = true, mist = { 0.55, 0.78, 1 }, s = { "water", "water" }, st = "push" },
    light   = { c = { 1, 0.84, 0.36 }, k = { 1, 1, 0.92 }, circle = 5, bits = { 10, 9, 56 }, s = { "holy", "holy" }, st = "stun" },
    dark    = { c = { 0.50, 0.16, 0.92 }, k = { 0.85, 0.65, 1 }, circle = 6, bits = { 56, 44 }, black = true, mist = { 0.20, 0.10, 0.32 }, s = { "dark", "dark" }, st = "fear" },
    wood    = { c = { 0.32, 0.88, 0.26 }, k = { 0.85, 1, 0.7 }, circle = 7, bits = { 0, 0, 56 }, spike = "thorn", solid = { 0.45, 0.75, 0.30 }, s = { "woodcast", "woodhit" }, st = "root" },
    metal   = { c = { 0.70, 0.80, 1 }, k = { 1, 1, 1 }, circle = 15, bits = { 6, 8, 10 }, blade = 0, s = { "slash", "swords" }, st = "bleed" },
    poison  = { c = { 0.46, 0.95, 0.12 }, k = { 0.88, 1, 0.5 }, circle = 7, bits = { 5, 56 }, mist = { 0.42, 0.78, 0.16 }, s = { "poison", "poison" }, st = "poison" },
    blood   = { c = { 0.95, 0.05, 0.08 }, k = { 1, 0.55, 0.5 }, circle = 11, bits = { 4, 4, 56 }, spike = "crystal", solid = { 0.85, 0.08, 0.10 }, mist = { 0.5, 0.02, 0.05 }, s = { "blood", "blood" }, st = "bleed" },
    time    = { c = { 1, 0.78, 0.34 }, k = { 1, 0.97, 0.82 }, circle = 8, bits = { 42, 40, 10 }, s = { "timestop", "timego" }, st = "slow" },
    space   = { c = { 0.58, 0.36, 1 }, k = { 0.92, 0.86, 1 }, circle = 9, bits = { 41, 10, 56 }, s = { "spacecast", "spacehit" }, st = "slow" },
    rule    = { c = { 1, 0.92, 0.70 }, k = { 1, 1, 1 }, circle = 10, bits = { 16, 20, 25, 30, 35 }, s = { "rule", "rule" }, st = "stun" },
    soul    = { c = { 0.25, 0.98, 0.82 }, k = { 0.85, 1, 0.97 }, circle = 12, bits = { 48, 56 }, mist = { 0.2, 0.6, 0.55 }, s = { "soulcast", "soulhit" }, st = "fear" },
    chaos   = { c = { 1, 0.16, 0.62 }, k = { 1, 0.78, 0.92 }, circle = 13, bits = { 53, 47, 63 }, boom = true, s = { "chaoscast", "chaoshit" }, st = "chaos" },
    system  = { c = { 0.12, 0.95, 1 }, k = { 0.9, 1, 1 }, circle = 14, bits = { 41, 10 }, s = { "system", "laser" }, st = "stun" },
    mind    = { c = { 1, 0.45, 0.88 }, k = { 1, 0.88, 0.98 }, circle = 12, bits = { 62, 56 }, s = { "mind", "mind" }, st = "sleep" },
    sonic   = { c = { 0.62, 0.88, 1 }, k = { 1, 1, 1 }, circle = 15, bits = { 12, 13 }, s = { "sonic", "sonic" }, st = "stun" },
    lava    = { c = { 1, 0.24, 0.02 }, k = { 1, 0.75, 0.25 }, circle = 0, bits = { 61, 57 }, flame = true, smoke = true, spike = "rock", solid = { 0.55, 0.20, 0.10 }, boom = true, s = { "lavacast", "lavahit" }, st = "burn" },
    sand    = { c = { 0.95, 0.78, 0.42 }, k = { 1, 0.95, 0.75 }, circle = 4, bits = { 61, 56 }, mist = { 0.82, 0.68, 0.42 }, solid = { 0.85, 0.70, 0.45 }, spike = "rock", s = { "sandcast", "sandhit" }, st = "slow" },
    crystal = { c = { 0.95, 0.40, 1 }, k = { 1, 0.92, 1 }, circle = 1, bits = { 46, 6, 7 }, spike = "crystal", solid = { 0.90, 0.55, 1 }, s = { "crystalcast", "crystalhit" }, st = "bleed" },
    gravity = { c = { 0.42, 0.24, 0.90 }, k = { 0.8, 0.72, 1 }, circle = 9, bits = { 56, 61 }, black = true, s = { "gravitycast", "gravityhit" }, st = "down" },
    star    = { c = { 0.55, 0.68, 1 }, k = { 1, 0.98, 0.86 }, circle = 15, bits = { 10, 11 }, boom = true, s = { "starcast", "starhit" }, st = "burn" },
    bone    = { c = { 0.95, 0.90, 0.72 }, k = { 1, 1, 0.92 }, circle = 6, bits = { 50, 15 }, spike = "bone", solid = { 1, 0.95, 0.82 }, s = { "bonecast", "bonehit" }, st = "bleed" },
    acid    = { c = { 0.70, 1, 0.05 }, k = { 0.95, 1, 0.55 }, circle = 7, bits = { 4, 5 }, mist = { 0.6, 0.85, 0.1 }, s = { "acidcast", "acidhit" }, st = "poison" },
    plasma  = { c = { 1, 0.25, 0.95 }, k = { 1, 0.9, 1 }, circle = 2, bits = { 57, 56 }, elec = true, boom = true, s = { "plasmacast", "plasmahit" }, st = "burn" },
    holyfire = { c = { 0.30, 0.55, 1 }, k = { 0.85, 0.95, 1 }, circle = 0, bits = { 57, 56 }, flame = true, s = { "holyfirecast", "boom" }, st = "burn" },
    hellfire = { c = { 0.62, 0.10, 0.85 }, k = { 1, 0.55, 0.9 }, circle = 6, bits = { 57, 56 }, flame = true, black = true, s = { "hellcast", "bigboom" }, st = "burn" },
    force   = { c = { 1, 0.66, 0.18 }, k = { 1, 0.95, 0.75 }, circle = 15, bits = { 56, 57 }, s = { "buff", "impact" }, st = "down" },
    magnet  = { c = { 0.95, 0.28, 0.32 }, k = { 0.75, 0.85, 1 }, circle = 14, bits = { 8, 40 }, elec = true, s = { "magnetcast", "swords" }, st = "down" },
    life    = { c = { 0.40, 1, 0.52 }, k = { 0.95, 1, 0.85 }, circle = 7, bits = { 14, 55, 0 }, s = { "heal", "heal" }, st = "stun" },
    ink     = { c = { 0.46, 0.46, 0.56 }, k = { 0.94, 0.94, 0.98 }, circle = 15, bits = { 56, 0 }, mist = { 0.12, 0.12, 0.15 }, s = { "ink", "ink" }, st = "bleed" },
    sakura  = { c = { 1, 0.42, 0.66 }, k = { 1, 0.88, 0.94 }, circle = 7, bits = { 0, 56, 14 }, s = { "koto", "sever" }, st = "bleed" },
    moon    = { c = { 0.56, 0.74, 1 }, k = { 1, 1, 1 }, circle = 12, bits = { 56, 10, 11 }, s = { "mooncast", "moonhit" }, st = "slow" },
    gold    = { c = { 1, 0.66, 0.16 }, k = { 1, 0.94, 0.70 }, circle = 5, bits = { 56, 10, 57 }, s = { "goldcast", "goldhit" }, st = "stun" },
    void    = { c = { 0.34, 0.30, 0.60 }, k = { 0.8, 0.75, 1 }, circle = 9, bits = { 41, 56 }, black = true, mist = { 0.08, 0.06, 0.14 }, s = { "voidcast", "voidhit" }, st = "slow" },
}
FX.S = S
function FX.style(id) return S[id] or S.force end

-- =====================================================================
-- \231\181\132\229\144\136\231\137\185\230\149\136
-- =====================================================================
-- \230\146\146\228\184\128\230\138\138\229\176\143\231\178\146\229\173\144\227\128\130o\239\188\154n \230\149\184\233\135\143, r \229\141\138\229\190\145, up \233\171\152\229\186\166, sp \230\176\180\229\185\179\233\128\159\229\186\166, vz \228\184\138\229\141\135\233\128\159\229\186\166, g \233\135\141\229\138\155, size, life, spread
function FX.bits(x, y, z, sty, o)
    local list = sty.bits
    for _ = 1, floor((o.n or 8) * (FX.quality or 1) + 0.5) do
        local a, d = rnd(0, TAU), rnd(0, o.r or 0.2)
        local sp = (o.sp or 2) * rnd(0.4, 1)
        local f = list[rint(#list)]
        local light = f == 56 or f == 57 or f == 10 or f >= 16 and f < 40
        local c = light and sty.c or (sty.solid or sty.k)
        local p = col({ tex = T.bits, f = f, x = x + cos(a) * d, y = y + sin(a) * d, z = z, up = (o.up or 40) + rnd(-12, 12), vx = cos(a) * sp, vy = sin(a) * sp,
            vz = (o.vz or 120) * rnd(0.5, 1.2), g = o.g or 260, life = (o.life or 0.7) * rnd(0.6, 1.2), s0 = (o.size or 16) * rnd(0.6, 1.3), s1 = 2, rot = rnd(0, TAU), vr = rnd(-7, 7), add = light }, c)
        if f == 57 then p.w, p.h, p.vr = 0.5, 1.5, 0 end
        FX.p(p)
    end
end
-- \229\133\137\229\156\136\232\178\188\232\145\151\229\156\176\233\157\162\230\147\180\230\149\163
function FX.ring(x, y, z, r0, r1, life, c, f, a, up)
    if low() then c, a, f = { c[1] * 0.25 + 0.58, c[2] * 0.25 + 0.54, c[3] * 0.25 + 0.46 }, (a or 1) * 0.38, 0 end          -- \229\143\170\230\152\175\228\184\128\229\156\136\230\176\163\230\181\170
    return FX.add({ life = life, g1 = function(s, k)
        local q = 1 - (1 - k) * (1 - k)
        flat(T.rings, x, y, z, r0 + (r1 - r0) * q, 0, c[1], c[2], c[3], (a or 1) * (1 - k), f or 0, up)
    end })
end
-- \230\179\149\233\153\163\239\188\154\230\133\162\230\133\162\232\189\137\239\188\140\230\183\161\229\133\165\230\183\161\229\135\186\239\188\155follow = \232\183\159\232\145\151\232\170\176\232\181\176
function FX.circle(x, y, z, rad, life, sty, o)
    o = o or {}
    if low() then                                      -- \229\135\161\228\186\186\230\178\146\230\156\137\230\179\149\233\153\163\239\188\154\229\156\176\228\184\138\230\183\161\230\183\161\228\184\128\229\156\136\232\162\171\230\176\163\230\181\129\229\144\185\233\150\139\231\154\132\229\156\159
        return FX.add({ life = life, x = x, y = y, z = z, rad = rad, g0 = function(s, k, t)
            if o.follow then s.x, s.y, s.z = o.follow:getX(), o.follow:getY(), o.follow:getZ() end
            s.rr = s.rad * 0.8
            flat(T.rings, s.x, s.y, s.z, s.rr * min(1, 0.3 + t * 3), 0, 0.80, 0.74, 0.62, fade(s, 0.1, 0.3) * 0.22 * (o.a or 1), 0)
        end })
    end
    if FX.G == 5 then o = setmetatable({ inner = false, a = (o.a or 0.9) * 0.72 }, { __index = o }); rad = rad * 0.85 end
    local c, f = sty.c, o.f or sty.circle
    local sp = o.spin or 0.5
    -- \233\161\143\232\137\178\232\182\138\230\183\186\239\188\140\231\150\138\229\156\168\228\184\128\232\181\183\232\182\138\229\174\185\230\152\147\231\179\138\230\136\144\228\184\128\231\137\135\231\153\189\239\188\140\229\163\147\230\154\151\228\184\128\233\187\158
    local pale = min(1, 1.75 / (c[1] + c[2] + c[3]))
    return FX.add({ life = life, x = x, y = y, z = z, rad = rad, g0 = function(s, k, t)
        if o.follow then s.x, s.y, s.z = o.follow:getX(), o.follow:getY(), o.follow:getZ() end
        local grow = min(1, t / 0.28)
        s.rr = s.rad * (0.55 + 0.45 * grow * (2 - grow))
        -- \229\162\138\228\184\128\229\177\164\230\154\151\229\189\177\239\188\140\231\153\189\229\164\169\231\154\132\230\183\186\232\137\178\229\156\176\233\157\162\228\184\138\228\185\159\231\156\139\229\190\151\230\184\133
        local a = fade(s, 0.25, 0.4) * (o.a or 0.9)
                flat(T.dark, s.x, s.y, s.z, s.rr * 1.16, 0, c[1] * 0.10, c[2] * 0.10, c[3] * 0.12, a * 0.26, 0)
        flat(T.dark, s.x, s.y, s.z, s.rr * 1.1, 0, 0, 0, 0, a * 0.42, 1)
        flat(T.circles, s.x, s.y, s.z, s.rr, t * sp, c[1], c[2], c[3], a * 0.80, f)
        if o.inner ~= false then flat(T.circles, s.x, s.y, s.z, s.rr * 0.52, -t * sp * 1.7, c[1] * 0.6 + sty.k[1] * 0.4, c[2] * 0.6 + sty.k[2] * 0.4, c[3] * 0.6 + sty.k[3] * 0.4, a * 0.62, 15) end
    end, g1 = function(s, k, t)
        local a = fade(s, 0.25, 0.4) * (o.a or 0.9)
        local rr = s.rr
        flat(T.glow, s.x, s.y, s.z, rr * 1.25, 0, c[1], c[2], c[3], a * 0.15 * pale)
        flat(T.circles, s.x, s.y, s.z, rr, t * sp, c[1], c[2], c[3], a * (0.12 + 0.36 * pale * pale), f)
        if o.inner ~= false then flat(T.circles, s.x, s.y, s.z, rr * 0.52, -t * sp * 1.7, sty.k[1], sty.k[2], sty.k[3], a * 0.12 * pale, 15) end
    end })
end
-- \229\156\176\228\184\138\231\149\153\229\128\139\229\141\176\229\173\144
function FX.decal(name, x, y, z, rad, life, c, f, glowing)
    if glowing and low() then glowing, c = nil, { 0.05, 0.05, 0.04, 0.55 } end
    local t, rot = T[name], rnd(0, TAU)
    local fn = function(s) flat(t, x, y, z, rad * min(1, 0.4 + s.t * 6), rot, c[1], c[2], c[3], fade(s, 0.05, life * 0.5) * (c[4] or 1), f) end
    return FX.add(glowing and { life = life, g1 = fn } or { life = life, g0 = fn })
end
-- \228\184\128\233\150\131\232\128\140\233\129\142\231\154\132\230\152\159\232\138\146
function FX.burst(x, y, z, up, size, c, life)
    if low() then size, c = size * 0.55, { c[1] * 0.4 + 0.42, c[2] * 0.4 + 0.41, c[3] * 0.4 + 0.38 } elseif FX.G == 5 then size = size * 0.8 end
    local f, rot = rint(4) - 1, rnd(0, TAU)
    return FX.add({ life = life or 0.22, w1 = function(s, k)
        local sx, sy = at(x, y, z, up)
        spr(T.burst, sx, sy, size * (0.5 + k * 0.7), size * (0.5 + k * 0.7), rot, c[1], c[2], c[3], 1 - k, f)
        spr(T.glow, sx, sy, size * 1.1, size * 1.1, 0, c[1], c[2], c[3], (1 - k) * 0.8)
    end })
end
-- \231\136\134\231\130\184
function FX.boom(x, y, z, rad, sty, o)
    o = o or {}
    local size = rad * 205
    local c, kc = sty.c, sty.k
    local big = rad >= 3.2
    local rot, flip = rnd(-0.5, 0.5), rint(2) == 1 and -1 or 1
    local pale = min(1, 1.45 / (c[1] + c[2] + c[3])) * (big and 0.85 or 1)       -- \230\183\186\232\137\178\231\154\132\231\136\134\231\130\184\229\163\147\228\184\128\229\163\147\239\188\140\228\184\141\231\132\182\228\184\173\233\150\147\231\179\138\230\136\144\228\184\128\231\137\135\231\153\189
    local life = 0.95 + rad * 0.14
    local grey = sty.black and { 0.20, 0.12, 0.28 } or { 0.52, 0.47, 0.44 }
    FX.add({ life = life, w0 = (sty.smoke or sty.black) and function(s, k)
        local sx, sy = at(x, y, z, 26 + k * 30 * rad ^ 0.5)
        film(T.boomsmoke, sx, sy, size * flip, size, rot, grey[1], grey[2], grey[3], 1, k * 47)
    end or nil, w1 = function(s, k, t)
        local sx, sy = at(x, y, z, 26 + k * 30 * rad ^ 0.5)
        local q = max(0, 1 - k * 2.2)
        spr(T.glow, sx, sy, size * 1.5, size * 1.15, 0, c[1], c[2], c[3], q * q * 0.8 * pale)
        film(T.boom, sx, sy, size * flip, size, rot, c[1], c[2], c[3], 0.35 + 0.65 * pale, k * 47)
        film(T.boomcore, sx, sy, size * flip, size, rot, kc[1], kc[2], kc[3], pale, k * 47)
        if t < 0.16 then
            local e = 1 - t / 0.16
            spr(T.flare, sx, sy, size * 1.6, size * 1.6, 0, kc[1], kc[2], kc[3], e); spr(T.rays, sx, sy, size * (1.0 + t * 4), size * (1.0 + t * 4), rot, kc[1], kc[2], kc[3], e * 0.8, 1)
        end
        if sty.flame and t > 0.1 and k < 0.55 then FX.bend(5, x, y, z, 60, rad * 0.55, 0.5 * (1 - k * 1.8), 0.6) end
    end })
    FX.ring(x, y, z, 0.3, rad * 1.25, 0.40, c, 1, 0.8)
    FX.ring(x, y, z, 0.2, rad * 1.7, 0.46, kc, 0, 0.7)
    FX.wave(x, y, z, rad * 1.9, 0.38 + rad * 0.05, min(1, 0.45 + rad * 0.12), true)
    if big then FX.wave(x, y, z, rad * 1.5, 0.45, 0.6, false, 60) end
    FX.bits(x, y, z, sty, { n = 8 + rad * 5, sp = rad * 2.6, vz = 230, g = 460, up = 30, size = 13 + rad * 2, life = 0.8 })
    -- \230\139\150\232\145\151\231\129\171\229\176\190\231\154\132\231\162\142\229\177\145\229\146\140\230\179\165\229\156\159
    if o.decal ~= false then
        FX.sparks(x, y, z, sty, 4 + rad * 3, rad)
        FX.decal("scorch", x, y, z, rad * 0.8, 14, { 1, 1, 1, 0.85 }, rint(2) - 1)
    end
    FX.light(x, y, z, c, rad * 2.4 + 3, 0.3)
    FX.shake(min(14, 2.5 + rad * 2.2), 0.28 + rad * 0.05)
    if big then FX.flash(kc, 0.22, 0.2) end
    if o.sound ~= false then FX.sound(big and "bigboom" or (sty.s[2] or "boom"), x, y, z) end
end
-- \229\190\128\229\164\150\233\163\155\231\154\132\231\129\171\230\152\159\239\188\154\231\156\159\231\154\132\230\140\137\230\139\139\231\137\169\231\183\154\232\144\189\228\184\139\239\188\140\232\186\171\229\190\140\230\139\150\228\184\128\230\162\157\230\188\184\231\180\176\231\154\132\229\133\137
function FX.sparks(x, y, z, sty, n, rad)
    local c, kc = sty.c, sty.k
    local L = {}
    for i = 1, floor(n * (FX.quality or 1) + 0.5) do
        local a, v = rnd(0, TAU), rnd(0.5, 1) * (2.2 + rad * 1.5)
        L[i] = { x = x, y = y, up = 24, vx = cos(a) * v, vy = sin(a) * v, vz = rnd(230, 520) + rad * 26, tr = {}, life = rnd(0.55, 1.05) + rad * 0.05, dirt = rint(3) == 1, w = rnd(5, 10) + rad }
    end
    local function step(s, dt)
        for i = 1, #L do
            local q = L[i]
            if s.t < q.life then
                table.insert(q.tr, 1, { q.x, q.y, q.up })
                q.tr[8] = nil
                q.x, q.y, q.up, q.vz = q.x + q.vx * dt, q.y + q.vy * dt, q.up + q.vz * dt, q.vz - 760 * dt
                if q.up < 0 then q.up, q.vz, q.vx, q.vy = 0, -q.vz * 0.36, q.vx * 0.55, q.vy * 0.55 end
            end
        end
    end
    return FX.add({ life = 1.2 + rad * 0.05, step = step, w0 = function(s)
        for i = 1, #L do local q = L[i]; if q.dirt and s.t < q.life then local sx, sy = at(q.x, q.y, z, q.up); spr(T.boulder, sx, sy, q.w * 1.7, q.w * 1.7, s.t * 11 + i, 0.42, 0.34, 0.27, 1 - (s.t / q.life) ^ 4, i % 4) end end
    end, w1 = function(s)
        for i = 1, #L do
            local q = L[i]
            if s.t < q.life and not q.dirt then
                local a = 1 - (s.t / q.life) ^ 2
                local px, py = at(q.x, q.y, z, q.up)
                spr(T.glow, px, py, q.w * 2.2, q.w * 2.2, 0, kc[1], kc[2], kc[3], a)
                for k = 1, #q.tr do local bx, by = at(q.tr[k][1], q.tr[k][2], z, q.tr[k][3]); band(T.glow, px, py, bx, by, q.w * (1.5 - k * 0.15), c[1], c[2], c[3], a * (1 - k / 9)); px, py = bx, by end
            end
        end
    end })
end
-- \229\164\169\233\155\183\239\188\154\229\190\158\229\164\169\228\184\138\229\138\136\228\184\139\228\190\134
function FX.strike(x, y, z, sty, scale, quiet)
    scale = scale or 1
    local c, kc = sty.c, sty.k
    local f1, f2, flip = rint(8) - 1, rint(8) - 1, rnd(-0.08, 0.08)
    FX.add({ life = 0.42, w1 = function(s, k, t)
        local sx, sy = at(x, y, z, 0)
        local on = t < 0.09 and 1 or t < 0.13 and 0.25 or t < 0.24 and 0.95 or max(0, 1 - (t - 0.24) / 0.18)
        local f = t < 0.12 and f1 or f2
        local w, h = 190 * scale, 900 * scale
        spr(T.bolt, sx, sy, w, h, flip, c[1], c[2], c[3], on, f, 1)
        spr(T.bolt, sx, sy, w * 1.7, h, flip, c[1], c[2], c[3], on * 0.45, f, 1)
        spr(T.boltcore, sx, sy, w, h, flip, kc[1], kc[2], kc[3], on, f, 1)
        spr(T.glow, sx, sy - 10, 330 * scale, 210 * scale, 0, c[1], c[2], c[3], on * 0.9)
        spr(T.flare, sx, sy - 14, 300 * scale, 200 * scale, 0, kc[1], kc[2], kc[3], on * 0.9)
    end, g1 = function(s, k, t)
        flat(T.crack, x, y, z, 1.25 * scale, flip * 40, c[1], c[2], c[3], (1 - k) * 0.95, f1 % 4)
    end })
    FX.ring(x, y, z, 0.1, 1.9 * scale, 0.35, c, 2, 0.95)
    FX.bits(x, y, z, sty, { n = 9 * scale, sp = 4.5, vz = 190, g = 420, up = 12, size = 15, life = 0.5 })
    FX.light(x, y, z, c, 7 * scale + 3, 0.14)
    FX.shake(3 + scale * 3, 0.22)
    if not quiet then FX.sound("thunder", x, y, z) end
end
-- \229\133\169\233\187\158\228\185\139\233\150\147\231\154\132\233\155\187\229\188\167\239\188\136up \230\152\175\233\155\162\229\156\176\233\171\152\229\186\166\239\188\137\239\188\155a\227\128\129b \229\143\175\228\187\165\230\152\175\230\156\131\229\139\149\231\154\132\230\157\177\232\165\191
local function pos(o) if o.getX then return o:getX(), o:getY(), o:getZ() end return o.x, o.y, o.z end
FX.pos = pos
function FX.arc(a, b, sty, w, life, up1, up2)
    local c, kc = sty.c, sty.k
    local x1, y1, z1 = pos(a)
    local x2, y2, z2 = pos(b)
    local seed = rint(8)
    return FX.add({ life = life or 0.26, w1 = function(s, k, t)
        local ax, ay = at(x1, y1, z1, up1 or 62)
        local bx, by = at(x2, y2, z2, up2 or 62)
        local f = (seed + floor(t * 26)) % 8
        local on = (1 - k) * (floor(t * 40) % 3 == 2 and 0.6 or 1)
        band(T.arc, ax, ay, bx, by, w * 1.8, c[1], c[2], c[3], on, f)
        band(T.arccore, ax, ay, bx, by, w * 1.5, kc[1], kc[2], kc[3], on, f)
        spr(T.glow, bx, by, w * 1.6, w * 1.6, 0, c[1], c[2], c[3], on)
    end })
end
-- \229\156\176\229\136\186\239\188\154\231\140\155\229\156\176\233\149\183\229\135\186\228\190\134\239\188\140\229\129\156\228\184\128\230\156\131\229\133\146\239\188\140\229\134\141\231\184\174\229\155\158\229\142\187
function FX.spike(x, y, z, sty, o)
    o = o or {}
    local kind = o.kind or sty.spike or "crystal"
    local t0, c = T[kind], sty.solid or { 0.55 + sty.c[1] * 0.45, 0.55 + sty.c[2] * 0.45, 0.55 + sty.c[3] * 0.45 }
    local h, f, lean = (o.h or 150) * rnd(0.85, 1.15), rint(8) - 1, rnd(-0.14, 0.14) + (o.lean or 0)
    local w = h * (kind == "thorn" and 0.62 or 0.5)
    local hold = o.hold or 0.7
    local flip = rint(2) == 1 and -1 or 1
    local life = 0.14 + hold + 0.28
    FX.add({ life = life, w0 = function(s, k, t)
        local g = t < 0.14 and (t / 0.14) * (2 - t / 0.14) * 1.08 or t < 0.2 and 1.08 - (t - 0.14) * 1.33 or 1
        local a = 1
        if t > 0.14 + hold then local q = (t - 0.14 - hold) / 0.28; g = 1 - q * 0.75; a = 1 - q end
        local sx, sy = at(x, y, z, -6)
        spr(t0, sx, sy, w * flip * (0.6 + 0.4 * g), h * g, lean, c[1], c[2], c[3], a, f, 1)
    end, w1 = function(s, k, t)
        if t > 0.14 + hold then return end
        local sx, sy = at(x, y, z, 0)
        spr(T.glow, sx, sy - 14, w * 1.3, w * 0.8, 0, sty.c[1], sty.c[2], sty.c[3], (1 - k) * 0.7)
        if kind == "crystal" and t < 0.35 then spr(T.flare, sx, sy - h * 0.85, 90, 90, 0, 1, 1, 1, 1 - t / 0.35) end
    end })
    FX.bits(x, y, z, sty, { n = o.bits or 4, sp = 2.4, vz = 170, g = 480, up = 8, size = 14, life = 0.6 })
end
-- \233\156\167\229\156\152
function FX.mist(x, y, z, c, size, life, a, up)
    FX.p(col({ tex = T.mist, f = rint(4) - 1, x = x, y = y, z = z, up = up or 20, vx = rnd(-0.25, 0.25), vy = rnd(-0.25, 0.25), vz = 9, life = life, s0 = size * 0.6, s1 = size * 1.25, h = 0.62,
        rot = rnd(-0.3, 0.3), a = a or 0.5, fin = 0.3, add = false }, c))
end
function FX.smoke(x, y, z, c, size, life, a, up)
    FX.p(col({ tex = T.smoke, anim = 32, x = x, y = y, z = z, up = up or 20, vx = rnd(-0.3, 0.3), vy = rnd(-0.3, 0.3), vz = 42, life = life, s0 = size * 0.7, s1 = size * 1.4, rot = rnd(0, TAU), vr = rnd(-0.6, 0.6), a = a or 0.7, add = false }, c))
end
-- \228\184\128\230\156\181\231\129\171\239\188\154\229\156\176\228\184\138\231\135\146\227\128\129\232\186\171\228\184\138\231\135\146\233\131\189\231\148\168\229\174\131
function FX.flame(x, y, z, sty, size, life, up)
    local c, kc = sty.c, sty.k
    local o = { tex = T.flame, loop = 32, f = rint(32), x = x, y = y, z = z, up = up or 0, life = life, s0 = size, s1 = size * 0.75, w = 0.62, h = 1.16, ay = 0.97, fin = 0.25, a = 0.95 }
    FX.p(col(o, c))
    local q = { tex = T.flamecore, loop = 32, f = o.f, x = x, y = y, z = z, up = up or 0, life = life, s0 = size, s1 = size * 0.75, w = 0.62, h = 1.16, ay = 0.97, fin = 0.25, a = 0.95 }
    FX.p(col(q, kc))
end
-- \230\150\172\230\147\138\229\133\137\229\188\167\239\188\140dir = \228\184\150\231\149\140\232\163\161\231\154\132\230\150\185\229\144\145\239\188\136\229\188\167\229\186\166\239\188\137
function FX.slash(x, y, z, dir, size, sty, o)
    o = o or {}
    local c, kc = sty.c, sty.k
    local f, up = o.f or 0, o.up or 66
    -- \228\184\150\231\149\140\230\150\185\229\144\145 -> \231\149\171\233\157\162\230\150\185\229\144\145
    local dx, dy = cos(dir), sin(dir)
    local ang = atan2((dx + dy) * 32, (dx - dy) * 64)
    local flip = o.flip and -1 or 1
    local life = o.life or 0.24
    FX.add({ life = life, w1 = function(s, k)
        local sx, sy = at(x + dx * (o.push or 0) * k, y + dy * (o.push or 0) * k, z, up)
        local q = size * (0.82 + 0.3 * k)
        local a = 1 - k * k
        local rot = ang + (1 - k) * -0.9 * flip
        spr(T.slash, sx, sy, q, q * 0.78 * flip, rot, c[1], c[2], c[3], a, f)
        spr(T.slash, sx, sy, q * 1.08, q * 0.86 * flip, rot, c[1], c[2], c[3], a * 0.5, f)
        spr(T.slashcore, sx, sy, q, q * 0.78 * flip, rot, kc[1], kc[2], kc[3], a, f)
    end })
end
-- \229\133\137\230\159\177
function FX.pillar(x, y, z, w, h, life, sty, o)
    if FX.low() then FX.mist(x, y, z, { 0.78, 0.74, 0.66 }, 150, min(1, life), 0.4, 40); return FX.add({ life = life }) end          -- \229\135\161\228\186\186\230\178\146\230\156\137\229\133\137\230\159\177
    o = o or {}
    local c, kc = sty.c, sty.k
    return FX.add({ life = life, x = x, y = y, z = z, w1 = function(s, k, t)
        if o.follow then s.x, s.y, s.z = pos(o.follow) end
        local a = fade(s, 0.10, min(0.4, life * 0.5))
        local sx, sy = at(s.x, s.y, s.z, -8)
        local f = floor(t * 14) % 4
        local grow = min(1, t / 0.12)
        spr(T.pillar, sx, sy, w * 1.5 * grow, h, 0, c[1], c[2], c[3], a * 0.8, f, 1)
        spr(T.pillar, sx, sy, w * 0.6 * grow, h, 0, kc[1], kc[2], kc[3], a, (f + 2) % 4, 1)
        spr(T.glow, sx, sy - 6, w * 2.4, w * 1.2, 0, c[1], c[2], c[3], a * 0.8)
    end })
end
-- \232\173\183\231\189\169\239\188\140\232\183\159\232\145\151\228\186\186
function FX.dome(who, size, life, sty, kind)
    local c = sty.c
    return FX.add({ life = life, hit = 0, w1 = function(s, k, t)
        local x, y, z = pos(who)
        local a = fade(s, 0.18, 0.35)
        local sx, sy = at(x, y, z, 62)
        local pulse = 1 + sin(t * 3.2) * 0.02
        s.hit = max(0, s.hit - FX.dt * 3)
        spr(T.dome, sx, sy, size * pulse, size * pulse, 0, c[1], c[2], c[3], a * (0.85 + s.hit), kind or 0)
        spr(T.dome, sx, sy, size * pulse * 1.02, size * pulse * 1.02, t * 0.4, sty.k[1], sty.k[2], sty.k[3], a * (0.22 + s.hit), 1)
    end, g1 = function(s, k, t)
        local x, y, z = pos(who)
        flat(T.rings, x, y, z, size / 140, t * 0.5, c[1], c[2], c[3], fade(s, 0.18, 0.35) * 0.7, 0)
    end })
end
-- \232\186\171\228\184\138\229\134\146\231\154\132\230\176\163\231\132\176
function FX.aura(who, life, sty, o)
    if FX.low() then return FX.add({ life = life }) end
    o = o or {}
    local c, kc = sty.c, sty.k
    local h = o.h or 250
    return FX.add({ life = life, next = 0, w1 = function(s, k, t)
        local x, y, z = pos(who)
        local a = fade(s, 0.25, 0.4) * (o.a or 0.8) * min(1, 1.55 / (c[1] + c[2] + c[3]))
        local sx, sy = at(x, y, z, -12)
        -- \231\129\171\231\132\176\231\185\158\232\145\151\232\186\171\233\171\148\231\135\146\239\188\140\228\184\173\233\150\147\231\149\153\231\169\186\239\188\140\228\186\186\229\146\140\229\139\149\228\189\156\230\137\141\231\156\139\229\190\151\230\184\133
        cycle(T.auraring, sx, sy, h * 0.68, h * 1.05, 0, c[1], c[2], c[3], a, t * 26, 1)
        cycle(T.auraring, sx, sy, h * 0.58, h * 0.94, 0, kc[1], kc[2], kc[3], a * 0.28, t * 26 + 13, 1)
        if t > s.next then
            s.next = t + 0.09
            FX.p(col({ tex = T.bits, f = 57, x = x + rnd(-0.35, 0.35), y = y + rnd(-0.35, 0.35), z = z, up = rnd(0, 40), vz = rnd(120, 210), life = rnd(0.4, 0.8), s0 = rnd(8, 15), s1 = 3, w = 0.5, h = 1.6 }, c))
        end
    end, g1 = function(s, k, t)
        local x, y, z = pos(who)
        local a = fade(s, 0.25, 0.4) * (o.a or 0.8)
        flat(T.glow, x, y, z, 1.5, 0, c[1], c[2], c[3], a * 0.30)
    end })
end
-- \233\187\145\230\180\158
function FX.hole(x, y, z, rad, life, sty, up)
    local c, kc = sty.c, sty.k
    up = up or 70
    return FX.add({ life = life, x = x, y = y, z = z, w0 = function(s, k, t)
        local g = min(1, t / 0.35) * min(1, (s.life - t) / 0.18)
        local sx, sy = at(s.x, s.y, s.z, up)
        spr(T.dark, sx, sy, rad * 190 * g, rad * 130 * g, 0, 0, 0, 0, 0.8, 1)
        spr(T.dark, sx, sy, rad * 62 * g, rad * 62 * g, 0, 0, 0, 0, 1, 0)
    end, w1 = function(s, k, t)
        local g = min(1, t / 0.35) * min(1, (s.life - t) / 0.18)
        local sx, sy = at(s.x, s.y, s.z, up)
        local w = rad * 190 * g
        spr(T.swirl, sx, sy, w * 1.25, w * 0.62, 0, c[1], c[2], c[3], 0.32, 0)
        -- \229\144\184\231\169\141\231\155\164\239\188\154\229\163\147\230\137\129\229\134\141\232\189\137\239\188\140\231\156\139\232\145\151\229\131\143\229\130\190\230\150\156\231\154\132
        local rot = t * 3.1
        local cc, ss = cos(rot), sin(rot)
        local uv = T.swirl.uv[1]
        local tx = tex(T.swirl)
        for i = 1, 2 do
            local q, a = (i == 1 and w or w * 0.93) * 0.5, i == 1 and 1 or 0.7
            local col1 = i == 1 and c or kc
            local x1, y1, x2, y2 = (-cc + ss) * q, (-ss - cc) * q * 0.45, (cc + ss) * q, (ss - cc) * q * 0.45
            R:renderPoly(tx, sx + x1, sy + y1, sx + x2, sy + y2, sx - x1, sy - y1, sx - x2, sy - y2, col1[1], col1[2], col1[3], a, uv[1], uv[2], uv[3], uv[2], uv[3], uv[4], uv[1], uv[4])
        end
        spr(T.rings, sx, sy, rad * 68 * g, rad * 68 * g, 0, kc[1], kc[2], kc[3], 0.95, 0)
        spr(T.glow, sx, sy, w * 1.2, w * 0.8, 0, c[1], c[2], c[3], 0.35)
    end, g1 = function(s, k, t)
        flat(T.swirl, s.x, s.y, s.z, rad * 1.3, -t * 2.2, c[1], c[2], c[3], fade(s, 0.4, 0.2) * 0.55, 0)
    end })
end
-- \229\130\179\233\128\129\233\150\128
function FX.portal(x, y, z, size, life, sty, up)
    if FX.low() then for _ = 1, 4 do FX.mist(x + rnd(-0.4, 0.4), y + rnd(-0.4, 0.4), z, { 0.74, 0.70, 0.62 }, 110, 0.7, 0.45, 20) end return FX.add({ life = life }) end
    local c, kc = sty.c, sty.k
    up = up or 70
    FX.add({ life = life, w0 = function(s, k, t)
        local g = min(1, t / 0.18) * min(1, (s.life - t) / 0.18)
        local sx, sy = at(x, y, z, up)
        spr(T.dark, sx, sy, size * 0.62 * g, size * g, 0, 0, 0, 0, 0.85, 1)
    end, w1 = function(s, k, t)
        local g = min(1, t / 0.18) * min(1, (s.life - t) / 0.18)
        local sx, sy = at(x, y, z, up)
        local tx, uv = tex(T.swirl), T.swirl.uv[0]
        local cc, ss = cos(t * 5), sin(t * 5)
        for i = 1, 2 do
            local q = size * g * (i == 1 and 0.62 or 0.4)
            local w = i == 1 and c or kc
            local x1, y1, x2, y2 = (-cc + ss) * q * 0.6, (-ss - cc) * q, (cc + ss) * q * 0.6, (ss - cc) * q
            R:renderPoly(tx, sx + x1, sy + y1, sx + x2, sy + y2, sx - x1, sy - y1, sx - x2, sy - y2, w[1], w[2], w[3], 0.9, uv[1], uv[2], uv[3], uv[2], uv[3], uv[4], uv[1], uv[4])
        end
        spr(T.rings, sx, sy, size * 0.72 * g, size * 1.14 * g, 0, kc[1], kc[2], kc[3], 0.9, 2)
        spr(T.glow, sx, sy, size * 1.5, size * 1.9, 0, c[1], c[2], c[3], 0.5 * g)
    end })
    FX.bits(x, y, z, sty, { n = 14, sp = 3, vz = 120, g = 200, up = up, size = 17, life = 0.6 })
    FX.light(x, y, z, c, 5, 0.3)
end
-- \232\153\155\229\189\177\239\188\136\233\190\141\233\160\173 0\227\128\129\233\179\179\229\135\176 1\227\128\129\233\170\183\233\171\143 2\227\128\129\229\183\168\230\142\140 3\239\188\137
function FX.beast(f, sx, sy, size, rot, sty, a, flip)
    local c, kc = sty.c, sty.k
    spr(T.beast, sx, sy, size * (flip or 1), size, rot, c[1], c[2], c[3], a, f)
    spr(T.beast, sx, sy, size * (flip or 1), size, rot, kc[1], kc[2], kc[3], a * 0.9, f + 4)
    spr(T.glow, sx, sy, size * 1.5, size * 1.5, 0, c[1], c[2], c[3], a * 0.4)
end
-- \231\171\139\233\171\148\231\154\132\233\190\141\227\128\130P\239\188\154\233\190\141\233\160\173\232\181\176\233\129\142\231\154\132\231\149\171\233\157\162\229\157\144\230\168\153\239\188\140\233\160\173\229\156\168\231\172\172 1 \229\128\139\239\188\155S\239\188\154\232\186\171\229\173\144\229\164\167\231\180\132\229\164\154\231\178\151\239\188\155light\239\188\154\231\150\138\228\186\174\231\154\132\233\130\163\228\184\128\229\177\164\239\188\136\229\175\166\233\171\148\231\148\168\230\153\174\233\128\154\230\183\183\229\144\136\229\133\136\231\149\171\239\188\140\229\133\137\229\190\140\231\149\171\239\188\137
-- \232\186\171\229\173\144\230\140\137\232\181\176\233\129\142\231\154\132\232\183\175\231\173\137\232\183\157\230\142\146\233\150\139\239\188\140\230\137\128\228\187\165\229\191\171\230\133\162\227\128\129\229\185\128\230\149\184\233\131\189\228\184\141\229\189\177\233\159\191\233\149\183\231\159\173
local DG = {}
function FX.dragon(P, S, sty, a, t, light)
    local n0 = #P
    if n0 < 2 then return end
    local seg, gap, N = S * 0.85, S * 0.27, 15
    -- \230\178\191\232\145\151\232\181\176\233\129\142\231\154\132\232\183\175\230\175\143\233\154\148 gap \229\143\150\228\184\128\229\128\139\233\187\158
    local n, want, walked = 1, gap, 0
    DG[1] = { P[1][1], P[1][2] }
    for i = 2, n0 do
        local x0, y0, x1, y1 = P[i - 1][1], P[i - 1][2], P[i][1], P[i][2]
        local d = sqrt((x1 - x0) ^ 2 + (y1 - y0) ^ 2)
        while d > 0.01 and want <= walked + d and n < N do
            local k = (want - walked) / d
            n = n + 1; DG[n] = { x0 + (x1 - x0) * k, y0 + (y1 - y0) * k }
            want = want + gap
        end
        walked = walked + d
        if n >= N then break end
    end
    if n < 2 then return end
    local c, kc = sty.c, sty.k
    local r, g, b = 0.20 + c[1] * 0.80, 0.20 + c[2] * 0.80, 0.20 + c[3] * 0.80
    for i = n, 2, -1 do
        local x, y = DG[i][1], DG[i][2]
        local ang = atan2(DG[i - 1][2] - y, DG[i - 1][1] - x)
        local up = cos(ang) >= 0 and 1 or -1                       -- \232\131\140\233\176\173\228\184\128\231\155\180\230\156\157\228\184\138
        local w = seg * (1 - ((i - 1) / N) ^ 1.7 * 0.78)
        if not light then
            if i == 4 or i == 10 then                              -- \229\137\141\231\136\170\227\128\129\229\190\140\231\136\170\239\188\140\232\183\159\232\145\151\230\184\184\229\139\149\229\137\141\229\190\140\230\147\186
                local q = ang + sin(t * 7 + i) * 0.45 * up
                local cx, cy = x - sin(ang) * w * 0.42 * up, y + cos(ang) * w * 0.42 * up
                spr(T.dragonseg, cx - sin(q) * w * 0.34 * up, cy + cos(q) * w * 0.34 * up, w * 0.95, w * 0.95 * up, q, r, g, b, a, 1)
            end
            spr(T.dragonseg, x, y, w * 1.12, w * up, ang, r, g, b, a, 0)
        else
            spr(T.dragonseg, x, y, w * 1.12, w * up, ang, c[1], c[2], c[3], a * 0.32, 0)
            if i % 2 == 0 then spr(T.glow, x, y, w * 1.9, w * 1.9, 0, c[1], c[2], c[3], a * 0.20) end
        end
    end
    local ang = atan2(DG[1][2] - DG[2][2], DG[1][1] - DG[2][1])
    local right = cos(ang) >= 0
    local h, f = S * 2.27, floor(t * 5) % 2
    local x, y = DG[1][1] + cos(ang) * h * 0.26, DG[1][2] + sin(ang) * h * 0.26
    local rot = right and ang or ang + pi
    if not light then spr(T.dragon, x, y, h * (right and 1 or -1), h, rot, r, g, b, a, f)
    else
        spr(T.dragon, x, y, h * (right and 1 or -1), h, rot, c[1], c[2], c[3], a * 0.30, f)
        spr(T.glow, x, y, h * 0.95, h * 0.95, 0, c[1], c[2], c[3], a * 0.24)
        -- \231\156\188\231\157\155\232\163\161\231\154\132\229\133\137
        local ex, ey = (right and 0.016 or -0.016) * h, -0.056 * h
        local ca, sa = cos(rot), sin(rot)
        spr(T.flare, x + ex * ca - ey * sa, y + ex * sa + ey * ca, h * 0.20, h * 0.20, t * 2, kc[1], kc[2], kc[3], a * 0.9)
    end
end
-- \228\186\186\229\189\177\239\188\136\229\136\134\232\186\171\227\128\129\230\174\152\229\189\177\239\188\137
-- real\239\188\154\229\137\141\228\184\128\229\176\143\230\174\181\230\153\130\233\150\147\230\152\175\231\156\159\228\186\186\231\154\132\230\168\163\229\173\144\239\188\140\231\132\182\229\190\140\229\140\150\230\136\144\228\184\128\229\156\152\233\161\143\232\137\178\230\149\163\230\142\137
function FX.ghost(x, y, z, life, c, f, flip, a0, real)
    FX.add({ life = life, g0 = real and function(s, k) if k < 0.42 then FX.body(x, y, z) end end or nil, w1 = function(s, k)
        local sx, sy = at(x, y, z, -8)
        local v = real and (k < 0.42 and 0.38 or (1 - k) * 1.5) or 1 - k
        spr(T.human, sx, sy, 74 * (flip and -1 or 1), 148, 0, c[1], c[2], c[3], (a0 or 0.7) * v, f or 0, 1)
    end })
end
FX.setShadow(function(x, y, z) flat(T.glow, x, y, z, 0.52, 0, 0, 0, 0, 0.62) end)
-- \229\190\158\228\184\128\233\187\158\229\144\184\229\136\176\228\186\186\232\186\171\228\184\138\231\154\132\229\133\137\233\187\158\239\188\136\229\144\184\232\161\128\227\128\129\230\148\182\233\173\130\239\188\137
function FX.drain(x, y, z, who, sty, n)
    for i = 1, n or 6 do
        FX.p(col({ tex = T.bits, f = 56, x = x, y = y, z = z, x0 = x + rnd(-0.3, 0.3), y0 = y + rnd(-0.3, 0.3), home = who, up = rnd(30, 80), life = 0.35 + i * 0.07, s0 = 20, s1 = 12, fin = 0.2 }, sty.c))
    end
end
