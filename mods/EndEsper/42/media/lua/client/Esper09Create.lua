-- =====================================================================
--  \232\182\133\232\131\189\229\138\155 \194\183 \230\150\176\232\167\146\232\137\178\233\160\129\233\157\162\239\188\154\232\129\183\230\165\173\229\136\151\232\161\168\232\163\161\229\164\154\229\155\155\232\161\140\227\128\140F\239\189\158C \231\180\154\232\182\133\232\131\189\229\138\155\232\128\133\227\128\141\239\188\140\230\151\129\233\130\138\233\130\132\230\156\137\228\184\128\229\128\139\230\140\137\233\136\149\239\188\140\228\187\187\228\189\149\232\129\183\230\165\173\233\131\189\232\131\189\229\144\140\230\153\130\229\184\182\232\182\133\232\131\189\229\138\155
--  \233\128\153\232\163\161\229\143\170\230\156\137 F\227\128\129E\227\128\129D\227\128\129C \231\180\154\227\128\130B \231\180\154\228\187\165\228\184\138\229\143\170\232\131\189\233\157\160\228\191\174\230\148\185\229\153\168\239\188\154\231\155\180\230\142\165\230\140\145\239\188\140\230\136\150\232\128\133\230\139\191\233\130\163\228\184\128\231\180\154\231\154\132\232\166\186\233\134\146\229\141\183\232\187\184\228\190\134\230\138\189
--  \227\128\140\232\182\133\232\131\189\229\138\155\232\128\133\227\128\141\229\156\168\233\129\138\230\136\178\232\163\161\229\176\177\230\152\175\227\128\140\231\132\161\230\165\173\227\128\141\233\128\153\229\128\139\232\129\183\230\165\173\239\188\140\230\137\128\228\187\165\229\143\150\230\182\136\229\139\190\233\129\184\230\168\161\231\181\132\228\185\159\228\184\141\230\156\131\229\188\132\229\163\158\229\173\152\230\170\148
--  \231\149\171\233\162\168\231\133\167\229\142\159\231\137\136\232\129\183\230\165\173\233\160\129\239\188\154\233\187\145\229\186\149\231\180\176\231\153\189\233\130\138\227\128\129\231\129\176\233\154\142\229\131\143\231\180\160\229\156\150\230\168\153\227\128\129\229\142\159\231\137\136\231\154\132\230\140\137\233\136\149
--  \232\129\175\230\169\159\230\153\130\233\128\153\228\184\128\233\160\129\228\187\128\233\186\188\233\131\189\228\184\141\229\138\160\239\188\154\232\166\129\232\174\128\230\156\141\228\184\187\231\148\168\228\191\174\230\148\185\229\153\168\231\181\166\231\154\132\232\166\186\233\134\146\229\141\183\232\187\184\230\137\141\232\131\189\232\166\186\233\134\146
--  Project Zomboid B42
-- =====================================================================
local ES = Esper
if not ES or not ES.ui then return end
local FX, BY, U = ES.fx, ES.byId, ES.ui
local floor, max, min = math.floor, math.max, math.min
local FS, FM, FL = UIFont.Small, UIFont.Medium, UIFont.Large
local TOP = ES.FreeMax
local COST = { 6, 4, 2, 0 }                      -- \231\173\137\231\180\154\232\182\138\233\171\152\239\188\140\229\137\169\228\184\139\228\190\134\233\129\184\231\137\185\232\179\170\231\154\132\233\187\158\230\149\184\232\182\138\229\176\145
local HAS = { _L("1 \229\128\139\232\162\171\229\139\149", 3644), _L("1 \229\128\139\232\162\171\229\139\149\239\188\140\230\149\136\230\158\156\230\155\180\229\188\183", 3645), _L("1 \229\128\139\228\184\187\229\139\149\230\138\128\232\131\189\229\146\140 1 \229\128\139\232\162\171\229\139\149", 3646), _L("1 \229\128\139\228\184\187\229\139\149\230\138\128\232\131\189\229\146\140 1 \229\128\139\232\162\171\229\139\149\239\188\140\230\149\136\230\158\156\230\155\180\229\188\183", 3647) }

