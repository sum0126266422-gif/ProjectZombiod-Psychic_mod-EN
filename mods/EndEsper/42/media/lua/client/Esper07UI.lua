-- =====================================================================
--  \232\182\133\232\131\189\229\138\155 \194\183 \231\149\140\233\157\162\239\188\154\230\138\128\232\131\189\230\172\132\227\128\129\232\131\189\229\138\155\229\156\150\233\145\146\227\128\129\232\170\170\230\152\142\231\170\151\229\143\163\227\128\129\232\168\173\231\189\174
--  Project Zomboid B42 -- \229\150\174\230\169\159\227\128\129\232\129\175\230\169\159\233\131\189\232\131\189\231\148\168
-- =====================================================================
local ES = Esper
if not ES or not ES.powers or not ISPanel then return end
local FX, BY, SK = ES.fx, ES.byId, ES.skills
local S = FX.S
local floor, ceil, max, min, abs, sin = math.floor, math.ceil, math.max, math.min, math.abs, math.sin
local U = {}
ES.ui = U
local FS, FM, FL = UIFont.Small, UIFont.Medium, UIFont.Large
local function TM() return getTextManager() end
local C = { bg = { 0.055, 0.06, 0.08 }, card = { 0.105, 0.115, 0.145 }, hi = { 0.16, 0.175, 0.22 }, text = { 0.93, 0.94, 0.96 }, dim = { 0.60, 0.63, 0.70 }, line = { 1, 1, 1 }, gold = { 1, 0.82, 0.35 }, good = { 0.45, 0.88, 0.52 }, bad = { 1, 0.48, 0.42 } }
U.C = C
local function N(v) v = floor(v * 10 + 0.5) / 10; return tostring(v) end

-- ---------------- \231\149\171\229\173\151\227\128\129\231\149\171\229\156\150\230\168\153 ----------------
local cw = {}
local function charW(font, ch)
    local t = cw[font]
    if not t then t = {}; cw[font] = t end
    local w = t[ch]
    if not w then w = TM():MeasureStringX(font, ch .. ch .. ch) - TM():MeasureStringX(font, ch .. ch); t[ch] = w end      -- \229\150\174\231\141\168\233\135\143\228\184\128\229\128\139\229\173\151\230\156\131\229\129\143\231\170\132\239\188\140\231\148\168\228\184\137\229\128\139\230\184\155\229\133\169\229\128\139
    return w