-- \233\129\184\229\165\189\231\154\132\232\131\189\229\138\155\229\133\136\232\168\152\232\145\151\239\188\140\233\128\178\233\129\138\230\136\178\230\153\130\230\137\141\231\181\166\227\128\130\228\184\173\233\128\148\233\129\138\230\136\178\233\135\141\230\150\176\232\188\137\229\133\165\232\133\179\230\156\172\231\154\132\232\169\177\239\188\140\229\190\158\230\150\135\228\187\182\232\163\161\232\174\128\229\155\158\228\190\134
local FILE = "EsperPick.txt"
local function savePick()
    local w = EndLang.writer(FILE)
    if not w then return end
    local q, s = ES.pending, ""
    if q then s = q.id .. "|" .. q.sub elseif ES.profTier then s = "?" .. ES.profTier .. "|2" end
    w:write(s ~= "" and s .. "|" .. floor(getTimestamp()) or "")
    w:close()
end
local function anyOf(t) local l = ES.byTier(t); return { id = l[ZombRand(#l) + 1].id, sub = 2 } end
local function readPick()
    local r = EndLang.reader(FILE)
    if not r then return nil end
    local s = r:readLine()
    r:close()
    if not s or s == "" then return nil end
    local a = s:find("|", 1, true)
    local b = a and s:find("|", a + 1, true)
    if not b then return nil end
    local id, sub, at = s:sub(1, a - 1), tonumber(s:sub(a + 1, b - 1)), tonumber(s:sub(b + 1))
    if getTimestamp() - (at or 0) > 3600 then return nil end
    if id:sub(1, 1) == "?" then local t = tonumber(id:sub(2)); return t and t >= 1 and t <= TOP and anyOf(t) or nil end
    if BY[id] and BY[id].t <= TOP then return { id = id, sub = sub or 2 } end
end

-- ---------------- \229\142\159\231\137\136\230\168\163\229\173\144\231\154\132\233\155\182\228\187\182 ----------------
local function vButton(p, x, y, w, h, s, fn, kind)
    local b = ISButton:new(x, y, w, h, s, p, fn)
    b:initialise(); b:instantiate()
    if kind == "ok" then b:enableAcceptColor() elseif kind == "no" then b:enableCancelColor() end
    p:addChild(b)
    return b
end
local function vRow(l, y, item)
    l:drawRectBorder(0, y, l:getWidth(), l.itemheight - 1, 0.5, l.borderColor.r, l.borderColor.g, l.borderColor.b)
    if l.selected == item.index then l:drawRect(0, y, l:getWidth(), l.itemheight - 1, 0.3, 0.7, 0.35, 0.15)
    elseif l.mouseoverselected == item.index and not l:isMouseOverScrollBar() then l:drawRect(1, y + 1, l:getWidth() - 2, l.itemheight - 4, 0.95, 0.05, 0.05, 0.05) end
end
local function vList(p, x, y, w, h, ih, draw, fn)
    local l = ISScrollingListBox:new(x, y, w, h)
    l:initialise(); l:instantiate()
    l.itemheight = ih
    l.drawBorder = true
    l.fontHgt = U.height(FS)
    l.doDrawItem = draw
    l:setOnMouseDownFunction(p, fn)
    p:addChild(l)
    return l
end
local WHITE = { 1, 1, 1 }

-- ---------------- \229\143\179\233\130\138\231\154\132\232\170\170\230\152\142 ----------------
EsperInfo = ISPanel:derive("EsperInfo")
function EsperInfo:new(x, y, w, h)
    local o = ISPanel.new(self, x, y, w, h)
    o.background, o.scroll = false, 0
    return o
end
function EsperInfo:set(a, sub) self.a, self.sub, self.rows, self.scroll = a, sub, nil, 0 end
function EsperInfo:layout()
    local a, w = self.a, self.width - 30
    local hs, hm = U.height(FS), U.height(FM)
    local L, y = {}, 10
    self.intro = U.wrap(a.intro or "", w - 74)
    y = y + max(74, hm + hs + 12 + #self.intro * hs + 8)
    local last
    for _, d in ipairs(ES.describe(a, self.sub)) do
        if d.kind ~= last then last = d.kind; L[#L + 1] = { y = y, head = d.kind == "act" and _L("\228\184\187\229\139\149\230\138\128\232\131\189", 3648) or _L("\232\162\171\229\139\149\232\131\189\229\138\155", 3649) }; y = y + hs + 12 end
        local t = U.wrap(d.text, w - 44)
        L[#L + 1] = { y = y, d = d, t = t }
        y = y + max(38, hs * (#t + 1) + 6) + 8
    end
    self.rows, self.full = L, y
end
function EsperInfo:prerender()
    self:drawRect(0, 0, self.width, self.height, 0.8, 0, 0, 0); self:drawRectBorder(0, 0, self.width, self.height, 0.9, 0.4, 0.4, 0.4)
    local a = self.a
    if not a then return end
    if not self.rows then self:layout() end
    local hs, hm = U.height(FS), U.height(FM)
    local lim = max(0, self.full - self.height)
    if self.scroll > lim then self.scroll = lim end
    self:setStencilRect(1, 1, self.width - 2, self.height - 2)
    local o = -self.scroll
    U.glyph(self, a.g, 10, 10 + o, 64, WHITE)
    self:drawText(a.name, 84, 8 + o, 1, 1, 1, 1, FM)
    self:drawText(ES.rankShort(a.t, self.sub) .. _L(" \231\180\154\227\128\128", 3650) .. a.cls .. _L("\231\179\187", 3408), 84, 10 + hm + o, 0.6, 0.6, 0.6, 1, FS)
    for i, s in ipairs(self.intro) do self:drawText(s, 84, 14 + hm + hs + (i - 1) * hs + o, 0.9, 0.9, 0.9, 0.9, FS) end
    local G = getCore():getGoodHighlitedColor()
    for _, r in ipairs(self.rows) do
        local y = r.y + o
        if r.head then
            self:drawText(r.head, 10, y, 1, 1, 1, 1, FS); self:drawRect(10, y + hs + 4, self.width - 34, 1, 0.5, 0.4, 0.4, 0.4)
        else
            local d = r.d
            U.glyph(self, d.g, 10, y, 32, WHITE, d.lock and 0.4 or 1)
            local k = d.lock and 0.5 or 0.95
            self:drawText(d.name, 52, y, k, k, k, 1, FS)
            if d.kind == "act" then self:drawTextRight(d.lock and ES.rankShort(a.t, 3) .. _L(" \232\167\163\233\142\150", 3409) or _L("\229\134\183\229\141\187 ", 3410) .. floor(d.cd * 10 + 0.5) / 10 .. _L(" \231\167\146", 2757), self.width - 22, y, 0.6, 0.6, 0.6, 1, FS) end
            for i, s in ipairs(r.t) do
                if d.lock then self:drawText(s, 52, y + i * hs + 2, 0.45, 0.45, 0.45, 1, FS)
                elseif d.kind == "act" then self:drawText(s, 52, y + i * hs + 2, 0.8, 0.8, 0.8, 1, FS)
                else self:drawText(s, 52, y + i * hs + 2, G:getR(), G:getG(), G:getB(), 1, FS) end
            end
        end
    end
    self:clearStencilRect()
    if lim > 0 then local h = max(24, self.height * self.height / self.full); self:drawRect(self.width - 12, 2 + (self.height - 4 - h) * self.scroll / lim, 9, h, 0.8, 0.45, 0.45, 0.45) end
end
function EsperInfo:onMouseWheel(d) self.scroll = max(0, self.scroll + d * 48); return true end

-- ---------------- \233\129\184\232\131\189\229\138\155\231\154\132\233\160\129\233\157\162\239\188\154\231\173\137\231\180\154 | \232\131\189\229\138\155 | \232\170\170\230\152\142 ----------------
EsperPicker = ISPanel:derive("EsperPicker")
function EsperPicker:new(done, tier)
    local P = CharacterCreationProfession and CharacterCreationProfession.instance
    local x, y, w, h = 0, 0, getCore():getScreenWidth(), getCore():getScreenHeight()
    if P then x, y, w, h = P:getAbsoluteX(), P:getAbsoluteY(), P:getWidth(), P:getHeight() end
    local o = ISPanel.new(self, x, y, w, h)
    o.backgroundColor = { r = 0, g = 0, b = 0, a = 1 }
    o.borderColor = { r = 1, g = 1, b = 1, a = 0.2 }
    o.done = done
    local q = ES.pending
    o.sub = q and q.sub or 2
    o.a = q and BY[q.id]
    if tier and o.a and o.a.t ~= tier then o.a = nil end
    o.tier = tier or o.a and o.a.t or 1
    return o
end
function EsperPicker:createChildren()
    ISPanel.createChildren(self)
    local hs, hm, hl = U.height(FS), U.height(FM), U.height(FL)
    local bh = hs + 6
    local w, h = self.width, self.height
    self.top = 31 + hm + hl
    local bot = h - (21 + bh)
    local lw = floor((w - 42) / 3)
    self.cx = { 11, 21 + lw, 31 + lw * 2 }
    -- \231\173\137\231\180\154
    self.tiers = vList(self, self.cx[1], self.top, lw, 70 * TOP + 2, 70, function(l, y, item)
        vRow(l, y, item)
        local t = item.item
        U.badgeIcon(l, t, 8, y + 3)
        l:drawText(ES.Tiers[t].id .. _L(" \231\180\154", 5893), 82, y + 35 - hs - 1, 0.9, 0.9, 0.9, 0.9, FS)
        l:drawText(HAS[t], 82, y + 36, 0.55, 0.55, 0.55, 1, FS)
        l:drawTextRight(#ES.byTier(t) .. _L(" \231\168\174", 922), l:getWidth() - 14, y + 35 - hs - 1, 0.55, 0.55, 0.55, 1, FS)
        return y + 70
    end, EsperPicker.onTier)
    for t = 1, TOP do self.tiers:addItem(ES.Tiers[t].id, t) end
    self.tiers.selected = self.tier
    -- \229\176\143\231\180\154
    self.subY = self.top + 70 * TOP + 14
    self.subs = vList(self, self.cx[1], self.subY + hm + 6, lw, bh * 3 + 2, bh, function(l, y, item)
        vRow(l, y, item)
        local s = item.item
        l:drawText(ES.rankShort(self.tier, s), 14, y + 3, 0.9, 0.9, 0.9, 0.9, FS)
        l:drawTextRight(s == 1 and _L("\229\137\155\229\133\165\233\150\128\239\188\140\228\185\139\229\190\140\230\174\186\230\174\173\229\177\141\230\156\131\229\141\135\231\180\154", 3651) or s == 2 and _L("\230\153\174\233\128\154", 1658) or _L("\233\128\153\228\184\128\231\180\154\232\163\161\230\156\128\229\188\183", 3652), l:getWidth() - 14, y + 3, 0.55, 0.55, 0.55, 1, FS)
        return y + bh
    end, EsperPicker.onSub)
    for s = 1, 3 do self.subs:addItem(tostring(s), s) end
    self.subs.selected = self.sub
    self.noteY = self.subs:getBottom() + 14
    self.note = U.wrap(_L("B \231\180\154\228\187\165\228\184\138\228\184\141\232\131\189\229\156\168\233\128\153\232\163\161\233\129\184\239\188\140\229\143\170\232\131\189\233\128\178\233\129\138\230\136\178\228\187\165\229\190\140\231\148\168\228\191\174\230\148\185\229\153\168\239\188\154\231\155\180\230\142\165\230\140\145\239\188\140\230\136\150\232\128\133\230\139\191\233\130\163\228\184\128\231\180\154\231\154\132\232\166\186\233\134\146\229\141\183\232\187\184\228\190\134\230\138\189\227\128\130", 3653), lw - 8)
    -- \232\131\189\229\138\155
    self.list = vList(self, self.cx[2], self.top, lw, bot - self.top, 70, function(l, y, item)
        if y + l:getYScroll() + 70 < 0 or y + l:getYScroll() > l.height then return y + 70 end
        vRow(l, y, item)
        local a = item.item
        U.glyph(l, a.g, 8, y + 3, 64, WHITE)
        l:drawText(a.name, 82, y + (70 - hs) / 2, 0.9, 0.9, 0.9, 0.9, FS)
        l:drawTextRight(a.cls .. _L("\231\179\187", 3408), l:getWidth() - 24, y + (70 - hs) / 2, 0.55, 0.55, 0.55, 1, FS)
        return y + 70
    end, EsperPicker.onItem)
    self.list:setOnMouseDoubleClick(self, EsperPicker.choose)
    self.info = EsperInfo:new(self.cx[3], self.top, w - self.cx[3] - 11, bot - self.top)
    self.info:initialise(); self:addChild(self.info)
    -- \230\140\137\233\136\149
    local by = h - 11 - bh
    local function bw(s) return U.width(s) + 52 end
    vButton(self, 11, by, bw(_L("\232\191\148\229\155\158", 2251)), bh, _L("\232\191\148\229\155\158", 2251), EsperPicker.close, "no")
    local x = w - 11 - bw(_L("\233\129\184\230\147\135", 3654))
    self.ok = vButton(self, x, by, bw(_L("\233\129\184\230\147\135", 3654)), bh, _L("\233\129\184\230\147\135", 3654), EsperPicker.choose, "ok")
    x = x - 10 - bw(_L("\233\154\168\230\169\159", 605)); vButton(self, x, by, bw(_L("\233\154\168\230\169\159", 605)), bh, _L("\233\154\168\230\169\159", 605), EsperPicker.onRoll)
    x = x - 10 - bw(_L("\228\184\141\232\166\129\232\182\133\232\131\189\229\138\155", 3655)); vButton(self, x, by, bw(_L("\228\184\141\232\166\129\232\182\133\232\131\189\229\138\155", 3655)), bh, _L("\228\184\141\232\166\129\232\182\133\232\131\189\229\138\155", 3655), EsperPicker.onNone)
    self:fill()
end
function EsperPicker:fill()
    local l = self.list
    l:clear()
    for _, a in ipairs(ES.byTier(self.tier)) do l:addItem(a.name, a) end
    l.selected = 1
    for i, it in ipairs(l.items) do if it.item == self.a then l.selected = i end end
    self.a = l.items[l.selected].item
    l:setYScroll(0); l:ensureVisible(l.selected)
    self.info:set(self.a, self.sub)
end
function EsperPicker:onTier(t) self.tier = t; self.a = nil; self:fill() end
function EsperPicker:onSub(s) self.sub = s; self.info:set(self.a, s) end
function EsperPicker:onItem(a) self.a = a; self.info:set(a, self.sub) end
function EsperPicker:onRoll()
    self.a, self.sub = ES.roll(TOP)
    self.tier = self.a.t
    self.tiers.selected, self.subs.selected = self.tier, self.sub
    self:fill()
    getSoundManager():playUISound("Esper_dice")
end
function EsperPicker:finish(q, snd)
    ES.pending = q
    self:close()
    savePick()
    getSoundManager():playUISound(snd)
end
function EsperPicker:choose() if self.a then self:finish({ id = self.a.id, sub = self.sub }, "Esper_pick") end end
function EsperPicker:onNone() self:finish(nil, "Esper_pick") end
function EsperPicker:prerender()
    ISPanel.prerender(self)
    self:drawTextCentre(_L("\233\129\184\230\147\135\232\182\133\232\131\189\229\138\155", 3656), self.width / 2, 11, 1, 1, 1, 1, FL)
    local y = self.top - U.height(FM) - 8
    self:drawText(_L("\231\173\137\231\180\154", 3657), self.cx[1], y, 1, 1, 1, 1, FM); self:drawText(_L("\232\182\133\232\131\189\229\138\155", 3503), self.cx[2], y, 1, 1, 1, 1, FM); self:drawText(_L("\232\170\170\230\152\142", 3658), self.cx[3], y, 1, 1, 1, 1, FM)
    self:drawText(_L("\229\176\143\231\180\154", 3659), self.cx[1], self.subY, 1, 1, 1, 1, FM)
    for i, s in ipairs(self.note) do self:drawText(s, self.cx[1], self.noteY + (i - 1) * U.height(FS), 0.55, 0.55, 0.55, 1, FS) end
end
function EsperPicker:close() self:setVisible(false); self:removeFromUIManager(); ES.picker = nil; if self.done then self.done() end end
function ES.openPicker(done, tier)
    if ES.picker then ES.picker:close() end
    ES.picker = EsperPicker:new(done, tier)
    ES.picker:initialise(); ES.picker:addToUIManager(); ES.picker:setAlwaysOnTop(true)
end
function ES.pendingText()
    local q = ES.pending
    local a = q and BY[q.id]
    return a and ES.rankShort(a.t, q.sub) .. " " .. a.name or nil
end

-- ---------------- \230\142\165\229\136\176\229\142\159\231\137\136\231\154\132\233\160\129\233\157\162\228\184\138 ----------------
local P = CharacterCreationProfession
if P and not ES.create0 then
    ES.create0 = { create = P.create, fill = P.populateProfessionList, sel = P.onSelectProf, draw = P.drawProfessionMap, key = P.onKeyRelease, vis = P.setVisible }
end
if P and ES.create0 and not ES.create0.vis then ES.create0.vis = P.setVisible end
if P then
    local O = ES.create0
    local DEFS = {}                              -- \230\136\145\229\138\160\231\154\132\229\155\155\232\161\140\239\188\154\229\174\154\231\190\169 -> \231\173\137\231\180\154
    local function title(self)
        if not self.esperBtn then return end
        local t = Esper.pendingText()
        self.esperBtn:setTitle(t and _L("\232\182\133\232\131\189\229\138\155\239\188\154", 3660) .. t or _L("\232\182\133\232\131\189\229\138\155\239\188\154\231\132\161", 3661))
        local w = max(150, U.width(self.esperBtn.title, FS) + 30)
        self.esperBtn:setWidth(w); self.esperBtn:setX(self.infoBtn:getX() - w - 10)
    end
    -- \233\129\184\229\165\189\228\187\165\229\190\140\239\188\154\231\143\190\229\156\168\231\154\132\232\129\183\230\165\173\230\152\175\227\128\140\232\182\133\232\131\189\229\138\155\232\128\133\227\128\141\231\154\132\232\169\177\239\188\140\232\183\179\229\136\176\229\176\141\230\135\137\231\173\137\231\180\154\233\130\163\228\184\128\232\161\140
    local function after(self)
        title(self)
        local q = ES.pending
        local a = q and BY[q.id]
        if a and ES.profTier and ES.profTier ~= a.t then
            for i, it in ipairs(self.listboxProf.items) do if DEFS[it.item] == a.t then self.listboxProf.selected = i; P.onSelectProf(self, it.item) end end
        end
    end
    local function pick(self, t) Esper.openPicker(function() after(self) end, type(t) == "number" and t or nil) end
    local function addBtn(self)
        local b = self.infoBtn
        self.esperBtn = vButton(self, b:getX() - 160, b:getY(), 150, b:getHeight(), "", function(q) pick(q) end)
        self.esperBtn:setAnchorLeft(false); self.esperBtn:setAnchorRight(true)
        self.esperBtn:setTooltip(_L("\231\181\166\230\150\176\232\167\146\232\137\178\228\184\128\229\128\139\232\182\133\232\131\189\229\138\155\227\128\130\233\129\184\228\187\128\233\186\188\232\129\183\230\165\173\233\131\189\229\143\175\228\187\165\229\184\182\239\188\140\229\146\140\232\129\183\230\165\173\229\138\160\230\136\144\228\184\128\232\181\183\231\148\159\230\149\136", 3662))
        title(self)
    end
    local function shut() return isClient() end                                -- \232\129\175\230\169\159\230\153\130\232\170\176\233\131\189\228\184\141\232\131\189\229\156\168\233\128\153\232\163\161\233\129\184\239\188\136\230\156\141\228\184\187\228\185\159\228\184\128\230\168\163\239\188\140\233\128\178\233\129\138\230\136\178\229\190\140\231\148\168\228\191\174\230\148\185\229\153\168\239\188\137
    P.create = function(self) O.create(self); if shut() then self.esperBtn = nil else addBtn(self) end; self.esperShut = shut() end
    -- \228\184\187\232\143\156\229\150\174\231\154\132\233\160\129\233\157\162\230\152\175\233\128\178\230\156\141\229\139\153\229\153\168\228\185\139\229\137\141\229\176\177\229\187\186\229\165\189\231\154\132\239\188\154\231\156\159\230\173\163\233\161\175\231\164\186\229\135\186\228\190\134\230\153\130\229\134\141\231\156\139\228\184\128\230\172\161\230\152\175\228\184\141\230\152\175\232\129\175\230\169\159\239\188\140\228\184\141\229\176\141\229\176\177\233\135\141\229\187\186\233\130\163\229\185\190\232\161\140
    P.setVisible = function(self, v, j)
        if v and isClient() then Esper.linked() end
        if v and self.listboxProf and self.infoBtn and self.esperShut ~= nil and self.esperShut ~= shut() then
            self.esperShut = shut()
            if self.esperBtn then self:removeChild(self.esperBtn); self.esperBtn = nil end
            if not self.esperShut then addBtn(self) end
            ES.profTier, ES.pending = nil, nil
            self.listboxProf:clear(); self:populateProfessionList(self.listboxProf); self.listboxProf.selected = 1
            if self.listboxProf.items[1] then P.onSelectProf(self, self.listboxProf.items[1].item) end
        end
        return O.vis(self, v, j)
    end
    P.populateProfessionList = function(self, list)
        O.fill(self, list)
        DEFS = {}
        if shut() then return end
        local at = 1                                -- \230\142\146\229\156\168\227\128\140\231\132\161\230\165\173\227\128\141\229\190\140\233\157\162
        for i, it in ipairs(list.items) do if it.item:getType() == CharacterProfession.UNEMPLOYED then at = i end end
        for t = 1, TOP do
            local name = ES.Tiers[t].id .. _L(" \231\180\154\232\182\133\232\131\189\229\138\155\232\128\133", 3663)
            local d = CharacterProfessionDefinition.new(CharacterProfession.UNEMPLOYED, name, COST[t], "", "")
            DEFS[d] = t
            local it = list:insertItem(at + t, name, d)
            if it then it.tooltip = _L("\230\156\137\232\182\133\232\131\189\229\138\155\231\154\132\228\186\186\227\128\130", 3664) .. ES.Tiers[t].id .. _L(" \231\180\154\230\156\137", 3665) .. HAS[t] .. _L("\239\188\140\228\184\128\229\133\177 ", 3666) .. #ES.byTier(t) .. _L(" \231\168\174\232\131\189\229\138\155\229\143\175\228\187\165\233\129\184\239\188\140\233\187\158\228\184\128\228\184\139\230\137\147\233\150\139\233\129\184\230\147\135\233\160\129\233\157\162\239\188\155\230\178\146\230\156\137\233\129\184\231\154\132\232\169\177\239\188\140\233\128\178\233\129\138\230\136\178\230\153\130\233\154\168\230\169\159\231\181\166\228\184\128\231\168\174\227\128\130\230\178\146\230\156\137\232\129\183\230\165\173\230\138\128\232\131\189\227\128\130", 3667) end
        end
    end
    P.onSelectProf = function(self, def)
        O.sel(self, def)
        ES.profTier = DEFS[def]
        savePick()
        -- \229\143\170\230\156\137\231\156\159\231\154\132\233\187\158\229\136\176\229\174\131\230\137\141\230\137\147\233\150\139\233\160\129\233\157\162\227\128\130\233\160\129\233\157\162\229\137\155\229\187\186\229\165\189\230\153\130\233\129\138\230\136\178\230\156\131\232\135\170\229\183\177\233\129\184\231\172\172\228\184\128\232\161\140
        if DEFS[def] and self.listboxProf and self.listboxProf:isMouseOver() and self:isReallyVisible() then pick(self, DEFS[def]) end
    end
    P.drawProfessionMap = function(self, y, item, alt)
        local t = DEFS[item.item]
        if not t then return O.draw(self, y, item, alt) end
        vRow(self, y, item)
        local h = self.itemheight
        U.badgeIcon(self, t, 8, y + (h - 64) / 2)
        self:drawText(item.item:getUIName(), 74, y + (h - self.fontHgt) / 2, 0.9, 0.9, 0.9, 0.9, FS)
        local q = ES.pending
        local a = q and BY[q.id]
        if a and a.t == t then
            local s = ES.rankShort(a.t, q.sub) .. " " .. a.name
            local x = self:getWidth() - 20
            self:drawTextRight(s, x, y + (h - self.fontHgt) / 2, 0.9, 0.9, 0.9, 0.9, FS)
            U.glyph(self, a.g, x - U.width(s) - 40, y + (h - 32) / 2, 32, WHITE)
        end
        self.itemheightoverride[item.item:getUIName()] = h
        return y + h
    end
    P.onKeyRelease = function(self, key)
        if ES.picker then
            if key == Keyboard.KEY_ESCAPE then ES.picker:close() elseif key == Keyboard.KEY_RETURN then ES.picker:choose() end
            return
        end
        return O.key(self, key)
    end
    -- \233\160\129\233\157\162\229\183\178\231\182\147\229\187\186\229\165\189\228\186\134\239\188\136\233\135\141\230\150\176\232\188\137\229\133\165\232\133\179\230\156\172\230\153\130\239\188\137
    if P.instance and P.instance.infoBtn then
        local self = P.instance
        if self.esperBtn then self:removeChild(self.esperBtn); self.esperBtn = nil end
        self.esperShut = shut()
        if not self.esperShut then addBtn(self) end
        self.listboxProf:clear(); self:populateProfessionList(self.listboxProf); self.listboxProf.doDrawItem = P.drawProfessionMap
        self.listboxProf:setOnMouseDownFunction(self, P.onSelectProf); self.listboxProf:setOnMouseDoubleClick(self, P.onSelectProf)
    end
end

-- \233\128\178\229\133\165\230\150\176\228\184\150\231\149\140 / \230\150\176\232\167\146\232\137\178\239\188\154\231\181\166\228\187\150\233\129\184\229\165\189\231\154\132\232\131\189\229\138\155
local function onNew()
    if isClient() then ES.pending, ES.profTier = nil, nil; return end          -- \232\129\175\230\169\159\230\153\130\232\166\129\233\157\160\232\166\186\233\134\146\229\141\183\232\187\184
    local q = ES.pending or ES.profTier and anyOf(ES.profTier) or readPick()
    ES.pending, ES.profTier = nil, nil
    savePick()
    if q and BY[q.id] and BY[q.id].t <= TOP then ES.newPick = q end
end
if ES.createHook then Events.OnNewGame.Remove(ES.createHook) end
ES.createHook = ES.guard(_L("\230\150\176\233\129\138\230\136\178", 3668), onNew)
Events.OnNewGame.Add(ES.createHook)