end
-- \230\140\137\229\175\172\229\186\166\230\138\152\232\161\140\239\188\136\228\184\173\230\150\135\228\184\128\229\128\139\229\173\151\228\184\128\229\128\139\229\173\151\230\138\152\239\188\155\230\168\153\233\187\158\228\184\141\230\148\190\229\156\168\232\161\140\233\166\150\239\188\140\231\149\153\229\156\168\228\184\138\228\184\128\232\161\140\230\156\171\229\176\190\239\188\137
local TAIL = { ["\239\188\140"] = true, ["\227\128\130"] = true, ["\239\188\155"] = true, ["\239\188\154"] = true, ["\227\128\129"] = true, ["\239\188\137"] = true, ["\227\128\141"] = true, ["%"] = true, ["\239\188\159"] = true, ["\239\188\129"] = true, ["..."] = true, ["\227\128\139"] = true }
-- \230\143\155\232\161\140\239\188\154\230\149\184\229\173\151\227\128\129\232\139\177\230\150\135\228\184\141\230\139\134\233\150\139\239\188\136+16.5% \230\152\175\228\184\128\229\128\139\230\149\180\233\171\148\239\188\137\239\188\140\230\168\153\233\187\158\232\183\159\232\145\151\229\137\141\233\157\162\231\154\132\229\173\151\232\181\176\239\188\140\229\183\166\230\139\172\232\153\159\232\183\159\232\145\151\229\190\140\233\157\162\231\154\132\229\173\151\232\181\176
local HEAD = { ["\239\188\136"] = true, ["\227\128\140"] = true, ["\227\128\138"] = true, ["("] = true }
local GLUE = { ["."] = true, ["%"] = true, ["+"] = true, ["-"] = true, ["/"] = true, ["\195\151"] = true, ["\239\189\158"] = true }
local function isWord(ch) return GLUE[ch] or ch:find("^%w$") ~= nil end
function U.wrap(s, w, font)
    font = font or FS
    -- \229\133\136\229\136\135\230\136\144\228\184\141\232\131\189\229\134\141\230\139\134\231\154\132\229\176\143\230\174\181
    local un, uw, n = {}, {}, 0
    local pre, preW, inWord = "", 0, false
    for i = 1, #s do
        local ch = s:sub(i, i)
        if ch == "\n" then
            if pre ~= "" then n = n + 1; un[n], uw[n] = pre, preW; pre, preW = "", 0 end
            n = n + 1; un[n], uw[n] = "\n", 0; inWord = false
        else
            local c = charW(font, ch)
            if TAIL[ch] and n > 0 and pre == "" and un[n] ~= "\n" and un[n] ~= " " then un[n], uw[n] = un[n] .. ch, uw[n] + c; inWord = false
            elseif HEAD[ch] then pre, preW = pre .. ch, preW + c; inWord = false
            elseif inWord and pre == "" and isWord(ch) and uw[n] + c <= w then un[n], uw[n] = un[n] .. ch, uw[n] + c
            else n = n + 1; un[n], uw[n] = pre .. ch, preW + c; pre, preW = "", 0; inWord = isWord(ch) end
        end
    end
    if pre ~= "" then n = n + 1; un[n], uw[n] = pre, preW end
    local out, line, x = {}, "", 0
    for i = 1, n do
        if un[i] == "\n" then out[#out + 1] = line; line, x = "", 0
        else
            if x + uw[i] > w and line ~= "" then out[#out + 1] = line; line, x = "", 0 end
            if not (un[i] == " " and line == "" and #out > 0) then line, x = line .. un[i], x + uw[i] end
        end
    end
    if line ~= "" or #out == 0 then out[#out + 1] = line end
    return out
end
function U.split(s) return U.wrap(s, 99999) end          -- \230\140\137\230\143\155\232\161\140\229\136\135\230\136\144\228\184\128\232\161\140\228\184\128\232\161\140
function U.width(s, font) return TM():MeasureStringX(font or FS, s) end
function U.height(font) return TM():getFontHeight(font or FS) end
-- \229\190\158\229\156\150\230\168\153\232\161\168\232\163\161\231\149\171\231\172\172 i \229\128\139\239\188\136\229\144\141\229\173\151\230\136\150\231\183\168\232\153\159\239\188\137
-- \229\156\150\230\168\153\230\152\175\229\131\143\231\180\160\231\149\171\239\188\140\230\156\137 64 \229\146\140 32 \229\133\169\229\165\151\239\188\140\230\140\137\230\160\188\229\173\144\229\164\167\229\176\143\230\140\145\228\184\128\229\165\151\229\142\159\230\168\163\231\149\171\239\188\140\228\184\141\231\184\174\230\148\190\229\176\177\228\184\141\230\156\131\231\179\138
function U.glyph(el, g, x, y, size, c, a)
    local big = size >= 50
    local t = FX.tex(big and FX.T.glyph or FX.T.glyph32)
    if not t or not t:isReady() then return end
    local q = big and 64 or 32
    local i = type(g) == "number" and g or FX.Glyph[g] or 0
    local d = size < 26 and size or q
    el:drawSubTexture(t, (i % 8) * q, floor(i / 8) * q, q, q, floor(x + (size - d) / 2), floor(y + (size - d) / 2), d, d, a or 1, c[1], c[2], c[3])
end
-- \231\173\137\231\180\154\229\190\189\231\171\160\239\188\136F E D C B A S \233\157\158\229\135\161 \229\130\179\232\170\170 \231\165\158 \231\179\187\231\181\177\239\188\14064 \229\131\143\231\180\160\239\188\137
function U.badgeIcon(el, t, x, y, a)
    local q = FX.tex(FX.T.rank)
    if q and q:isReady() then el:drawSubTexture(q, (t - 1) * 64, 0, 64, 64, floor(x), floor(y), 64, 64, a or 1, 1, 1, 1) end
end
-- \229\150\174\231\141\168\228\184\128\229\128\139\229\156\150\230\168\153\231\154\132\232\178\188\229\156\150\239\188\136\231\181\166\229\191\171\230\141\183\230\172\132\231\148\168\239\188\137
local gt = {}
function U.glyphFn(g) return function() return U.glyphTex(g) end end      -- \231\181\166\229\191\171\230\141\183\230\172\132\239\188\154\230\175\143\230\172\161\231\148\168\231\154\132\230\153\130\229\128\153\229\134\141\229\143\150
function U.glyphTex(g)
    local i = type(g) == "number" and g or FX.Glyph[g] or 0
    if gt[i] == nil then
        local t = FX.tex(FX.T.glyph)
        -- \229\156\150\233\130\132\230\178\146\232\174\128\229\174\140\230\153\130\228\184\141\232\131\189\229\136\135\239\188\154\233\129\138\230\136\178\230\156\131\230\138\138\230\149\180\229\188\181\229\156\150\231\149\182\230\136\144\233\130\163\228\184\128\229\176\143\230\160\188\239\188\140\230\137\128\230\156\137\229\156\150\230\168\153\233\131\189\229\163\158\230\142\137
        if not t or not t:isReady() or t:getWidth() < 512 then return nil end                -- 8 \229\136\151 16 \232\161\140
        local c = t:getWidth() / 8
        gt[i] = t:split((i % 8) * c, floor(i / 8) * c, c, c)
    end
    return gt[i]
end
local function mixc(a, b, k) return { a[1] + (b[1] - a[1]) * k, a[2] + (b[2] - a[2]) * k, a[3] + (b[3] - a[3]) * k } end
-- \230\138\128\232\131\189\229\156\150\230\168\153\239\188\154\230\183\177\232\137\178\229\186\149 + \229\133\131\231\180\160\232\137\178\233\130\138\230\161\134 + \231\153\188\229\133\137\231\154\132\229\156\150\230\161\136\227\128\130o\239\188\154dim \232\174\138\231\129\176, cool 0\239\189\1581 \229\134\183\229\141\187\233\129\174\231\189\169, sec \229\137\169\233\164\152\231\167\146, hot \231\153\188\228\186\174, key \230\140\137\233\141\181
function U.skillBox(el, x, y, q, sty, g, o)
    o = o or {}
    local c, k = sty.c, sty.k
    local a = o.dim and 0.35 or 1
    el:drawRect(x, y, q, q, 0.94, 0.045 + c[1] * 0.10, 0.05 + c[2] * 0.10, 0.07 + c[3] * 0.10)
    local glow = FX.tex(FX.T.glow)
    if glow then el:drawTextureScaled(glow, x - q * 0.12, y - q * 0.12, q * 1.24, q * 1.24, (o.hot or 0.42) * a, c[1], c[2], c[3]) end
    U.glyph(el, g, x + q * 0.13, y + q * 0.13, q * 0.74, mixc(c, k, 0.55), a)
    if o.cool and o.cool > 0 then
        local h = floor(q * o.cool)
        el:drawRect(x, y + q - h, q, h, 0.72, 0, 0, 0)
        if o.sec then
            local s = o.sec >= 9.95 and tostring(ceil(o.sec)) or N(o.sec)
            el:drawTextCentre(s, x + q / 2 + 1, y + (q - U.height(FM)) / 2 + 1, 0, 0, 0, 0.9, FM); el:drawTextCentre(s, x + q / 2, y + (q - U.height(FM)) / 2, 1, 1, 1, 1, FM)
        end
    end
    local b = o.dim and 0.35 or 0.9
    el:drawRectBorder(x, y, q, q, b, c[1], c[2], c[3])
    if o.key then
        local w = U.width(o.key, FS) + 6
        el:drawRect(x + q - w - 1, y + q - U.height(FS) - 1, w, U.height(FS), 0.78, 0, 0, 0)
        el:drawText(o.key, x + q - w + 2, y + q - U.height(FS) - 1, 1, 0.95, 0.75, 1, FS)
    end
end
local function rect(el, x, y, w, h, c, a) el:drawRect(x, y, w, h, a or 1, c[1], c[2], c[3]) end
local function text(el, s, x, y, c, font, a) el:drawText(s, x, y, c[1], c[2], c[3], a or 1, font or FS) end
U.rect, U.text = rect, text
-- \231\173\137\231\180\154\229\190\189\231\171\160
function U.badge(el, x, y, t, sub, font)
    local c, s = ES.Tiers[t].c, ES.rankShort(t, sub)
    local w, h = U.width(s, font or FS) + 14, U.height(font or FS) + 4
    el:drawRect(x, y, w, h, 0.9, c[1] * 0.28, c[2] * 0.28, c[3] * 0.28); el:drawRectBorder(x, y, w, h, 0.95, c[1], c[2], c[3])
    text(el, s, x + 7, y + 2, c, font or FS)
    return w, h
end

-- ---------------- \228\184\128\230\142\146\229\143\175\228\187\165\233\187\158\231\154\132\230\168\153\231\177\164 ----------------
EsperTabs = ISPanel:derive("EsperTabs")
-- list\239\188\154{ { text, color, tip } }\239\188\155pick(i)
function EsperTabs:new(x, y, w, h, list, sel, owner, pick)
    local o = ISPanel.new(self, x, y, w, h)
    o.list, o.sel, o.owner, o.pick = list, sel, owner, pick
    o.background = false
    return o
end
-- \230\175\143\230\160\188\229\190\158\229\147\170\232\163\161\233\150\139\229\167\139\227\128\130\230\175\143\230\160\188\229\190\140\233\157\162\231\149\153 3 \229\131\143\231\180\160\231\184\171\239\188\140\230\156\128\229\190\140\228\184\128\230\160\188\228\184\141\231\149\153\227\128\130\229\185\179\230\153\130\230\175\143\230\160\188\228\184\128\230\168\163\229\175\172\239\188\155\230\156\137\231\154\132\229\173\151\230\148\190\228\184\141\228\184\139\230\153\130\239\188\140\230\140\137\229\173\151\231\154\132\233\149\183\231\159\173\229\136\134\229\175\172\231\170\132
function EsperTabs:edges()
    local n, e = #self.list, { 0 }
    local w, tw, sum, tight = (self.width + 3) / n, {}, 0, false
    for i = 1, n do tw[i] = U.width(self.list[i].text, FS); sum = sum + tw[i]; if tw[i] + 4 > w - 3 then tight = true end end
    local pad = (self.width + 3 - sum) / n
    for i = 1, n do e[i + 1] = e[i] + (tight and pad > 4 and tw[i] + pad or w) end
    return e
end
function EsperTabs:at(x) local e = self:edges(); for i = 1, #self.list do if x >= e[i] and x < e[i + 1] then return i end end return 0 end
function EsperTabs:prerender()
    local n, e = #self.list, self:edges()
    local mx = self:isMouseOver() and self:at(self:getMouseX()) or 0
    for i = 1, n do
        local q = self.list[i]
        local c = q.color or C.gold
        local x = floor(e[i])
        local cwid = floor(e[i + 1]) - x - 3
        local on = i == self.sel
        self:drawRect(x, 0, cwid, self.height, 0.95, on and c[1] * 0.34 or 0.10, on and c[2] * 0.34 or 0.11, on and c[3] * 0.34 or 0.14)
        if i == mx and not on then self:drawRect(x, 0, cwid, self.height, 0.10, 1, 1, 1) end
        self:drawRectBorder(x, 0, cwid, self.height, on and 0.95 or 0.25, c[1], c[2], c[3])
        local t = q.text
        self:drawTextCentre(t, x + cwid / 2, (self.height - U.height(FS)) / 2, on and 1 or c[1] * 0.85, on and 1 or c[2] * 0.85, on and 1 or c[3] * 0.85, 1, FS)
    end
end
function EsperTabs:onMouseDown(x, y)
    local i = self:at(x)
    if self.list[i] and i ~= self.sel then self.sel = i; FX.sound("pick"); self.pick(self.owner, i) end
    return true
end

-- ---------------- \230\153\174\233\128\154\230\140\137\233\136\149 ----------------
function U.button(owner, x, y, w, h, s, fn, c)
    local b = ISButton:new(x, y, w, h, s, owner, fn)
    b:initialise(); b:instantiate()
    c = c or { 0.32, 0.36, 0.46 }
    b.backgroundColor = { r = c[1] * 0.55, g = c[2] * 0.55, b = c[3] * 0.55, a = 1 }
    b.backgroundColorMouseOver = { r = c[1] * 0.8, g = c[2] * 0.8, b = c[3] * 0.8, a = 1 }
    b.borderColor = { r = c[1], g = c[2], b = c[3], a = 0.8 }
    b.textColor = { r = 1, g = 1, b = 1, a = 1 }
    owner:addChild(b)
    return b
end

-- =====================================================================
-- \232\131\189\229\138\155\232\169\179\230\131\133\239\188\136\229\143\175\228\187\165\230\187\190\229\139\149\239\188\137
-- =====================================================================
EsperDetail = ISPanel:derive("EsperDetail")
function EsperDetail:new(x, y, w, h)
    local o = ISPanel.new(self, x, y, w, h)
    o.background = false
    o.scroll, o.full = 0, 0
    return o
end
function EsperDetail:set(a, sub, note)
    if a ~= self.a then self.scroll = 0 end
    self.a, self.sub, self.note = a, sub, note
    self.rows = nil
end
-- \231\174\151\229\165\189\230\175\143\228\184\128\229\161\138\230\148\190\229\147\170
function EsperDetail:layout()
    local a, sub = self.a, self.sub
    local w = self.width - 14
    local rows, y = {}, 0
    local hs, hm, hl = U.height(FS), U.height(FM), U.height(FL)
    local intro = U.wrap(a.intro or "", w - 92, FS)
    rows[1] = { k = "head", y = y, h = max(84, hl + hs + 14 + #intro * hs + 12), intro = intro }
    y = y + rows[1].h + 6
    local na, np = ES.slots(a.t, sub)
    local ds = ES.describe(a, sub)
    local last = nil
    for _, d in ipairs(ds) do
        if d.kind ~= last then
            last = d.kind
            local s
            if a.t == ES.SYS then s = d.kind == "act" and _L("\228\184\187\229\139\149\230\138\128\232\131\189\239\188\136\229\133\171\230\160\188\239\188\140\232\131\189\230\143\155\230\136\144\228\187\187\228\189\149\228\184\128\229\128\139\232\131\189\229\138\155\231\154\132\228\184\187\229\139\149\239\188\137", 3403) or _L("BUG \233\150\139\233\151\156\239\188\136\229\156\168\232\135\170\229\183\177\231\154\132\232\131\189\229\138\155\233\160\129\233\157\162\233\154\168\230\153\130\233\150\139\233\151\156\239\188\137", 3404)
            else s = (d.kind == "act" and _L("\228\184\187\229\139\149\230\138\128\232\131\189 ", 3405) .. min(na, #a.act) .. _L(" \229\128\139", 910) or _L("\232\162\171\229\139\149\230\138\128\232\131\189 ", 3406) .. min(np, #a.pas) .. _L(" \229\128\139", 910)) end
            rows[#rows + 1] = { k = "title", y = y, h = hm + 8, s = s, c = d.kind == "act" and C.gold or C.good }
            y = y + hm + 8
        end
        local t = U.wrap(d.text, w - 72, FS)
        local h = max(56, hm + 8 + #t * hs + 10)
        rows[#rows + 1] = { k = "card", y = y, h = h, d = d, t = t }
        y = y + h + 6
    end
    if self.note then local t = U.wrap(self.note, w - 8, FS); rows[#rows + 1] = { k = "note", y = y, h = #t * hs + 8, t = t }; y = y + #t * hs + 8 end
    self.rows, self.full = rows, y
end
function EsperDetail:prerender()
    self:drawRect(0, 0, self.width, self.height, 0.92, C.bg[1], C.bg[2], C.bg[3])
    self:drawRectBorder(0, 0, self.width, self.height, 0.22, 1, 1, 1)
    local a = self.a
    if not a then self:drawTextCentre(_L("\229\183\166\233\130\138\233\129\184\228\184\128\229\128\139\232\131\189\229\138\155\239\188\140\233\128\153\232\163\161\230\156\131\233\161\175\231\164\186\229\174\131\231\154\132\228\187\139\231\180\185", 3407), self.width / 2, self.height / 2 - 10, C.dim[1], C.dim[2], C.dim[3], 1, FS); return end
    if not self.rows then self:layout() end
    local lim = max(0, self.full - self.height + 12)
    if self.scroll > lim then self.scroll = lim end
    local hs, hm, hl = U.height(FS), U.height(FM), U.height(FL)
    local w = self.width - 14
    self:setStencilRect(1, 1, self.width - 2, self.height - 2)
    for _, r in ipairs(self.rows) do
        local y = r.y - self.scroll + 6
        if y < self.height and y + r.h > 0 then
            if r.k == "head" then
                U.skillBox(self, 8, y, 72, S[a.sty] or S.force, a.g, { hot = 0.55 + 0.12 * sin(getTimestampMs() % 100000 / 500) })
                local bw = U.badge(self, 92, y + 2, a.t, self.sub, FM)
                text(self, a.name, 92 + bw + 10, y + 2, ES.Tiers[a.t].c, FL)
                text(self, a.cls .. _L("\231\179\187", 3408), 92 + bw + 22 + U.width(a.name, FL), y + 2 + hl - hs - 2, C.dim)
                for i, s in ipairs(r.intro) do text(self, s, 92, y + hl + 10 + (i - 1) * hs, C.dim) end
            elseif r.k == "title" then
                text(self, r.s, 8, y + 4, r.c, FM)
            elseif r.k == "card" then
                local d = r.d
                rect(self, 6, y, w - 4, r.h, C.card, d.lock and 0.5 or 0.95)
                U.skillBox(self, 12, y + 7, 42, S[d.sty] or S.force, d.g, { dim = d.lock })
                local c = d.lock and C.dim or C.text
                text(self, d.name, 64, y + 6, c, FM)
                if d.kind == "act" then
                    local s = d.lock and ES.rankShort(a.t, 3) .. _L(" \232\167\163\233\142\150", 3409) or _L("\229\134\183\229\141\187 ", 3410) .. N(d.cd) .. _L(" \231\167\146", 2757)
                    text(self, s, w - U.width(s, FS) - 6, y + 8, d.lock and C.bad or C.gold)
                end
                for i, s in ipairs(r.t) do text(self, s, 64, y + hm + 10 + (i - 1) * hs, d.lock and C.dim or { 0.80, 0.83, 0.88 }) end
            elseif r.k == "note" then for i, s in ipairs(r.t) do text(self, s, 10, y + 4 + (i - 1) * hs, C.dim) end end
        end
    end
    self:clearStencilRect()
    if lim > 0 then
        local h = max(24, self.height * self.height / self.full)
        self:drawRect(self.width - 6, 2, 4, self.height - 4, 0.25, 1, 1, 1); self:drawRect(self.width - 6, 2 + (self.height - 4 - h) * self.scroll / lim, 4, h, 0.7, 1, 1, 1)
    end
end
function EsperDetail:onMouseWheel(d) self.scroll = max(0, self.scroll + d * 48); return true end

-- =====================================================================
-- \232\131\189\229\138\155\229\156\150\233\145\146\239\188\154\231\173\137\231\180\154 | \229\136\151\232\161\168 | \232\169\179\230\131\133\227\128\130o.pick(a, sub) \230\156\137\231\154\132\232\169\177\228\184\139\233\157\162\229\164\154\228\184\128\230\142\146\230\140\137\233\136\149
-- =====================================================================
EsperCodex = ISPanel:derive("EsperCodex")
function EsperCodex:new(x, y, w, h, o)
    local p = ISPanel.new(self, x, y, w, h)
    p.background = false
    p.o = o or {}
    p.tier, p.sub, p.cls = 1, 2, 0
    return p
end
local function drawPower(self, y, item, alt)
    local a = item.item
    local h = self.itemheight
    if y + self:getYScroll() + h < 0 or y + self:getYScroll() > self.height then return y + h end
    if self.selected == item.index then self:drawRect(0, y, self.width, h - 1, 0.55, 0.22, 0.26, 0.36) elseif self.mouseoverselected == item.index then self:drawRect(0, y, self.width, h - 1, 0.25, 0.4, 0.45, 0.6) end
    self:drawRectBorder(0, y, self.width, h - 1, 0.10, 1, 1, 1)
    U.skillBox(self, 5, y + 4, h - 9, S[a.sty] or S.force, a.g)
    local x = h + 4
    text(self, a.name, x, y + 4, ES.Tiers[a.t].c, FM)
    local s = a.act[1] and a.act[1].name .. (a.act[2] and _L("\227\128\129", 70) .. a.act[2].name or "") .. (a.act[3] and (EndLang.en and "..." or "......") or "") or a.pas[1] and ES.statText(a.pas[1].s, 1) or ""
    local w = self.width - x - 16
    if U.width(s) > w then while #s > 1 and U.width(s .. "...") > w do s = s:sub(1, #s - 1) end; s = s .. "..." end
    text(self, s, x, y + 6 + U.height(FM), C.dim)
    -- \231\179\187\229\136\165\229\175\171\229\156\168\229\143\179\228\184\138\232\167\146\239\188\155\229\144\141\229\173\151\229\164\170\233\149\183\239\188\136\232\139\177\230\150\135\239\188\137\229\176\177\229\175\171\229\136\176\231\172\172\228\186\140\232\161\140\239\188\140\229\134\141\230\148\190\228\184\141\228\184\139\229\176\177\228\184\141\229\175\171
    local k = a.cls
    local kx = self.width - U.width(k) - 16
    if x + U.width(a.name, FM) + 6 <= kx then text(self, k, kx, y + 6, C.dim) elseif x + U.width(s) + 10 <= kx then text(self, k, kx, y + 6 + U.height(FM), C.dim) end
    return y + h
end
function EsperCodex:createChildren()
    ISPanel.createChildren(self)
    local w, h = self.width, self.height
    local tabs = {}
    for i, t in ipairs(ES.Tiers) do tabs[i] = { text = ES.tierTab(i), color = t.c } end
    local th = U.height(FS) + 12
    self.tabs = EsperTabs:new(0, 0, w, th, tabs, self.tier, self, EsperCodex.onTier)
    self.tabs:initialise(); self:addChild(self.tabs)
    local lw = floor(min(360, w * 0.36))
    local y = th + 8
    local eh = U.height(FS) + 8
    self.search = ISTextEntryBox:new("", 0, y, floor(lw * 0.52), eh)
    self.search:initialise(); self.search:instantiate()
    self.search:setTooltip(_L("\230\140\137\229\144\141\229\173\151\227\128\129\230\138\128\232\131\189\227\128\129\230\149\136\230\158\156\230\144\156\231\180\162\239\188\140\230\137\128\230\156\137\231\173\137\231\180\154\228\184\128\232\181\183\230\137\190", 3411))
    self:addChild(self.search)
    self.combo = ISComboBox:new(floor(lw * 0.52) + 6, y, lw - floor(lw * 0.52) - 6, eh, self, EsperCodex.onClass)
    self.combo:initialise(); self.combo:addOption(_L("\229\133\168\233\131\168\231\179\187\229\136\165", 3412))
    for _, k in ipairs(ES.Classes) do self.combo:addOption(k .. _L("\231\179\187", 3408)) end
    self:addChild(self.combo)
    y = y + eh + 6
    local foot = self.o.pick and U.height(FM) + 24 or 0
    self.list = ISScrollingListBox:new(0, y, lw, h - y - foot)
    self.list:initialise(); self.list:instantiate()
    self.list.itemheight = U.height(FM) + U.height(FS) + 14
    self.list.drawBorder = true
    self.list.backgroundColor = { r = C.bg[1], g = C.bg[2], b = C.bg[3], a = 0.92 }
    self.list.doDrawItem = drawPower
    self.list:setOnMouseDownFunction(self, EsperCodex.onItem)
    if self.o.pick then self.list:setOnMouseDoubleClick(self, EsperCodex.onPick) end
    self:addChild(self.list)
    local dx = lw + 8
    self.subs = EsperTabs:new(dx, th + 8, floor(min(300, w - dx)), eh, { { text = "-" }, { text = "" }, { text = "+" } }, self.sub, self, EsperCodex.onSub)
    self.subs:initialise(); self:addChild(self.subs)
    self.detail = EsperDetail:new(dx, y, w - dx, h - y - foot)
    self.detail:initialise(); self:addChild(self.detail)
    if self.o.pick then
        local by, bh = h - foot + 10, U.height(FM) + 12
        self.pickBtn = U.button(self, dx, by, floor((w - dx) * 0.5), bh, self.o.pickText or _L("\229\176\177\233\129\184\229\174\131", 3413), EsperCodex.onPick, { 0.35, 0.75, 0.45 })
        self.rollBtn = U.button(self, 0, by, floor(lw * 0.56), bh, _L("\233\154\168\230\169\159\232\166\186\233\134\146", 3414), EsperCodex.onRoll, { 0.75, 0.55, 0.95 })
        self.noneBtn = U.button(self, floor(lw * 0.56) + 6, by, lw - floor(lw * 0.56) - 6, bh, _L("\230\153\174\233\128\154\228\186\186", 3415), EsperCodex.onNone, { 0.5, 0.5, 0.55 })
    end
    self:fill()
end
function EsperCodex:fill(keep)
    local q = self.search and self.search:getInternalText() or ""
    self.lastQ = q
    local l = self.list
    l:clear()
    for _, a in ipairs(ES.powers) do
        local ok = self.cls == 0 or a.cls == ES.Classes[self.cls]
        if q ~= "" then
            local s = a.name .. a.cls .. (a.intro or "")
            for _, k in ipairs(a.act) do s = s .. k.name end
            for _, k in ipairs(a.pas) do s = s .. k.name .. ES.statText(k.s, 1) end
            ok = ok and s:lower():find(q:lower(), 1, true) ~= nil
        else ok = ok and a.t == self.tier end
        if ok then l:addItem(a.name, a) end
    end
    l.selected = 1
    if keep then for i, it in ipairs(l.items) do if it.item == keep then l.selected = i; l:ensureVisible(i) end end end
    self:onItem(l.items[l.selected] and l.items[l.selected].item)
end
function EsperCodex:prerender()
    if self.search and self.search:getInternalText() ~= self.lastQ then self:fill() end
end
function EsperCodex:onTier(i) self.tier = i; if self.search:getInternalText() ~= "" then self.search:setText("") end; self:fill() end
-- \229\156\150\233\145\146\232\163\161\231\156\139 B \231\180\154\228\187\165\228\184\138\239\188\154\230\179\168\230\152\142\229\190\158\229\147\170\232\163\161\228\190\134
function EsperCodex:noteOf(a)
    if self.o.pick or not a or a.t <= ES.FreeMax then return nil end
    if a.t == ES.SYS then return _L("\231\179\187\231\181\177\231\180\154\231\154\132\232\131\189\229\138\155\229\143\170\232\131\189\229\190\158\228\191\174\230\148\185\229\153\168\231\141\178\229\190\151\239\188\140\232\166\186\233\134\146\229\141\183\232\187\184\228\185\159\230\138\189\228\184\141\229\136\176\227\128\130", 3416) end
    return _L("B \231\180\154\228\187\165\228\184\138\229\143\170\232\131\189\233\157\160\228\191\174\230\148\185\229\153\168\239\188\154\231\155\180\230\142\165\230\140\145\239\188\140\230\136\150\232\128\133\230\139\191", 3417) .. ES.Tiers[a.t].name .. _L("\232\166\186\233\134\146\229\141\183\232\187\184\228\190\134\230\138\189\227\128\130\230\150\176\229\187\186\232\167\146\232\137\178\229\146\140\233\135\142\229\164\150\231\154\132\232\166\186\233\134\146\229\141\183\232\187\184\233\131\189\228\184\141\230\156\131\231\181\166\227\128\130", 3418)
end
function EsperCodex:onSub(i) self.sub = i; if self.a then self.detail:set(self.a, i, self:noteOf(self.a)) end end
function EsperCodex:onClass(box) self.cls = box.selected - 1; self:fill() end
function EsperCodex:onItem(a)
    self.a = a
    self.detail:set(a, self.sub, self:noteOf(a))
    if a then for i = 1, 3 do self.subs.list[i].text = ES.rankShort(a.t, i); self.subs.list[i].color = ES.Tiers[a.t].c end end
end
function EsperCodex:show(a, sub)
    self.tier, self.sub, self.cls = a.t, sub or 2, 0
    self.tabs.sel, self.subs.sel, self.combo.selected = a.t, self.sub, 1
    self.search:setText("")
    self:fill(a)
end
function EsperCodex:onPick() if self.a and self.o.pick then self.o.pick(self.o.owner, self.a, self.sub) end end
function EsperCodex:onNone() if self.o.pick then self.o.pick(self.o.owner, nil) end end
-- \233\154\168\230\169\159\232\166\186\233\134\146\239\188\154\232\182\138\233\171\152\231\180\154\232\182\138\233\155\163\230\138\189\229\136\176\227\128\130\229\185\179\230\153\130\229\143\170\230\156\131\230\138\189\229\136\176 C \231\180\154\231\130\186\230\173\162\239\188\140B \231\180\154\228\187\165\228\184\138\229\143\170\232\131\189\233\157\160\228\191\174\230\148\185\229\153\168
ES.FreeMax = 4
local ODDS = { 24, 21, 17, 13, 10, 7, 4.5, 3.2, 2.2, 1.4, 0.6 }
function ES.roll(top)
    top = top or ES.FreeMax
    local all = 0
    for i = 1, top do all = all + ODDS[i] end
    local r, t = ZombRandFloat(0, all), top
    for i = 1, top do if r < ODDS[i] then t = i; break end; r = r - ODDS[i] end
    local l = ES.byTier(t)
    return l[ZombRand(#l) + 1], ZombRand(3) + 1
end
function EsperCodex:onRoll()
    local a, sub = ES.roll(ES.SYS)
    self:show(a, sub)
    getSoundManager():playUISound(a.t >= 6 and "Esper_rankup" or "Esper_dice")
end

-- =====================================================================
-- \230\138\128\232\131\189\230\172\132
-- =====================================================================
EsperBar = ISPanel:derive("EsperBar")
local Q, GAP = 48, 7
function EsperBar:new()
    local g = ES.conf()
    local sw, sh = getCore():getScreenWidth(), getCore():getScreenHeight()
    local n = ES.pages() * 4
    local w = 62 + n * (Q + GAP) + (n > 4 and 10 or 0)
    local o = ISPanel.new(self, 0, 0, w, Q + 8)
    o.n = n
    o.background = false
    o:setX(max(0, min(sw - 60, g.barX or floor(sw / 2 - w / 2)))); o:setY(max(30, min(sh - Q - 8, g.barY or sh - 74 - Q - 26)))
    o.flash = {}
    return o
end
function EsperBar:slotX(i) return 62 + (i - 1) * (Q + GAP) + (i > 4 and 10 or 0) end
function EsperBar:at(x, y)
    if y < 0 or y > Q + 8 then return nil end
    if x >= 0 and x < 56 then return 0 end
    for i = 1, self.n do local sx = self:slotX(i); if x >= sx and x < sx + Q then return i end end
end
local function tipBox(el, x, bottom, w, title, right, lines, c)
    local hs, hm = U.height(FS), U.height(FM)
    local h = hm + 12 + #lines * hs + 8
    local ax = el:getAbsoluteX() + x
    if ax + w > getCore():getScreenWidth() - 6 then x = x - (ax + w - getCore():getScreenWidth() + 6) end
    local y = bottom - h
    el:drawRect(x, y, w, h, 0.95, 0.05, 0.055, 0.075); el:drawRectBorder(x, y, w, h, 0.9, c[1], c[2], c[3])
    text(el, title, x + 10, y + 6, c, FM)
    if right then text(el, right, x + w - U.width(right) - 10, y + 8, C.gold) end
    for i, s in ipairs(lines) do text(el, s, x + 10, y + hm + 12 + (i - 1) * hs, C.text) end
end
U.tipBox = tipBox
function EsperBar:prerender()
    local a, sub, d = ES.power()
    if not a then return end
    local t = ES.clock()
    local tier = ES.Tiers[a.t]
    local sty = S[a.sty] or S.force
    -- \229\190\189\231\171\160\239\188\154\229\156\150\230\168\153\227\128\129\231\173\137\231\180\154\227\128\129\229\141\135\231\180\154\233\128\178\229\186\166
    U.skillBox(self, 2, 0, Q, sty, a.g, { hot = 0.5 })
    local s = ES.rankShort(a.t, sub)
    self:drawRect(2, Q - U.height(FS) - 1, Q, U.height(FS) + 1, 0.72, 0, 0, 0); self:drawTextCentre(s, 2 + Q / 2, Q - U.height(FS) - 1, tier.c[1], tier.c[2], tier.c[3], 1, FS)
    local need = ES.needXp(a.t, sub)
    if need and ES.conf().growth then self:drawRect(2, Q + 2, Q, 4, 0.8, 0, 0, 0); self:drawRect(2, Q + 2, Q * min(1, (d.xp or 0) / need), 4, 1, tier.c[1], tier.c[2], tier.c[3]) end
    local over = self:isMouseOver() and self:at(self:getMouseX(), self:getMouseY())
    if self.n > 4 then                                   -- \231\143\190\229\156\168\230\152\175\229\147\170\228\184\128\233\160\129\239\188\154\233\130\163\229\155\155\230\160\188\228\184\139\233\157\162\228\184\128\233\129\147\228\186\174\231\183\154
        local x = self:slotX(ES.page * 4 + 1)
        self:drawRect(x, Q + 2, 4 * (Q + GAP) - GAP, 3, 0.95, tier.c[1], tier.c[2], tier.c[3])
    end
    local hn, hc, hfull
    if ES.holding then hn, hc, hfull = ES.holding() end
    for i = 1, self.n do
        local k = ES.slotSkill(i, a, sub, d)
        local x = self:slotX(i)
        if k then
            local left, dur = ES.coolLeft(k.id)
            if left > 0 then self.flash[i] = true elseif self.flash[i] == true then self.flash[i] = t end       -- \229\137\155\232\189\137\229\165\189\239\188\154\233\150\131\228\184\128\228\184\139
            local f = type(self.flash[i]) == "number" and max(0, 1 - (t - self.flash[i]) * 2.5) or 0
            U.skillBox(self, x, 0, Q, S[k.sty] or S.force, k.g, { cool = left / dur, sec = left > 0 and left or nil, key = self.n == 4 and ES.keyName(i) or floor((i - 1) / 4) == ES.page and ES.keyName((i - 1) % 4 + 1) or nil, hot = 0.42 + f * 0.6 })
            if self.n > 4 and floor((i - 1) / 4) ~= ES.page then self:drawRect(x, 0, Q, Q, 0.42, 0, 0, 0) end
            if ES.isOn(k) then local g = 0.55 + 0.45 * sin(getTimestampMs() % 100000 / 160); self:drawRectBorder(x - 1, -1, Q + 2, Q + 2, g, 1, 1, 1); self:drawRectBorder(x - 2, -2, Q + 4, Q + 4, g * 0.7, tier.c[1], tier.c[2], tier.c[3]) end
            if f > 0 then self:drawRect(x, 0, Q, Q, f * 0.5, 1, 1, 1) end
            if hn == i then                                 -- \230\173\163\229\156\168\232\147\132\229\138\155\239\188\154\229\190\158\228\184\139\229\190\128\228\184\138\231\129\140\230\187\191\239\188\140\230\187\191\228\186\134\228\184\128\233\150\131\228\184\128\233\150\131
                local c = (S[k.sty] or S.force).k
                local q = floor(Q * hc)
                local g = hfull and 0.65 + 0.35 * sin(getTimestampMs() % 100000 / 70) or 0.55
                self:drawRect(x, Q - q, Q, q, 0.42 * g + 0.08, c[1], c[2], c[3]); if q > 1 and not hfull then self:drawRect(x, Q - q, Q, 2, 0.95, 1, 1, 1) end
                self:drawRectBorder(x - 2, -2, Q + 4, Q + 4, 0.5 + 0.5 * hc, c[1], c[2], c[3]); if hfull then self:drawRectBorder(x - 3, -3, Q + 6, Q + 6, g, 1, 0.95, 0.7) end
                local s2 = hfull and _L("\232\147\132\230\187\191\239\188\140\233\172\134\233\150\139\230\148\190\229\135\186", 3419) or _L("\232\147\132\229\138\155 ", 3420) .. floor(hc * 100) .. "%"
                self:drawTextCentre(s2, x + Q / 2 + 1, -U.height(FM) - 7, 0, 0, 0, 0.9, FM); self:drawTextCentre(s2, x + Q / 2, -U.height(FM) - 8, hfull and 1 or 0.9, hfull and 0.88 or 0.95, hfull and 0.45 or 1, 1, FM)
            end
            if over == i then self:drawRectBorder(x - 2, -2, Q + 4, Q + 4, 0.9, 1, 1, 1) end
        elseif a.act[i] and a.t < ES.SYS then U.skillBox(self, x, 0, Q, S[a.act[i].sty] or S.force, "lock", { dim = true }) end
    end
    -- \230\173\163\229\156\168\231\148\159\230\149\136\231\154\132\229\162\158\231\155\138
    local bx, n = 2, 0
    for id, b in pairs(ES.buffs) do
        local k = SK[id]
        local left = b.untilT - t
        if k and left > 0 and n < 8 then
            n = n + 1
            U.skillBox(self, bx, -34, 26, S[k.sty] or S.force, k.g, {})
            local s2 = tostring(ceil(left))
            text(self, s2, bx + 28, -30, C.text); bx = bx + 34 + U.width(s2)
        end
    end
    -- \232\170\170\230\152\142
    if over and not self.drag then
        if over == 0 then
            local l = U.wrap(a.intro or "", 300)
            for i, p in ipairs(a.pas) do local _, np = ES.slots(a.t, sub); if i <= np and a.t < ES.SYS then for _, s2 in ipairs(U.wrap(_L("\232\162\171\229\139\149\227\128\140", 3421) .. p.name .. _L("\227\128\141", 919) .. ES.describe(a, sub)[#a.act + i].text, 300)) do l[#l + 1] = s2 end end end
            l[#l + 1] = need and _L("\229\134\141\230\174\186 ", 3422) .. (need - (d.xp or 0)) .. _L(" \233\154\187\230\174\173\229\177\141\230\143\144\229\141\135\229\136\176 ", 3423) .. ES.rankShort(a.t, sub + 1) or _L("\229\183\178\231\182\147\230\152\175\233\128\153\228\184\128\231\180\154\231\154\132\230\156\128\233\171\152\231\173\137\231\180\154", 3424)
            if self.n > 4 then l[#l + 1] = _L("\230\140\137 ", 3425) .. ES.keyLabel(ES.pageKey()) .. _L(" \229\156\168\229\133\169\233\160\129\230\138\128\232\131\189\228\185\139\233\150\147\229\136\135\230\143\155", 3426) end
            l[#l + 1] = _L("\230\140\137\228\189\143\230\138\128\232\131\189\233\141\181\232\147\132\229\138\155\239\188\140\233\172\134\233\150\139\230\148\190\229\135\186\239\188\155\231\159\173\230\140\137\230\152\175\229\142\159\231\137\136\229\138\159\232\131\189", 3427)
            l[#l + 1] = _L("\233\187\158\228\184\128\228\184\139\230\137\147\233\150\139\232\131\189\229\138\155\231\170\151\229\143\163\239\188\140\230\140\137\228\189\143\229\143\175\228\187\165\230\139\150\229\139\149", 3428)
            tipBox(self, 0, -40, 320, a.name, a.cls .. _L("\231\179\187", 3408), l, tier.c)
        else
            local k = ES.slotSkill(over, a, sub, d)
            if k then tipBox(self, self:slotX(over) - 60, -40, 320, k.name, _L("\229\134\183\229\141\187 ", 3410) .. N(ES.cdOf(k, a, sub)) .. _L(" \231\167\146", 2757), U.wrap(ES.skillText(k, ES.powerOf(k, a, sub)) .. _L("\227\128\130\230\140\137\228\189\143 ", 3429) .. ES.keyName((over - 1) % 4 + 1) .. _L(" \232\147\132\229\138\155\239\188\140\232\147\132\230\187\191\229\168\129\229\138\155 \195\1511.5\227\128\130", 3430), 300), (S[k.sty] or S.force).c)
            elseif a.act[over] and a.t < ES.SYS then tipBox(self, self:slotX(over) - 60, -40, 320, a.act[over].name, _L("\230\156\170\232\167\163\233\142\150", 3431), U.wrap(_L("\229\141\135\229\136\176 ", 3432) .. ES.rankShort(a.t, a.t == ES.LEG and 2 or 3) .. _L(" \232\167\163\233\142\150\227\128\130", 3433) .. ES.skillText(a.act[over], 1), 300), C.dim) end
        end
    end
end
function EsperBar:onMouseDown(x, y)
    local i = self:at(x, y)
    if not i then return false end
    if i == 0 then self.drag = { x = x, y = y, moved = false }; self:setCapture(true) else ES.castFromBar(i) end
    return true
end
function EsperBar:onMouseMove(dx, dy)
    if not self.drag then return end
    if abs(self:getMouseX() - self.drag.x) + abs(self:getMouseY() - self.drag.y) > 4 then self.drag.moved = true end
    if self.drag.moved then self:setX(self:getX() + dx); self:setY(self:getY() + dy) end
end
EsperBar.onMouseMoveOutside = EsperBar.onMouseMove
function EsperBar:onMouseUp()
    local g = self.drag
    self.drag = nil
    self:setCapture(false)
    if not g then return end
    if g.moved then ES.conf().barX, ES.conf().barY = floor(self:getX()), floor(self:getY()) else ES.toggleWindow() end
end
EsperBar.onMouseUpOutside = EsperBar.onMouseUp
-- \231\148\168\233\188\160\230\168\153\233\187\158\230\138\128\232\131\189\230\172\132\230\153\130\239\188\140\233\188\160\230\168\153\228\184\141\229\156\168\231\155\174\230\168\153\228\184\138\239\188\154\230\156\157\228\186\186\231\137\169\233\157\162\229\176\141\231\154\132\230\150\185\229\144\145\230\148\190
function ES.castFromBar(i)
    local p = ES.me()
    local a = p:getDirectionAngle() / 57.29578
    ES.aimOverride = function() return p:getX() + math.cos(a) * 7, p:getY() + math.sin(a) * 7 end
    ES.castSlot(i)
    ES.after(4, function() ES.aimOverride = nil end)
    ES.aimOverride2 = nil
end
function ES.showBar(on)
    if ES.bar then ES.bar:removeFromUIManager(); ES.bar = nil end
    if not on then return end
    ES.bar = EsperBar:new()
    ES.bar:initialise(); ES.bar:addToUIManager()
    ES.bar:backMost()                                 -- \229\162\138\229\156\168\230\156\128\228\184\139\233\157\162\239\188\140\229\136\165\232\147\139\228\189\143\230\137\147\233\150\139\232\145\151\231\154\132\231\170\151\229\143\163
end
-- \230\156\137\232\131\189\229\138\155\230\137\141\233\161\175\231\164\186\239\188\155\230\137\147\233\150\139\229\164\167\229\156\176\229\156\150\227\128\129\229\173\152\230\170\148\230\153\130\232\183\159\232\145\151\230\148\182\232\181\183\228\190\134
function ES.barTick()
    local p = ES.me()
    local want = ES.conf().bar and p and not p:isDead() and ES.hasPower()
    if ES.bar and want and ES.bar.n ~= ES.pages() * 4 then ES.showBar(false) end                -- \230\143\155\228\186\134\232\131\189\229\138\155\239\188\140\230\160\188\230\149\184\232\174\138\228\186\134
    if want and not ES.bar then ES.showBar(true) elseif not want and ES.bar then ES.showBar(false) end
end

-- =====================================================================
-- \228\184\187\231\170\151\229\143\163\239\188\154\230\136\145\231\154\132\232\131\189\229\138\155 / \232\131\189\229\138\155\229\156\150\233\145\146 / \230\173\166\229\153\168\232\169\158\230\162\157 / \232\168\173\231\189\174
-- =====================================================================
EsperWin = ISPanel:derive("EsperWin")
local TABS = { _L("\230\136\145\231\154\132\232\131\189\229\138\155", 3434), _L("\232\131\189\229\138\155\229\156\150\233\145\146", 3435), _L("\230\173\166\229\153\168\232\169\158\230\162\157", 3436), _L("\229\188\183\229\140\150\232\151\165\229\138\145", 3437), _L("\229\141\183\232\187\184", 3438), _L("\232\168\173\231\189\174", 762) }
function EsperWin:new(tab)
    local sw, sh = getCore():getScreenWidth(), getCore():getScreenHeight()
    local w, h = floor(min(1080, sw - 60)), floor(min(720, sh - 70))
    local o = ISPanel.new(self, floor((sw - w) / 2), floor((sh - h) / 2), w, h)
    o.moveWithMouse = true
    o.background = false
    o.tab = max(1, min(#TABS, tab or 1))
    return o
end
function EsperWin:createChildren()
    ISPanel.createChildren(self)
    self.head = U.height(FL) + 16
    self.closeBtn = U.button(self, self.width - 40, 8, 30, self.head - 14, "X", function(w) w:close() end, { 0.75, 0.3, 0.28 })
    local l = {}
    for i, s in ipairs(TABS) do l[i] = { text = s, color = { 0.55, 0.78, 1 } } end
    self.tabsEl = EsperTabs:new(170, 8, floor(min(740, self.width - 230)), self.head - 14, l, self.tab, self, EsperWin.onTab)
    self.tabsEl:initialise(); self:addChild(self.tabsEl)
    self:build()
end
function EsperWin:onTab(i) self.tab = i; self:build() end
function EsperWin:drop() for _, c in ipairs(self.kids or {}) do self:removeChild(c) end; self.kids = {} end
function EsperWin:put(c) c:initialise(); self:addChild(c); self.kids[#self.kids + 1] = c; return c end
function EsperWin:btn(x, y, w, h, s, fn, c) local b = U.button(self, x, y, w, h, s, fn, c); self.kids[#self.kids + 1] = b; return b end
function EsperWin:build()
    self:drop()
    ES.waitKey = nil
    local x, y, w, h = 14, self.head + 8, self.width - 28, self.height - self.head - 20
    self.area = { x, y, w, h }
    if self.tab == 1 then self:mine(x, y, w, h)
    elseif self.tab == 2 then
        local c = self:put(EsperCodex:new(x, y, w, h, {}))
        local a, sub = ES.power()
        if a then c:show(a, sub) end
    elseif self.tab == 3 then if ES.weaponGuide then self:put(ES.weaponGuide(x, y, w, h)) end
    elseif self.tab == 4 then if ES.potionPage then self:put(ES.potionPage(x, y, w, h)) end
    elseif self.tab == 5 then if ES.scrollPage then self:put(ES.scrollPage(x, y, w, h)) end
    else self:options(x, y, w, h) end
end
-- \233\150\139\232\145\151\228\191\174\230\148\185\229\153\168\229\176\177\232\131\189\233\154\168\228\190\191\233\129\184\239\188\155\229\143\170\233\150\139\232\182\133\232\131\189\229\138\155\231\154\132\232\169\177\239\188\140\232\128\129\232\167\146\232\137\178\229\143\175\228\187\165\233\154\168\230\169\159\232\166\186\233\134\146\228\184\128\230\172\161
local function canPick() local ET = EndTrainer; if not ES.boss() then return false end return ET ~= nil and ET.has ~= nil and ET.openPage ~= nil and (ET.has("trainer") or ET.needKey()) end
function EsperWin:mine(x, y, w, h)
    local a, sub, d = ES.power()
    if not a then
        local p = ES.me()
        local bw, by, bh = min(440, w - 40), floor(self.height / 2) + 40, U.height(FS) + 18
        local bx = floor((self.width - bw) / 2)
        if canPick() then self:btn(bx, by, bw, bh, _L("\231\143\190\229\156\168\229\176\177\233\129\184\228\184\128\229\128\139\232\131\189\229\138\155", 3439), function(win) win:close(); EndTrainer.openPage(p, "pw_power") end, { 0.35, 0.75, 0.45 })
        elseif ES.mp then                                   -- \232\129\175\230\169\159\239\188\154\232\166\129\232\174\128\230\156\141\228\184\187\231\148\168\228\191\174\230\148\185\229\153\168\231\181\166\231\154\132\232\166\186\233\134\146\229\141\183\232\187\184
        elseif not ES.data(p).drawn then
            self:btn(bx, by, bw, bh, _L("\232\166\186\233\134\146\239\188\154\233\154\168\230\169\159\229\190\151\229\136\176\228\184\128\229\128\139\232\131\189\229\138\155\239\188\136\230\175\143\229\128\139\232\167\146\232\137\178\229\143\170\230\156\137\228\184\128\230\172\161\239\188\137", 3440), function(win)
                local q, s = ES.roll()
                ES.data(p).drawn = true
                -- \230\156\137\229\174\140\230\149\180\231\154\132\232\166\186\233\134\146\233\129\142\229\160\180\239\188\155\229\157\144\229\156\168\232\187\138\232\163\161\229\129\154\228\184\141\228\186\134\229\139\149\228\189\156\229\176\177\231\155\180\230\142\165\231\181\166
                if ES.scroll and not p:getVehicle() then win:close(); ES.scroll.awaken(p, q.t, q, s) else ES.setPower(p, q.id, s); win:build() end
            end, { 0.75, 0.55, 0.95 })
        end
        return
    end
    local dw = floor(w * 0.6)
    local det = self:put(EsperDetail:new(x, y, dw, h))
    det:set(a, sub)
    local rx, rw, ry = x + dw + 12, w - dw - 12, y
    local bh = U.height(FS) + 12
    self.info = { x = rx, y = ry, w = rw }
    ry = ry + U.height(FM) * 3 + 40
    if a.t == ES.SYS then
        self.slotY = ry
        ry = ry + U.height(FS) + 8
        local cw2 = floor((rw - 6) / 2)
        for i = 1, 8 do
            local s = ES.slotSkill(i, a, sub, d)
            local bx, by = rx + (i > 4 and cw2 + 6 or 0), ry + ((i - 1) % 4) * (bh + 4)
            self:btn(bx, by, cw2, bh, (i > 4 and _L("\228\186\140 ", 3441) or _L("\228\184\128 ", 3442)) .. ES.keyName((i - 1) % 4 + 1) .. "  " .. s.name, function(win) win.pickSlot = i; win:build() end, self.pickSlot == i and { 1, 0.85, 0.35 } or (S[s.sty] or S.force).c)
        end
        ry = ry + 4 * (bh + 4) + 4
        -- BUG \233\150\139\233\151\156
        self.swY = ry
        ry = ry + U.height(FS) + 6
        for i, q in ipairs(a.pas) do
            local on = ES.switch(q.sw, q.on)
            local bx, by = rx + ((i - 1) % 2) * (cw2 + 6), ry + floor((i - 1) / 2) * (bh + 4)
            local b = self:btn(bx, by, cw2, bh, q.name .. (on and _L("\239\188\154\233\150\139", 3443) or _L("\239\188\154\233\151\156", 3444)), function(win) ES.flip(q.sw, q.on); FX.sound("system"); win:build() end, on and { 0.25, 0.80, 0.55 } or { 0.42, 0.42, 0.48 })
            b:setTooltip(ES.statText(q.s, 1))
        end
        ry = ry + ceil(#a.pas / 2) * (bh + 4)
        self.listY = ry + 4
        if self.pickSlot then self:slotList() end
    end
end
-- \231\179\187\231\181\177\231\180\154\239\188\154\231\181\166\230\159\144\228\184\128\230\160\188\230\143\155\230\138\128\232\131\189
function EsperWin:slotList()
    self.slotBox = nil
    local r = self.info
    local b = ISScrollingListBox:new(r.x, self.listY, r.w, self.height - self.listY - 14)
    b:initialise(); b:instantiate()
    b.itemheight = 40
    b.drawBorder = true
    b.backgroundColor = { r = C.bg[1], g = C.bg[2], b = C.bg[3], a = 0.92 }
    b.doDrawItem = function(self2, y, item)
        local q = item.item
        if y + self2:getYScroll() + 40 < 0 or y + self2:getYScroll() > self2.height then return y + 40 end
        if self2.mouseoverselected == item.index then self2:drawRect(0, y, self2.width, 39, 0.3, 0.4, 0.45, 0.6) end
        U.skillBox(self2, 4, y + 3, 33, S[q.s.sty] or S.force, q.s.g)
        text(self2, q.s.name, 44, y + 2, ES.Tiers[q.a.t].c, FM)
        text(self2, ES.Tiers[q.a.t].name .. " \194\183 " .. q.a.name .. _L(" \194\183 \229\134\183\229\141\187 ", 3445) .. q.s.cd .. _L(" \231\167\146", 2757), 44, y + 4 + U.height(FM) - 2, C.dim)
        return y + 40
    end
    for _, q in ipairs(ES.allSkills) do b:addItem(q.s.name, q) end
    b:setOnMouseDownFunction(self, function(win, q) ES.setSlot(win.pickSlot, q.s.id); FX.sound("system"); win:build() end)
    self:addChild(b); self.kids[#self.kids + 1] = b
    self.slotBox = b
end
local OPT = {
    { "growth", _L("\230\174\186\230\174\173\229\177\141\229\141\135\229\176\143\231\180\154", 3446), _L("\230\174\186\229\164\160\230\149\184\233\135\143\230\156\131\229\190\158 - \229\141\135\229\136\176\230\153\174\233\128\154\229\134\141\229\141\135\229\136\176 +\239\188\140\229\168\129\229\138\155\227\128\129\229\134\183\229\141\187\233\131\189\230\156\131\232\174\138\229\165\189", 3447) }, { "loud", _L("\230\138\128\232\131\189\231\154\132\229\139\149\233\157\156\230\156\131\229\188\149\228\190\134\230\174\173\229\177\141", 3448), _L("\233\151\156\230\142\137\228\187\165\229\190\140\230\148\190\230\138\128\232\131\189\228\184\141\230\156\131\233\169\154\229\139\149\233\129\160\232\153\149\231\154\132\230\174\173\229\177\141", 3449) },
    { "noBreak", _L("\230\138\128\232\131\189\230\137\147\231\162\142\231\137\134\229\146\140\229\174\182\229\133\183", 3450), _L("\233\151\156\230\142\137\228\187\165\229\190\140\230\138\128\232\131\189\228\184\141\230\156\131\231\160\180\229\163\158\228\187\187\228\189\149\229\187\186\231\175\137", 3451), true }, { "FIX", _L("\228\191\174\229\165\189\230\137\147\231\162\142\231\154\132\230\157\177\232\165\191", 3452) }, { "noPhysics", _L("\230\174\173\229\177\141\230\140\137\231\137\169\231\144\134\233\163\155\229\135\186\229\142\187", 3453), _L("\233\151\156\230\142\137\228\187\165\229\190\140\229\143\170\230\146\173\230\148\190\230\153\174\233\128\154\231\154\132\229\128\146\229\156\176\229\139\149\228\189\156\239\188\140\233\155\187\232\133\166\230\133\162\231\154\132\230\153\130\229\128\153\229\143\175\228\187\165\233\151\156", 3454), true },
    { "numbers", _L("\233\161\175\231\164\186\229\130\183\229\174\179\230\149\184\229\173\151", 3455) }, { "shake", _L("\233\156\135\229\177\143", 2650) }, { "flash", _L("\233\150\131\229\133\137", 3456), _L("\230\128\149\233\150\131\231\154\132\229\143\175\228\187\165\233\151\156\230\142\137", 3457) }, { "light", _L("\230\138\128\232\131\189\231\133\167\228\186\174\229\145\168\229\156\141", 3458) }, { "bar", _L("\233\161\175\231\164\186\230\138\128\232\131\189\230\172\132", 3459) },
    { "noPost", _L("\231\149\171\233\157\162\231\137\185\230\149\136", 3460), _L("\231\169\186\233\150\147\230\137\173\230\155\178\227\128\129\230\153\130\229\129\156\232\174\138\231\129\176\231\153\189\227\128\129\233\187\145\231\153\189\229\143\141\231\155\184\227\128\129\230\159\148\229\133\137\227\128\130\233\155\187\232\133\166\230\133\162\230\136\150\232\128\133\231\156\139\232\145\151\228\184\141\232\136\146\230\156\141\229\143\175\228\187\165\233\151\156", 3461), true }, { "noBlood", _L("\232\161\128\232\183\161", 3462), _L("\230\174\173\229\177\141\232\162\171\230\138\128\232\131\189\230\137\147\233\163\155\227\128\129\229\163\147\231\162\142\230\153\130\231\149\153\229\156\168\229\156\176\228\184\138\229\146\140\231\137\134\228\184\138\231\154\132\232\161\128", 3463), true },
    { "noPotion", _L("\233\135\142\229\164\150\232\131\189\230\137\190\229\136\176 F \231\180\154\229\188\183\229\140\150\232\151\165\229\138\145", 3464), _L("\229\185\190\231\142\135\233\157\158\229\184\184\228\189\142\239\188\140\232\151\165\229\186\151\227\128\129\233\134\171\233\153\162\227\128\129\229\175\166\233\169\151\229\174\164\227\128\129\232\187\141\231\135\159\231\168\141\229\190\174\233\171\152\228\184\128\233\187\158\227\128\130\229\133\182\228\187\150\231\173\137\231\180\154\229\143\170\230\156\137\228\191\174\230\148\185\229\153\168\232\131\189\231\181\166\227\128\130\229\143\170\229\189\177\233\159\191\233\130\132\230\178\146\231\148\159\230\136\144\233\129\142\230\157\177\232\165\191\231\154\132\229\174\185\229\153\168", 3465), true }, { "potFree", _L("\232\151\165\229\138\145\233\135\141\232\164\135\229\150\157\228\185\159\230\152\175 10 \230\136\144\232\151\165\230\149\136", 3466), _L("\233\151\156\232\145\151\231\154\132\230\153\130\229\128\153\239\188\140\229\144\140\228\184\128\231\180\154\231\172\172\228\186\140\231\147\182\229\143\170\230\156\137 5 \230\136\144\239\188\140\229\190\128\229\190\140\230\175\143\231\147\182\229\134\141\230\184\155\229\141\138", 3467) },
    { "noScroll", _L("\233\135\142\229\164\150\232\131\189\230\137\190\229\136\176\229\141\183\232\187\184", 3468), _L("\229\185\190\231\142\135\233\157\158\229\184\184\228\189\142\239\188\140\229\156\150\230\155\184\233\164\168\227\128\129\230\155\184\229\186\151\227\128\129\230\149\153\229\160\130\227\128\129\231\149\182\233\139\170\227\128\129\229\175\166\233\169\151\229\174\164\231\168\141\229\190\174\233\171\152\228\184\128\233\187\158\227\128\130\232\166\186\233\134\146\229\141\183\232\187\184\229\143\170\230\156\137 F \231\180\154\239\188\140\230\155\180\233\171\152\231\154\132\229\143\170\230\156\137\228\191\174\230\148\185\229\153\168\232\131\189\231\181\166\227\128\130\229\143\170\229\189\177\233\159\191\233\130\132\230\178\146\231\148\159\230\136\144\233\129\142\230\157\177\232\165\191\231\154\132\229\174\185\229\153\168", 3469), true }, { "washSafe", _L("\230\184\133\230\180\151\229\141\183\232\187\184\228\184\141\230\156\131\230\173\187\228\186\186", 3470), _L("\233\151\156\232\145\151\231\154\132\230\153\130\229\128\153\239\188\140\228\189\142\231\180\154\231\154\132\230\184\133\230\180\151\229\141\183\232\187\184\229\190\136\229\143\175\232\131\189\232\174\147\228\189\160\231\149\182\229\160\180\230\173\187\228\186\161", 3471) },
    { "noHurt", _L("\229\150\157\232\151\165\229\138\145\227\128\129\232\166\186\233\134\146\230\156\131\229\143\151\229\130\183", 3472), _L("\231\173\137\231\180\154\232\182\138\228\189\142\232\182\138\229\174\185\230\152\147\229\143\151\229\130\183\227\128\130\233\151\156\230\142\137\228\187\165\229\190\140\230\128\142\233\186\188\229\150\157\227\128\129\230\128\142\233\186\188\232\174\128\233\131\189\230\178\146\228\186\139", 3473), true }, { "holdKeep", _L("\232\147\132\230\187\191\228\187\165\229\190\140\232\135\170\229\139\149\230\148\190\229\135\186", 3474), _L("\233\150\139\232\145\151\231\154\132\230\153\130\229\128\153\239\188\140\232\147\132\230\187\191\228\186\134\233\130\132\228\184\128\231\155\180\230\140\137\232\145\151\239\188\140\233\129\142\228\184\128\230\156\131\229\133\146\230\156\131\232\135\170\229\183\177\230\148\190\229\135\186\229\142\187\227\128\130\233\151\156\230\142\137\229\176\177\228\184\128\231\155\180\231\173\137\229\136\176\228\189\160\233\172\134\230\137\139", 3475), true },
    { "noSlow", _L("\229\164\167\230\139\155\231\154\132\230\133\162\229\139\149\228\189\156", 3476), _L("\231\165\158\231\180\154\227\128\129\229\130\179\232\170\170\231\180\154\231\154\132\229\164\167\230\139\155\229\135\186\230\137\139\229\146\140\229\145\189\228\184\173\230\153\130\239\188\140\230\153\130\233\150\147\230\156\131\230\133\162\228\184\128\228\184\139\227\128\130\233\151\156\230\142\137\228\187\165\229\190\140\228\184\128\231\155\180\230\152\175\230\173\163\229\184\184\233\128\159\229\186\166", 3477), true }, { "noSkin", _L("\232\178\188\232\145\151\232\186\171\233\171\148\231\154\132\229\133\137", 3478), _L("\230\150\189\230\179\149\227\128\129\229\134\176\229\135\141\227\128\129\231\135\131\231\135\146\230\153\130\230\178\191\232\145\151\228\186\186\231\137\169\232\188\170\229\187\147\231\153\188\229\133\137\227\128\130\233\155\187\232\133\166\230\133\162\229\143\175\228\187\165\233\151\156", 3479), true },
    { "noFall", _L("\231\137\134\230\178\146\228\186\134\230\168\147\230\156\131\229\161\140", 3480), _L("\230\146\144\232\145\151\230\168\147\230\157\191\231\154\132\231\137\134\231\162\142\228\186\134\228\184\128\229\164\167\229\141\138\239\188\140\228\184\138\233\157\162\231\154\132\230\168\147\230\157\191\229\146\140\229\177\139\233\160\130\229\176\177\230\156\131\229\161\140\228\184\139\228\190\134\227\128\130\228\189\160\229\146\140\233\154\138\229\143\139\232\133\179\228\184\139\231\154\132\228\184\141\230\156\131\229\161\140", 3481), true }, { "noPvp", _L("\230\138\128\232\131\189\229\176\141\229\133\182\228\187\150\231\142\169\229\174\182\230\156\137\230\149\136", 3482), _L("\232\129\175\230\169\159\230\153\130\231\148\168\227\128\130\230\138\128\232\131\189\230\137\147\229\136\176\229\133\182\228\187\150\231\142\169\229\174\182\230\156\131\229\143\151\229\130\183\227\128\129\229\128\146\229\156\176\227\128\129\232\162\171\229\174\154\228\189\143\239\188\155\230\153\130\233\150\147\229\129\156\230\173\162\230\153\130\229\133\182\228\187\150\231\142\169\229\174\182\228\185\159\229\139\149\228\184\141\228\186\134\227\128\130\233\151\156\230\142\137\228\187\165\229\190\140\230\137\128\230\156\137\228\186\186\231\154\132\230\138\128\232\131\189\233\131\189\229\143\170\229\176\141\230\174\173\229\177\141\230\156\137\231\148\168", 3483), true }, { "noOthers", _L("\231\156\139\229\190\151\229\136\176\229\136\165\228\186\186\230\148\190\231\154\132\230\138\128\232\131\189", 3484), _L("\232\129\175\230\169\159\230\153\130\231\148\168\227\128\130\233\151\156\230\142\137\228\187\165\229\190\140\229\143\170\231\156\139\229\190\151\229\136\176\231\181\144\230\158\156\239\188\140\233\155\187\232\133\166\230\133\162\231\154\132\230\153\130\229\128\153\229\143\175\228\187\165\233\151\156", 3485), true }, { "weapons", _L("\230\173\166\229\153\168\231\154\132\231\173\137\231\180\154\229\146\140\232\169\158\230\162\157\231\148\159\230\149\136", 3486), _L("\230\156\137\231\173\137\231\180\154\231\154\132\230\173\166\229\153\168\229\143\170\230\156\137\228\191\174\230\148\185\229\153\168\232\131\189\231\181\166\227\128\130\233\151\156\230\142\137\228\187\165\229\190\140\229\174\131\229\128\145\229\146\140\229\142\159\231\137\136\230\173\166\229\153\168\228\184\128\230\168\163", 3487) }, { "LANG" }, { "keep", _L("\230\173\187\229\190\140\230\150\176\232\167\146\232\137\178\231\185\188\230\137\191\232\131\189\229\138\155", 3488) }, { "realFire", _L("\231\148\168\233\129\138\230\136\178\231\154\132\231\156\159\231\129\171", 3489), _L("\231\156\159\231\129\171\230\156\131\232\148\147\229\187\182\239\188\140\229\143\175\232\131\189\231\135\146\230\142\137\230\136\191\229\173\144\239\188\140\229\176\143\229\191\131\230\137\147\233\150\139", 3490) },
}
local LOOKS = { LANG = true, noBreak = true, noPhysics = true, numbers = true, shake = true, flash = true, light = true, bar = true, noPost = true, noBlood = true, holdKeep = true, noSlow = true, noSkin = true, noFall = true, noOthers = true }
function EsperWin:options(x, y, w, h)
    local g = ES.conf()
    local OPT = OPT
    if ES.mp then local l = {}; for i, q in ipairs(OPT) do l[i] = q[1] == "noScroll" and { "mpScroll", _L("\233\135\142\229\164\150\232\131\189\230\137\190\229\136\176\229\141\183\232\187\184", 3468), _L("\232\129\175\230\169\159\230\153\130\233\187\152\232\170\141\233\151\156\232\145\151\239\188\154\229\143\170\230\156\137\228\189\160\231\148\168\228\191\174\230\148\185\229\153\168\231\181\166\231\154\132\229\141\183\232\187\184\230\137\141\232\131\189\232\174\147\229\136\165\228\186\186\232\166\186\233\134\146\227\128\130\230\137\147\233\150\139\228\187\165\229\190\140\239\188\140\233\135\142\229\164\150\230\156\137\233\157\158\229\184\184\228\189\142\231\154\132\229\185\190\231\142\135\230\137\190\229\136\176\229\141\183\232\187\184\227\128\130\229\143\170\229\189\177\233\159\191\233\130\132\230\178\146\231\148\159\230\136\144\233\129\142\230\157\177\232\165\191\231\154\132\229\174\185\229\153\168", 5929) } or q end; OPT = l end
    if not ES.boss() then local l = {}; for _, q in ipairs(OPT) do if LOOKS[q[1]] then l[#l + 1] = q end end; OPT = l end          -- \232\129\175\230\169\159\231\154\132\229\133\182\228\187\150\231\142\169\229\174\182\229\143\170\232\131\189\230\148\185\231\149\171\233\157\162\229\146\140\230\140\137\233\141\181
    -- \229\177\143\229\185\149\231\159\174\231\154\132\230\153\130\229\128\153\230\140\137\233\136\149\232\183\159\232\145\151\232\174\138\231\159\174\239\188\140\229\133\168\233\131\168\230\148\190\229\190\151\228\184\139
    local rows = ceil(#OPT / 2)
    local bh, col = max(U.height(FS) + 4, min(U.height(FS) + 14, floor((h - U.height(FS) * 2 - 64) / (rows + 2)) - 6)), floor((w - 12) / 2)
    for i, q in ipairs(OPT) do
        local on = g[q[1]]
        if q[4] then on = not on end
        local bx, by = x + ((i - 1) % 2) * (col + 12), y + floor((i - 1) / 2) * (bh + 6)
        local nx = EndLang.next or EndLang.id
        local b = q[1] == "LANG" and self:btn(bx, by, col, bh, (nx == "EN" and "Language: English" or "\232\170\158\232\168\128\239\188\154\228\184\173\230\150\135") .. (nx ~= EndLang.id and _L("\239\188\136\233\135\141\230\150\176\233\150\139\233\129\138\230\136\178\229\190\140\239\188\137", 5901) or ""), function(win)
            if nx == "EN" and not EndLang.canCN then ES.say(ES.me(), _L("\233\129\138\230\136\178\230\156\172\232\186\171\230\152\175\228\184\173\230\150\135\230\153\130\230\137\141\232\131\189\233\161\175\231\164\186\228\184\173\230\150\135", 5897), false); return end
            EndLang.choose(nx == "EN" and "CN" or "EN"); FX.sound("pick"); win:build()
        end, { 0.4, 0.6, 0.95 }) or q[1] == "FIX" and self:btn(bx, by, col, bh, q[2] .. _L("\239\188\136", 220) .. ES.phys.broken() .. _L(" \228\187\182\239\188\137", 221), function(win) ES.repair(); win:build() end, { 0.95, 0.72, 0.3 }) or self:btn(x + ((i - 1) % 2) * (col + 12), y + floor((i - 1) / 2) * (bh + 6), col, bh, (on and _L("\233\150\139\227\128\128", 3491) or _L("\233\151\156\227\128\128", 3492)) .. q[2], function(win)
            g[q[1]] = not g[q[1]]; ES.applyConf(); FX.sound("pick"); win:build()
        end, on and { 0.35, 0.75, 0.45 } or { 0.45, 0.45, 0.5 })
        if q[1] == "LANG" then b:setTooltip(_L("\232\182\133\232\131\189\229\138\155\227\128\129\228\191\174\230\148\185\229\153\168\227\128\129\229\191\171\230\141\183\230\172\132\228\184\128\232\181\183\230\143\155\239\188\140\233\135\141\230\150\176\233\150\139\233\129\138\230\136\178\229\190\140\231\148\159\230\149\136", 5902)) elseif q[1] == "FIX" then b:setTooltip(_L("\230\138\138\230\138\128\232\131\189\230\137\147\231\162\142\231\154\132\231\137\134\227\128\129\233\150\128\227\128\129\231\170\151\227\128\129\229\174\182\229\133\183\230\148\190\229\155\158\229\142\159\228\189\141\227\128\130\229\143\170\232\168\152\229\190\151\233\128\153\230\172\161\233\128\178\233\129\138\230\136\178\228\187\165\229\190\140\230\137\147\231\162\142\231\154\132", 3493)) elseif q[3] then b:setTooltip(q[3]) end
    end
    local ky = y + ceil(#OPT / 2) * (bh + 6) + 16
    self.keyY = ky
    ky = ky + U.height(FS) + 8
    -- \231\172\172 5 \229\128\139\230\152\175\230\137\147\233\150\139\233\128\153\229\128\139\231\170\151\229\143\163\231\154\132\233\141\181
    local function get(i) if i == 5 then return ES.winKey() elseif i == 6 then return ES.pageKey() end return g.keys[i] end
    local function put(i, k) if i == 5 then g.winKey = k elseif i == 6 then g.pageKey = k else g.keys[i] = k end end
    for i = 1, 6 do
        self:btn(x + (i - 1) * floor((w + 8) / 6), ky, floor((w + 8) / 6) - 8, bh, self.waiting == i and _L("\232\171\139\230\140\137\228\184\128\229\128\139\233\141\181......", 3494) or (i == 5 and _L("\230\156\172\231\170\151\229\143\163", 3495) or i == 6 and _L("\230\143\155\233\160\129", 3496) or _L("\230\138\128\232\131\189 ", 3497) .. i) .. _L("\239\188\154", 916) .. ES.keyLabel(get(i)), function(win)
            win.waiting, win.waitI = i, i; win:build()
            ES.waitKey = function(key)
                ES.waitKey, win.waiting, ES.eatT = nil, nil, ES.clock()
                if win.waitI <= 4 and ES.keyBusy and ES.keyBusy(key) and key ~= Keyboard.KEY_ESCAPE then ES.say(ES.me(), ES.keyLabel(key) .. _L(" \232\181\176\232\183\175\227\128\129\230\137\147\230\158\182\232\166\129\228\184\128\231\155\180\230\140\137\232\145\151\239\188\140\230\143\155\228\184\128\229\128\139\233\141\181", 3498), false); FX.sound("pick")
                elseif key ~= Keyboard.KEY_ESCAPE then
                    for j = 1, 6 do if get(j) == key then put(j, get(i)) end end
                    put(i, key)
                end
                win:build()
            end
        end, { 0.4, 0.6, 0.95 })
    end
    local qy = ky + bh + 16
    self.qualY = qy
    qy = qy + U.height(FS) + 8
    local q6 = floor((w + 8) / 6)
    self.filmX = x + q6 * 3
    for i, s in ipairs({ _L("\229\174\140\230\149\180", 3499), _L("\229\143\170\231\149\153\229\176\143\229\139\149\228\189\156", 3500), _L("\233\151\156\230\142\137", 1827) }) do
        self:btn(x + (i + 2) * q6, qy, q6 - 8, bh, s, function(win) g.film = i; ES.applyConf(); win:build() end, (g.film or 1) == i and { 0.35, 0.75, 0.45 } or { 0.45, 0.45, 0.5 })
    end
    for i, q in ipairs({ { 0.45, _L("\231\156\129\233\155\187", 3501) }, { 0.75, _L("\230\153\174\233\128\154", 1658) }, { 1, _L("\232\143\175\233\186\151", 3502) } }) do
        self:btn(x + (i - 1) * q6, qy, q6 - 8, bh, q[2], function(win) g.quality = q[1]; ES.applyConf(); win:build() end, abs((g.quality or 1) - q[1]) < 0.1 and { 0.35, 0.75, 0.45 } or { 0.45, 0.45, 0.5 })
    end
end
function EsperWin:prerender()
    self:drawRect(0, 0, self.width, self.height, 0.965, C.bg[1], C.bg[2], C.bg[3])
    self:drawRect(0, 0, self.width, self.head, 1, 0.09, 0.10, 0.135)
    self:drawRectBorder(0, 0, self.width, self.height, 0.5, 0.45, 0.6, 0.9)
    text(self, _L("\232\182\133\232\131\189\229\138\155", 3503), 16, 8, { 0.75, 0.88, 1 }, FL)
    local a, sub, d = ES.power()
    if self.tab == 1 then
        if not a then
            self:drawTextCentre(_L("\228\189\160\231\143\190\229\156\168\230\152\175\230\153\174\233\128\154\228\186\186", 3384), self.width / 2, self.height / 2 - 40, C.text[1], C.text[2], C.text[3], 1, FL)
            local s = canPick() and (ES.mp and _L("\233\187\158\228\184\139\233\157\162\231\154\132\230\140\137\233\136\149\233\129\184\228\184\128\229\128\139\239\188\140\228\187\165\229\190\140\233\154\168\230\153\130\229\143\175\228\187\165\230\143\155\227\128\130", 5930) or _L("\233\187\158\228\184\139\233\157\162\231\154\132\230\140\137\233\136\149\233\129\184\228\184\128\229\128\139\239\188\140\228\187\165\229\190\140\233\154\168\230\153\130\229\143\175\228\187\165\230\143\155\227\128\130\230\150\176\229\187\186\232\167\146\232\137\178\230\153\130\228\185\159\232\131\189\233\129\184 F\239\189\158C \231\180\154\231\154\132\227\128\130", 3504)) or ES.mp and _L("\232\174\128\228\186\134\230\156\141\228\184\187\231\181\166\231\154\132\232\166\186\233\134\146\229\141\183\232\187\184\239\188\140\229\176\177\230\156\131\233\154\168\230\169\159\232\166\186\233\134\146\228\184\128\231\168\174\232\131\189\229\138\155\227\128\130", 5931) or not ES.data(ES.me()).drawn and _L("\230\156\131\233\154\168\230\169\159\229\190\151\229\136\176 F\239\189\158C \231\180\154\232\163\161\231\154\132\228\184\128\231\168\174\239\188\140\232\182\138\233\171\152\231\180\154\232\182\138\233\155\163\230\138\189\229\136\176\227\128\130\230\131\179\232\135\170\229\183\177\233\129\184\239\188\154\230\150\176\229\187\186\232\167\146\232\137\178\230\153\130\233\129\184\239\188\140\230\136\150\232\128\133\229\139\190\228\184\138\227\128\140\228\191\174\230\148\185\229\153\168\227\128\141\230\168\161\231\181\132\227\128\130", 3506) or _L("\233\128\153\229\128\139\232\167\146\232\137\178\229\183\178\231\182\147\232\166\186\233\134\146\233\129\142\228\184\128\230\172\161\228\186\134\227\128\130\230\131\179\232\135\170\229\183\177\233\129\184\239\188\154\230\150\176\229\187\186\232\167\146\232\137\178\230\153\130\233\129\184\239\188\140\230\136\150\232\128\133\229\139\190\228\184\138\227\128\140\228\191\174\230\148\185\229\153\168\227\128\141\230\168\161\231\181\132\227\128\130", 3507)
            self:drawTextCentre(s, self.width / 2, self.height / 2 + 4, C.dim[1], C.dim[2], C.dim[3], 1, FS)
        else
            local r = self.info
            if r then
                local c = ES.Tiers[a.t].c
                text(self, _L("\231\173\137\231\180\154 ", 3508) .. ES.rankShort(a.t, sub), r.x, r.y, c, FM)
                local need = ES.needXp(a.t, sub)
                local y = r.y + U.height(FM) + 8
                self:drawRect(r.x, y, r.w, 10, 0.9, 0.12, 0.13, 0.16); self:drawRect(r.x, y, r.w * (need and min(1, (d.xp or 0) / need) or 1), 10, 1, c[1], c[2], c[3])
                text(self, need and _L("\229\134\141\230\174\186 ", 3422) .. (need - (d.xp or 0)) .. _L(" \233\154\187\230\143\144\229\141\135\229\136\176 ", 3509) .. ES.rankShort(a.t, sub + 1) or _L("\229\183\178\231\182\147\230\152\175\233\128\153\228\184\128\231\180\154\231\154\132\230\156\128\233\171\152\231\173\137\231\180\154", 3424), r.x, y + 14, C.dim)
                text(self, _L("\232\166\186\233\134\146\228\187\165\228\190\134\230\174\186\228\186\134 ", 3510) .. (d.kills or 0) .. _L(" \233\154\187", 515), r.x, y + 16 + U.height(FS), C.dim)
                if a.t == ES.SYS then
                    if self.slotY then text(self, _L("\229\133\171\230\160\188\230\138\128\232\131\189\239\188\154\233\187\158\228\184\128\230\160\188\239\188\140\229\134\141\229\156\168\228\184\139\233\157\162\230\143\155\239\188\136\228\184\128\229\133\177 ", 3511) .. #ES.allSkills .. _L(" \229\128\139\239\188\137\239\188\140\230\140\137\228\189\143\233\141\181\232\147\132\229\138\155\239\188\140", 3512) .. ES.keyLabel(ES.pageKey()) .. _L(" \230\143\155\233\160\129", 3513), r.x, self.slotY, C.gold) end
                    if self.swY then text(self, _L("BUG \233\150\139\233\151\156", 3514), r.x, self.swY, C.good) end
                else
                    local yy = y + 26 + U.height(FS) * 2 + 10
                    text(self, _L("\230\140\137\233\141\181", 5910), r.x, yy, C.gold, FM); text(self, _L("\230\140\137\228\189\143\232\147\132\229\138\155\239\188\140\233\172\134\233\150\139\230\148\190\229\135\186\239\188\155\231\159\173\230\140\137\230\152\175\229\142\159\231\137\136\229\138\159\232\131\189", 3515), r.x + U.width(_L("\230\140\137\233\141\181", 1334), FM) + 12, yy + U.height(FM) - U.height(FS) - 1, C.dim); yy = yy + U.height(FM) + 6
                    for i = 1, 4 do local s = ES.slotSkill(i, a, sub, d); if s then U.skillBox(self, r.x, yy, 34, S[s.sty] or S.force, s.g, { key = ES.keyName(i) }); text(self, s.name, r.x + 44, yy + 2, C.text, FM); text(self, _L("\229\134\183\229\141\187 ", 3410) .. N(ES.cdOf(s, a, sub)) .. _L(" \231\167\146", 2757), r.x + 44, yy + 1 + U.height(FM), C.dim); yy = yy + U.height(FM) + U.height(FS) + 10 end end
                    yy = yy + 8
                    text(self, _L("\231\143\190\229\156\168\231\148\159\230\149\136\231\154\132\229\138\160\230\136\144", 3516), r.x, yy, C.good, FM); yy = yy + U.height(FM) + 4
                    if not self.sumT or getTimestampMs() - self.sumT > 500 then self.sumT = getTimestampMs(); self.sumL = U.wrap(ES.statText(ES.sum, 1), r.w) end
                    for _, s in ipairs(self.sumL) do if yy < self.height - 20 then text(self, s, r.x, yy, C.dim); yy = yy + U.height(FS) end end
                end
            end
        end
    elseif self.tab == 6 then
        text(self, _L("\230\140\137\233\141\181\239\188\136\233\187\158\228\184\128\228\184\139\229\134\141\230\140\137\230\150\176\231\154\132\233\141\181\239\188\140\230\140\137 Esc \229\143\150\230\182\136\239\188\137\227\128\130\230\138\128\232\131\189\233\141\181\230\140\137\228\189\143\232\147\132\229\138\155\227\128\129\233\172\134\233\150\139\230\148\190\229\135\186\239\188\155\231\159\173\230\140\137\233\130\132\230\152\175\233\128\153\229\128\139\233\141\181\229\156\168\229\142\159\231\137\136\232\163\161\231\154\132\229\138\159\232\131\189", 3517), 14, self.keyY, C.gold)
        text(self, _L("\231\137\185\230\149\136\229\164\154\229\176\145", 3518), 14, self.qualY, C.gold); text(self, _L("\233\155\187\229\189\177\233\143\161\233\160\173\239\188\136\230\142\168\230\139\137\227\128\129\230\153\175\230\183\177\227\128\129\229\175\172\233\138\128\229\185\149\233\187\145\233\130\138\227\128\129\232\170\191\232\137\178\239\188\137", 3519), self.filmX, self.qualY, C.gold)
    end
end
function EsperWin:close() ES.waitKey = nil; self:setVisible(false); self:removeFromUIManager(); ES.win = nil end
function ES.toggleWindow(tab)
    local me = ES.me()
    if me and not ES.win and ES.mp and not ES.boss() and not ES.power(me) and not ES.data(me).pot then
        ES.say(me, _L("\228\189\160\233\130\132\230\178\146\230\156\137\232\182\133\232\131\189\229\138\155\227\128\130\230\156\141\228\184\187\231\181\166\228\189\160\232\166\186\233\134\146\229\141\183\232\187\184\239\188\140\232\174\128\228\186\134\230\137\141\230\156\131\232\166\186\233\134\146", 5932), false)
        return
    end
    if ES.win then local t = ES.win.tab; ES.win:close(); if not tab or tab == t then return end end
    ES.win = EsperWin:new(tab)
    ES.win:initialise(); ES.win:addToUIManager()
end

-- \230\175\143\229\185\128\231\156\139\228\184\128\228\184\139\230\138\128\232\131\189\230\172\132\232\166\129\228\184\141\232\166\129\229\135\186\231\143\190
local t1 = ES.mainTick

ES.onTick = function(p, dt, t) t1(p, dt, t); ES.barTick() end
if ES.uiHooks then for ev, fn in pairs(ES.uiHooks) do Events[ev].Remove(fn) end end
ES.uiHooks = { OnKeyPressed = ES.guard(_L("\231\170\151\229\143\163\230\140\137\233\141\181", 3521), function(key) if key == ES.winKey() and ES.me() and not ES.waitKey and ES.clock() - (ES.eatT or -9) > 0.2 then ES.toggleWindow() end end),
    OnPlayerDeath = ES.guard(_L("\230\148\182\231\149\140\233\157\162", 3522), function(who) if who == ES.me() then ES.showBar(false); if ES.win then ES.win:close() end end end) }
for ev, fn in pairs(ES.uiHooks) do Events[ev].Add(fn) end
local un = ES.unload0 or ES.unload
ES.unload0 = un
function ES.unload() un(); ES.showBar(false); if ES.win then ES.win:close() end end
