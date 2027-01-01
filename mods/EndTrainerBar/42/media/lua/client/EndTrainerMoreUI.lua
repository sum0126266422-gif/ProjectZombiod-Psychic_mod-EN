-- =====================================================================
--  \230\155\180\229\164\154\229\138\159\232\131\189\231\154\132\233\160\129\233\157\162\239\188\154\230\178\153\231\155\146\232\168\173\231\189\174\227\128\129\233\153\132\232\191\145\230\137\190\230\157\177\232\165\191\227\128\129\229\164\150\232\167\128\227\128\129\232\186\171\233\171\148\229\130\183\229\139\162\227\128\129\231\168\174\231\148\176\229\146\140\232\168\173\230\150\189
-- =====================================================================
local ET = EndTrainer
if not ET or not ET.more then return end
local U, M = ET.util, ET.more
local say, warn, data, now, clamp, trim = U.say, U.warn, U.data, U.now, U.clamp, U.trim
local floor, max, min = math.floor, math.max, math.min

local function pages(W, K)
    local C, FS, BTN_H, CX, CW, CY, CB = K.C, K.FS, K.BTN_H, K.CX, K.CW, K.CY, K.CB
    local textW, wrapText = K.textW, K.wrapText
    local GAP = 10

    local function text(l, s, x, y, c, a) l:drawText(s, x, y, c.r, c.g, c.b, a or 1, UIFont.Small) end
    -- \229\164\170\233\149\183\229\176\177\230\136\170\230\150\183\229\138\160\231\156\129\231\149\165\232\153\159
    local function fit(s, w)
        if textW(s) <= w then return s end
        while #s > 1 and textW(s .. "...") > w do s = s:sub(1, #s - 1) end
        return s .. "..."
    end
    local function bar(l, x, y, w, h, frac, good)
        frac = clamp(frac, 0, 1)
        local bad = good and 1 - frac or frac
        l:drawRect(x, y, w, h, 1, C.card.r, C.card.g, C.card.b)
        l:drawRect(x, y, w * frac, h, 0.9, 0.35 + bad * 0.6, 0.8 - bad * 0.45, 0.4 - bad * 0.15)
    end
    -- \228\184\128\230\142\146\229\150\174\233\129\184\230\140\137\233\136\149
    local function radios(self, x, y, w, list, cur, fn)
        local bw = floor((w - (#list - 1) * 8) / #list)
        for i, r in ipairs(list) do
            self:button(x + (i - 1) * (bw + 8), y, bw, r[2], function() fn(r[1]) end, r[3], cur == r[1] and "accent" or nil)
        end
        return y + BTN_H + 8
    end

    -- ================= \231\137\169\229\147\129\231\183\168\232\188\175 =================
    function W:page_itemedit()
        local p = self.player
        local E = M.edit
        local y = CY
        local listW = floor(CW * 0.34)
        local rx, rw = CX + listW + 16, CW - listW - 16
        local rows, lst = E.carried(p), nil
        -- \228\184\138\230\172\161\233\129\184\231\154\132\233\130\132\229\156\168\232\186\171\228\184\138\229\176\177\230\142\165\232\145\151\233\129\184\229\174\131\239\188\140\228\184\141\231\132\182\233\129\184\230\137\139\228\184\138\231\154\132
        local sel = nil
        for _, r in ipairs(rows) do if r.it == E.sel then sel = r.it end end
        sel = sel or rows[1] and rows[1].it
        E.sel = sel

        local function fill(keep)
            local q = ET.skey(trim(self.searches[1] and self.searches[1].box:getText() or ""))
            local out = {}
            for _, r in ipairs(rows) do if q == "" or r.search:find(q, 1, true) then table.insert(out, r) end end
            lst:setRows(out, keep)
            lst.selected = 0
            for i, r in ipairs(out) do if r.it == sel then lst.selected = i end end
        end
        self:searchBox(CX, y, listW, function() fill() end)
        lst = self:list(CX, y + BTN_H + 8, listW, CB - y - BTN_H - 8, 32)
        lst.emptyText = _L("\232\186\171\228\184\138\230\178\146\230\156\137\230\157\177\232\165\191", 1632)
        lst.drawRow = function(l, r, ry, w)
            local tex = r.it:getTex()
            if tex then l:drawTextureScaledAspect2(tex, 6, ry + 3, 26, 26, 1, 1, 1, 1) end
            local ww = r.where ~= "" and textW(r.where) + 10 or 0
            if r.fitW ~= w then r.fitW, r.short = w, fit(r.name, w - 46 - ww) end
            local edited = r.it:hasModData() and (r.it:getModData().ET_edited or r.it:getModData().ET_edit) ~= nil
            text(l, r.short, 38, ry + (l.rowH - FS) / 2, (r.it == sel or edited) and C.accent or C.text)
            if ww > 0 then l:drawTextRight(r.where, w - 8, ry + (l.rowH - FS) / 2, C.dim.r, C.dim.g, C.dim.b, 1, UIFont.Small) end
        end
        lst.onClick = function(r) if r.it ~= sel then E.sel = r.it; self.needRefresh = true end end
        fill()

        -- \232\186\171\228\184\138\231\154\132\230\157\177\232\165\191\232\174\138\228\186\134\239\188\154\230\155\180\230\150\176\229\183\166\233\130\138\231\154\132\229\136\151\232\161\168\239\188\155\233\129\184\228\184\173\231\154\132\230\178\146\228\186\134\229\176\177\233\135\141\230\150\176\233\129\184
        local size, held, look = p:getInventory():getItems():size(), p:getPrimaryHandItem(), now() + 700
        self.pageRender = function(win)
            if now() < look then return end
            look = now() + 700
            local n, h = p:getInventory():getItems():size(), p:getPrimaryHandItem()
            if n == size and h == held then return end
            if h ~= held and h then E.sel = h; win.needRefresh = true; return end
            size, held = n, h
            rows = E.carried(p)
            local still = false
            for _, r in ipairs(rows) do if r.it == sel then still = true end end
            if still then fill(true) else win.needRefresh = true end
        end
        self.hint = _L("\233\187\158\229\183\166\233\130\138\228\187\187\228\189\149\228\184\128\230\168\163\230\157\177\232\165\191\229\176\177\232\131\189\230\148\185\239\188\140\228\184\141\231\148\168\229\133\136\230\139\191\229\156\168\230\137\139\228\184\138\227\128\130\230\148\185\231\154\132\229\143\170\230\152\175\233\128\153\228\184\128\228\187\182\239\188\140\232\174\128\230\170\148\229\190\140\233\130\132\229\156\168\227\128\130", 1633)
        if not sel then self:label(_L("\232\186\171\228\184\138\230\178\146\230\156\137\230\157\177\232\165\191", 1632), rx, y + 10); return end

        -- \229\143\179\228\184\138\239\188\154\232\178\188\229\156\150\227\128\129\229\144\141\229\173\151
        local icon = BTN_H * 2 + 6
        local nx = rx + icon + 12
        local bw = 76
        local nameBox = self:entry(nx, y, rw - icon - 12 - bw - 8, sel:getDisplayName())
        self:button(rx + rw - bw, y, bw, _L("\230\148\185\229\144\141", 847), function()
            local n = trim(nameBox:getText())
            if n == "" then return end
            E.rename(sel, n)
            say(p, _L("\230\148\185\229\144\141\231\130\186\239\188\154", 1634) .. n)
            self.needRefresh = true
        end, _L("\231\181\166\233\128\153\228\187\182\230\157\177\232\165\191\232\181\183\229\128\139\229\144\141\229\173\151", 1635), "accent")
        self:grid(y + BTN_H + 6, {
            { _L("\228\191\174\229\165\189", 1636), function() ET.repairItem(sel); self.needRefresh = true end, _L("\232\128\144\228\185\133\228\191\174\230\187\191\239\188\140\229\136\128\229\136\131\231\163\168\229\136\169", 1637), "accent" },
            { _L("\232\164\135\232\163\189\228\184\128\228\187\182", 1638), function() ET.duplicateHeld(p, sel) end, _L("\233\128\163\229\144\141\229\173\151\227\128\129\230\148\185\233\129\142\231\154\132\230\149\184\229\128\188\227\128\129\233\133\141\228\187\182\227\128\129\229\173\144\229\189\136\228\184\128\232\181\183\232\164\135\232\163\189\239\188\155\229\140\133\232\163\161\231\154\132\230\157\177\232\165\191\228\185\159\228\184\128\232\181\183\232\164\135\232\163\189", 1639) },
            { _L("\232\174\138\229\155\158\229\142\159\230\168\163", 1640), function() E.reset(sel); say(p, _L("\232\174\138\229\155\158\229\142\159\228\190\134\231\154\132\230\149\184\229\128\188\228\186\134", 1641)); self.needRefresh = true end, _L("\229\144\141\229\173\151\229\146\140\228\184\139\233\157\162\231\154\132\230\149\184\229\128\188\229\133\168\233\131\168\232\174\138\229\155\158\233\129\138\230\136\178\229\142\159\228\190\134\231\154\132", 1642) },
        }, 3, nx, rw - icon - 12)
        local headY = y
        y = y + icon + 14

        -- \230\149\184\229\128\188\239\188\154\229\133\169\229\136\151
        local list = E.of(sel)
        local lcol = 0
        for _, f in ipairs(list) do lcol = max(lcol, textW(f.name)) end
        lcol = lcol + 10
        local cols = rw >= (lcol + BTN_H * 2 + 60) * 2 + 12 and 2 or 1
        local cw = floor((rw - (cols - 1) * 12) / cols)
        for i, f in ipairs(list) do
            local c, r = (i - 1) % cols, floor((i - 1) / cols)
            self:stepper(rx + c * (cw + 12), y + r * (BTN_H + 6), cw, f.name, function() return E.get(sel, f.id) end,
                function(v) return E.set(sel, f.id, v) end, f.step, f.mn, nil, nil, f.hint, lcol)
        end
        y = y + math.ceil(#list / cols) * (BTN_H + 6) + 6
        if instanceof(sel, "HandWeapon") then self:label(_L("\230\173\166\229\153\168\231\154\132\233\135\141\233\135\143\233\129\138\230\136\178\229\175\171\230\173\187\228\186\134\239\188\140\230\148\185\228\184\141\228\186\134\227\128\130", 1643), rx, y) end

        local render = self.pageRender
        local tex = sel:getTex()
        self.pageRender = function(win)
            win:drawRect(rx, headY, icon, icon, 1, C.card.r, C.card.g, C.card.b)
            if tex then win:drawTextureScaledAspect2(tex, rx + 4, headY + 4, icon - 8, icon - 8, 1, 1, 1, 1) end
            render(win)
        end
    end

    -- ================= \230\178\153\231\155\146\232\168\173\231\189\174 =================
    -- \229\138\160\230\184\155\228\184\128\230\170\148\229\138\160\229\164\154\229\176\145\239\188\154\230\149\184\232\182\138\229\164\167\230\173\165\229\173\144\232\182\138\229\164\167
    local function stepOf(r, v, dir)
        local a = math.abs(v)
        if dir < 0 then a = a - 0.0001 end
        if r.kind == "integer" then
            local span = r.mx - r.mn
            if span <= 30 then return 1 end
            if span <= 200 then return 5 end
            return a < 30 and 1 or a < 200 and 10 or a < 2000 and 50 or 100
        end
        if r.mx <= 1 then return 0.05 end
        return a < 2 and 0.1 or a < 10 and 0.5 or a < 100 and 5 or 50
    end

    function W:page_sandbox()
        local p = self.player
        local cats = M.sbCats()
        local g = ET.gconf()
        if M.sbCat == nil then M.sbCat = 2 end
        local cat = cats[M.sbCat]
        local y = CY
        local bw = max(textW(_L("\230\129\162\229\190\169\233\128\153\228\184\128\233\161\158", 1644)), textW(_L("\229\133\168\233\131\168\230\129\162\229\190\169", 1645))) + 26
        local lst, box, sel = nil, nil, M.sbSel

        local function fill()
            local q = ET.skey(trim(self.searches[1] and self.searches[1].box:getText() or ""))
            local rows = {}
            if q ~= "" then
                for _, c in ipairs(cats) do for _, r in ipairs(c.rows) do if r.search:find(q, 1, true) then table.insert(rows, r) end end end
            elseif cat then rows = cat.rows
            else rows = M.sbChanged() end
            lst:setRows(rows)
            for i, r in ipairs(rows) do if r == sel then lst.selected = i; lst:ensureVisible(i) end end
            self.statusRight = #rows .. _L(" \233\160\133", 72)
        end
        self:searchBox(CX, y, CW - bw * 2 - GAP * 2, fill)
        self:button(CX + CW - bw * 2 - GAP, y, bw, _L("\230\129\162\229\190\169\233\128\153\228\184\128\233\161\158", 1644), function()
            local n = M.sbRestore(cat and cat.rows or M.sbChanged())
            say(p, n > 0 and (_L("\230\129\162\229\190\169\228\186\134 ", 1646) .. n .. _L(" \233\160\133", 72)) or _L("\233\128\153\228\184\128\233\161\158\230\178\146\230\156\137\230\148\185\233\129\142", 1647))
        end, _L("\230\138\138\229\183\166\233\130\138\233\129\184\228\184\173\231\154\132\233\128\153\228\184\128\233\161\158\230\148\185\229\155\158\228\189\160\229\139\149\230\137\139\228\185\139\229\137\141\231\154\132\230\168\163\229\173\144", 1648))
        self:button(CX + CW - bw, y, bw, _L("\229\133\168\233\131\168\230\129\162\229\190\169", 1645), function()
            local n = M.sbRestore()
            say(p, n > 0 and (_L("\230\129\162\229\190\169\228\186\134 ", 1646) .. n .. _L(" \233\160\133\239\188\140\229\146\140\233\150\139\229\177\128\230\153\130\228\184\128\230\168\163", 1649)) or _L("\233\130\132\230\178\146\230\156\137\230\148\185\233\129\142\228\187\187\228\189\149\232\168\173\231\189\174", 1650))
        end, _L("\230\137\128\230\156\137\230\148\185\233\129\142\231\154\132\232\168\173\231\189\174\233\131\189\230\148\185\229\155\158\233\150\139\229\177\128\230\153\130\231\154\132\230\168\163\229\173\144", 1651), "confirm")
        y = y + BTN_H + GAP

        -- \229\183\166\239\188\154\229\136\134\233\161\158
        local catW = floor(CW * 0.17)
        local rx, rw = CX + catW + GAP, CW - catW - GAP
        local cl = self:list(CX, y, catW, CB - y, FS + 14)
        local cr = { { name = _L("* \230\148\185\233\129\142\231\154\132", 1652), id = 0 } }
        for i, c in ipairs(cats) do table.insert(cr, { name = c.name, id = i, n = #c.rows }) end
        cl:setRows(cr)
        for i, r in ipairs(cr) do if r.id == M.sbCat then cl.selected = i end end
        cl.drawRow = function(l, r, ry, w)
            local n = r.n
            if r.id == 0 then n = 0; for _ in pairs(g.sandbox or {}) do n = n + 1 end end
            text(l, r.name, 10, ry + (l.rowH - FS) / 2, r.id == 0 and C.accent or C.text)
            l:drawTextRight(tostring(n), w - 8, ry + (l.rowH - FS) / 2, C.dim.r, C.dim.g, C.dim.b, 1, UIFont.Small)
        end
        cl.onClick = function(r) M.sbCat = r.id; M.sbSel = nil; self.needRefresh = true end

        -- \233\128\153\228\184\128\233\161\158\231\154\132\229\191\171\230\141\183\230\140\137\233\136\149
        local first = {}
        if cat then for _, r in ipairs(cat.rows) do first[r.id] = r end end
        local function quick(label, list)
            local lw = textW(label) + 12
            self:label(label, rx, y + (BTN_H - FS) / 2)
            local w = floor((rw - lw - (#list - 1) * 8) / #list)
            for i, b in ipairs(list) do
                self:button(rx + lw + (i - 1) * (w + 8), y, w, fit(b[1], w - 10), function() b[2](); self.needRefresh = true end, b[3], b[4] and "accent" or nil)
            end
            y = y + BTN_H + 8
        end
        if first["ZombieLore.Speed"] then
            local r, list = first["ZombieLore.Speed"], {}
            local cur = M.sbGet(r.id)
            for i, v in ipairs(r.vals) do
                table.insert(list, { v, function() M.sbSet(r, i); say(p, _L("\230\174\173\229\177\141\233\128\159\229\186\166\239\188\154", 1653) .. v) end, _L("\233\153\132\232\191\145\231\154\132\230\174\173\229\177\141\233\166\172\228\184\138\232\174\138\239\188\140\228\187\165\229\190\140\229\136\183\231\154\132\228\185\159\230\152\175\233\128\153\229\128\139\233\128\159\229\186\166", 1654), cur == i })
            end
            quick(_L("\230\174\173\229\177\141\233\128\159\229\186\166", 1655), list)
        elseif first.FoodLootNew then
            local loot = {}
            for _, r in ipairs(cat.rows) do if r.id:find("LootNew$") or r.id == "SkillBookLoot" or r.id == "RecipeResourceLoot" then table.insert(loot, r) end end
            local list = {}
            for _, k in ipairs({ { _L("\229\185\190\228\185\142\230\178\146\230\156\137", 1656), 0.05 }, { _L("\229\190\136\229\176\145", 1657), 0.3 }, { _L("\230\153\174\233\128\154", 1658), 1 }, { _L("\229\190\136\229\164\154", 1659), 2 }, { _L("\230\187\191\229\156\176\233\131\189\230\152\175", 1660), 4 } }) do
                local on = true
                for _, r in ipairs(loot) do if math.abs(M.sbGet(r.id) - k[2]) > 0.001 then on = false end end
                table.insert(list, { k[1], function()
                    for _, r in ipairs(loot) do M.sbSet(r, k[2]) end
                    say(p, _L("\230\136\176\229\136\169\229\147\129\239\188\154", 1661) .. k[1])
                end, _L("\230\137\128\230\156\137\231\168\174\233\161\158\231\154\132\230\136\176\229\136\169\229\147\129\228\184\128\232\181\183\232\168\173\230\136\144 ", 1662) .. M.sbText({ kind = "double" }, k[2]) .. _L(" \229\128\141\239\188\136\229\143\170\229\189\177\233\159\191\233\130\132\230\178\146\231\191\187\233\129\142\231\154\132\230\171\131\229\173\144\239\188\137", 1663), on })
            end
            quick(_L("\230\136\176\229\136\169\229\147\129", 1664), list)
        elseif first["MultiplierConfig.Global"] then
            local r, tg = first["MultiplierConfig.Global"], first["MultiplierConfig.GlobalToggle"]
            local list = {}
            for _, k in ipairs({ 0.5, 1, 2, 5, 10, 50 }) do
                table.insert(list, { "\195\151" .. M.sbText({ kind = "double" }, k), function()
                    if tg then M.sbSet(tg, true) end
                    M.sbSet(r, k)
                    say(p, _L("\229\133\168\233\131\168\230\138\128\232\131\189\231\182\147\233\169\151 \195\151", 1665) .. M.sbText(r))
                end, _L("\230\137\128\230\156\137\230\138\128\232\131\189\231\154\132\231\182\147\233\169\151\233\131\189\228\185\152\233\128\153\229\128\139\229\128\141\230\149\184", 1666), M.sbGet(r.id) == k and (not tg or M.sbGet(tg.id) == true) })
            end
            quick(_L("\231\182\147\233\169\151\229\128\141\231\142\135", 1667), list)
        end

        -- \229\143\179\239\188\154\230\175\143\228\184\128\233\160\133
        local botH = FS * 3 + BTN_H + 26
        local by = CB - botH
        local valW = min(330, floor(rw * 0.42))
        lst = self:list(rx, y, rw, by - y - 8, FS + 14)
        lst.emptyText = cat and _L("\230\178\146\230\156\137\231\172\166\229\144\136\231\154\132\232\168\173\231\189\174", 1668) or _L("\233\130\132\230\178\146\230\156\137\230\148\185\233\129\142\228\187\187\228\189\149\232\168\173\231\189\174", 1650)
        lst.drawRow = function(l, r, ry, w)
            local ty = ry + (l.rowH - FS) / 2
            local changed = g.sandbox and g.sandbox[r.id] ~= nil
            local v = M.sbGet(r.id)
            text(l, fit(r.name, w - valW - 24), 12, ty, changed and C.accent or C.text)
            if r.kind == "boolean" then
                local tw, th = 38, 18
                local tx, tty = w - tw - 14, ry + (l.rowH - th) / 2
                if v then
                    l:drawRect(tx, tty, tw, th, 1, C.accent.r, C.accent.g, C.accent.b)
                    l:drawRect(tx + tw - th + 3, tty + 3, th - 6, th - 6, 1, 1, 1, 1)
                else
                    l:drawRect(tx, tty, tw, th, 1, 0.25, 0.26, 0.3)
                    l:drawRect(tx + 3, tty + 3, th - 6, th - 6, 1, 0.6, 0.62, 0.66)
                end
                return
            end
            local vx = w - valW
            for _, bx in ipairs({ vx, w - 36 }) do l:drawRect(bx, ry + 4, 30, l.rowH - 9, 1, 0.2, 0.21, 0.25) end
            l:drawTextCentre("-", vx + 15, ty, C.text.r, C.text.g, C.text.b, 1, UIFont.Small)
            l:drawTextCentre("+", w - 21, ty, C.text.r, C.text.g, C.text.b, 1, UIFont.Small)
            local c = changed and C.accent or C.text
            l:drawTextCentre(fit(M.sbText(r, v), valW - 78), vx + (valW - 6) / 2, ty, c.r, c.g, c.b, 1, UIFont.Small)
        end
        local function sync() if sel and box then box:setText(sel.kind == "enum" and "" or sel.kind == "boolean" and "" or M.sbText(sel)) end end
        lst.onClick = function(r, x)
            sel = r; M.sbSel = r
            local w = lst:innerW()
            local v = M.sbGet(r.id)
            if r.kind == "boolean" then
                if x >= w - 70 then M.sbSet(r, not v) end
            else
                local dir = x >= w - 40 and 1 or (x >= w - valW and x < w - valW + 36) and -1 or 0
                if dir ~= 0 then
                    if r.kind == "enum" then M.sbSet(r, v + dir)
                    else
                        local s = stepOf(r, v, dir)
                        M.sbSet(r, floor((v + dir * s) * 100 + 0.5) / 100)
                    end
                end
            end
            sync()
        end

        -- \228\184\139\239\188\154\232\170\170\230\152\142 + \231\155\180\230\142\165\232\188\184\229\133\165
        local ey = by + FS * 3 + 16
        box = self:entry(rx + 12, ey, 130, "")
        self:button(rx + 150, ey, textW(_L("\232\168\173\230\136\144\233\128\153\229\128\139\230\149\184", 1669)) + 26, _L("\232\168\173\230\136\144\233\128\153\229\128\139\230\149\184", 1669), function()
            if not sel then warn(p, _L("\229\133\136\229\156\168\228\184\138\233\157\162\233\187\158\228\184\128\233\160\133", 1670)); return end
            if sel.kind == "enum" or sel.kind == "boolean" then warn(p, _L("\233\128\153\228\184\128\233\160\133\231\155\180\230\142\165\231\148\168\229\143\179\233\130\138\231\154\132\230\140\137\233\136\149\230\148\185", 1671)); return end
            local v = tonumber(trim(box:getText()))
            if not v then warn(p, _L("\232\171\139\232\188\184\229\133\165\230\149\184\229\173\151", 1672)); return end
            M.sbSet(sel, v); sync()
        end, _L("\230\138\138\232\188\184\229\133\165\230\161\134\232\163\161\231\154\132\230\149\184\229\173\151\231\148\168\229\156\168\233\129\184\228\184\173\231\154\132\233\128\153\228\184\128\233\160\133\228\184\138", 1673), "accent")
        local dx = rx + 150 + textW(_L("\232\168\173\230\136\144\233\128\153\229\128\139\230\149\184", 1669)) + 36
        self:button(dx, ey, textW(_L("\233\129\138\230\136\178\233\187\152\232\170\141\229\128\188", 1674)) + 26, _L("\233\129\138\230\136\178\233\187\152\232\170\141\229\128\188", 1674), function()
            if sel then M.sbSet(sel, sel.def); sync() else warn(p, _L("\229\133\136\229\156\168\228\184\138\233\157\162\233\187\158\228\184\128\233\160\133", 1670)) end
        end, _L("\233\128\153\228\184\128\233\160\133\230\148\185\230\136\144\233\129\138\230\136\178\232\135\170\229\183\177\231\154\132\233\187\152\232\170\141\229\128\188", 1675))
        dx = dx + textW(_L("\233\129\138\230\136\178\233\187\152\232\170\141\229\128\188", 1674)) + 36
        self:button(dx, ey, textW(_L("\230\148\185\229\155\158\229\142\187", 1676)) + 26, _L("\230\148\185\229\155\158\229\142\187", 1676), function()
            if not sel then warn(p, _L("\229\133\136\229\156\168\228\184\138\233\157\162\233\187\158\228\184\128\233\160\133", 1670)); return end
            if g.sandbox and g.sandbox[sel.id] ~= nil then M.sbSet(sel, g.sandbox[sel.id]); sync() else say(p, _L("\233\128\153\228\184\128\233\160\133\230\178\146\230\156\137\230\148\185\233\129\142", 1677)) end
        end, _L("\233\128\153\228\184\128\233\160\133\230\129\162\229\190\169\230\136\144\228\189\160\229\139\149\230\137\139\228\185\139\229\137\141\231\154\132\230\168\163\229\173\144", 1678))
        self.pageRender = function(win)
            win:drawRect(rx, by, rw, botH, 1, C.card.r, C.card.g, C.card.b)
            if not sel then
                text(win, _L("\233\187\158\228\184\128\232\161\140\231\156\139\232\170\170\230\152\142\227\128\130\229\133\169\233\130\138\231\154\132 - + \231\155\180\230\142\165\230\148\185\239\188\155\230\149\184\229\173\151\228\185\159\229\143\175\228\187\165\229\156\168\228\184\139\233\157\162\232\188\184\229\133\165\227\128\130", 1679), rx + 12, by + 8, C.dim)
                text(win, _L("\230\148\185\229\139\149\230\156\131\232\183\159\232\145\151\233\128\153\229\128\139\229\173\152\230\170\148\228\184\128\232\181\183\228\191\157\229\173\152\239\188\140\230\169\153\232\137\178\231\154\132\230\152\175\230\148\185\233\129\142\231\154\132\227\128\130", 1680), rx + 12, by + 10 + FS, C.dim)
                return
            end
            text(win, sel.name .. _L("\239\188\154", 916) .. M.sbText(sel), rx + 12, by + 8, C.text)
            local w1 = M.sbWhen(sel.id)
            text(win, w1, rx + rw - textW(w1) - 12, by + 8, w1 == _L("\233\166\172\228\184\138\231\148\159\230\149\136", 1497) and C.good or C.accent)
            local old = g.sandbox and g.sandbox[sel.id]
            local tip = sel.tip ~= "" and sel.tip or _L("\239\188\136\233\129\138\230\136\178\230\178\146\230\156\137\229\175\171\232\170\170\230\152\142\239\188\137", 1681)
            if old ~= nil then tip = _L("\229\142\159\228\190\134\230\152\175\227\128\140", 1682) .. M.sbText(sel, old) .. _L("\227\128\141\227\128\130", 1683) .. tip end
            if sel.wrapped ~= tip then sel.wrapped = tip; sel.lines = wrapText(tip, rw - 24) end
            for i = 1, 2 do if sel.lines[i] then text(win, (i == 2 and sel.lines[3]) and (fit(sel.lines[2], rw - 60) .. "...") or sel.lines[i], rx + 12, by + 8 + i * (FS + 1), C.dim) end end
        end
        fill(); sync()
    end

    -- ================= \233\153\132\232\191\145\230\137\190\230\157\177\232\165\191 =================
    function W:page_find()
        local p = self.player
        local F = M.find
        local y = CY
        local lst, cl, sl
        local sel, spot = F.sel, nil

        local function shown()
            local q = ET.skey(trim(self.searches[1] and self.searches[1].box:getText() or ""))
            local rows = {}
            for _, r in ipairs(F.list) do
                if r.n > 0 and (F.cat == "all" or r.group == F.cat) and (q == "" or r.search:find(q, 1, true)) then table.insert(rows, r) end
            end
            return rows
        end
        local function fillSpots()
            local rows = {}
            -- \229\144\140\228\184\128\229\128\139\230\171\131\229\173\144\232\163\161\231\154\132\229\144\136\230\136\144\228\184\128\232\161\140
            local seen = {}
            if sel then
                for _, s in ipairs(sel.spots) do
                    if not s.gone then
                        local k = s.cont or (s.kind .. s.x .. "," .. s.y .. "," .. s.z)
                        if seen[k] then seen[k].same = seen[k].same + 1
                        else s.same = 1; seen[k] = s; table.insert(rows, s) end
                    end
                end
            end
            sl:setRows(rows, true)
            spot = rows[1]
            for i, s in ipairs(rows) do if s == F.spot then spot = s; sl.selected = i end end
            if spot ~= F.spot then sl.selected = spot and 1 or 0; F.spot = spot end
        end
        local function fill(keep)
            local rows = shown()
            lst:setRows(rows, keep)
            lst.selected = 0
            for i, r in ipairs(rows) do if r == sel then lst.selected = i end end
            local count = { all = 0 }
            for _, r in ipairs(F.list) do if r.n > 0 then count[r.group] = (count[r.group] or 0) + 1; count.all = count.all + 1 end end
            local cr = { { id = "all", name = _L("\229\133\168\233\131\168", 911), n = count.all } }
            if F.groups then
                local gs = {}
                for id, gr in pairs(F.groups) do if count[id] then table.insert(gs, { id = id, name = gr.name, n = count[id], o = gr.order }) end end
                table.sort(gs, function(a, b) return a.o < b.o end)
                for _, gr in ipairs(gs) do table.insert(cr, gr) end
            end
            cl:setRows(cr, true)
            cl.selected = 1
            for i, r in ipairs(cr) do if r.id == F.cat then cl.selected = i end end
            fillSpots()
        end

        -- \231\172\172\228\184\128\232\161\140\239\188\154\230\144\156\231\180\162\227\128\129\231\175\132\229\156\141\227\128\129\233\135\141\230\150\176\230\137\190
        local rbw, tgW, goW = 58, textW(_L("\230\178\146\231\191\187\233\129\142\231\154\132\228\185\159\231\174\151", 1684)) + 74, textW(_L("\233\135\141\230\150\176\230\137\190", 1685)) + 26
        local sw = CW - goW - tgW - (rbw + 6) * 3 - textW(_L("\230\160\188\229\133\167", 1686)) - GAP * 3 - 8
        self:searchBox(CX, y, sw, function() fill() end)
        local x = CX + sw + GAP
        for _, r in ipairs({ 15, 30, 60 }) do
            self:button(x, y, rbw, tostring(r), function() F.start(p, r); self.needRefresh = true end, _L("\230\137\190 ", 1687) .. r .. _L(" \230\160\188\228\187\165\229\133\167\231\154\132", 1688), F.radius == r and "accent" or nil)
            x = x + rbw + 6
        end
        self:label(_L("\230\160\188\229\133\167", 1686), x, y + (BTN_H - FS) / 2); x = x + textW(_L("\230\160\188\229\133\167", 1686)) + 8 + GAP
        self:toggle(x, y, tgW, _L("\230\178\146\231\191\187\233\129\142\231\154\132\228\185\159\231\174\151", 1684), function() return F.unopened end, function(v) F.unopened = v; F.start(p) end,
            _L("\230\178\146\230\137\147\233\150\139\233\129\142\231\154\132\230\171\131\229\173\144\239\188\140\229\133\136\230\140\137\233\129\138\230\136\178\232\166\143\229\137\135\231\148\159\230\136\144\232\163\161\233\157\162\231\154\132\230\157\177\232\165\191\229\134\141\231\174\151\233\128\178\228\190\134\239\188\136\229\146\140\228\189\160\232\166\170\230\137\139\230\137\147\233\150\139\228\184\128\230\168\163\239\188\137", 1689))
        self:button(CX + CW - goW, y, goW, _L("\233\135\141\230\150\176\230\137\190", 1685), function() F.start(p) end, _L("\230\140\137\228\189\160\231\143\190\229\156\168\231\154\132\228\189\141\231\189\174\229\134\141\230\137\190\228\184\128\233\129\141", 1690), "accent")
        y = y + BTN_H + GAP

        local catW, detW = floor(CW * 0.17), floor(CW * 0.33)
        local mx, mw = CX + catW + GAP, CW - catW - detW - GAP * 2
        local dx = CX + CW - detW
        cl = self:list(CX, y, catW, CB - y, FS + 14)
        cl.drawRow = function(l, r, ry, w)
            text(l, r.name, 10, ry + (l.rowH - FS) / 2, r.id == F.cat and C.accent or C.text)
            l:drawTextRight(tostring(r.n), w - 8, ry + (l.rowH - FS) / 2, C.dim.r, C.dim.g, C.dim.b, 1, UIFont.Small)
        end
        cl.onClick = function(r) F.cat = r.id; fill() end

        local allH = BTN_H + 8
        local cell = max(72, FS * 3 + 16)
        lst = self:list(mx, y, mw, CB - y - allH, cell + FS + 4)
        lst.cellW = cell + 6
        lst.emptyText = F.busy and _L("\230\173\163\229\156\168\230\137\190...", 1691) or _L("\230\178\146\230\156\137\231\172\166\229\144\136\231\154\132\230\157\177\232\165\191", 1692)
        lst.drawCell = function(l, r, cx, cy, w, h)
            local icon = min(w - 20, h - FS - 12)
            local tex = r.e and ET.itemTexture(r.e)
            if tex then l:drawTextureScaledAspect2(tex, cx + (w - icon) / 2, cy + 5, icon, icon, 1, 1, 1, 1) end
            if r.fitW ~= w then r.fitW, r.short = w, fit(r.name, w - 6) end
            l:drawTextCentre(r.short, cx + w / 2, cy + h - FS - 2, C.text.r, C.text.g, C.text.b, 1, UIFont.Small)
            if r.n > 1 then
                local t = tostring(r.n)
                local tw = textW(t)
                l:drawRect(cx + w - tw - 8, cy + 2, tw + 6, FS - 2, 0.75, 0, 0, 0)
                l:drawText(t, cx + w - tw - 5, cy, C.accent.r, C.accent.g, C.accent.b, 1, UIFont.Small)
            end
        end
        lst.onClick = function(r) sel = r; F.sel = r; F.spot = nil; fillSpots() end
        lst.onDouble = function(r) sel = r; F.sel = r; F.take(p, { r }, 1) end
        lst.onHover = function(r) self.hint = r.name .. "   \195\151" .. r.n .. _L("   \233\155\153\230\147\138\230\139\191\228\184\128\229\128\139", 1693) end
        self:button(mx, CB - BTN_H, mw, _L("\230\138\138\229\136\151\229\135\186\228\190\134\231\154\132\229\133\168\233\131\168\230\139\191\228\190\134", 1694), function()
            local rows, n = shown(), 0
            for _, r in ipairs(rows) do n = n + r.n end
            if n == 0 then warn(p, _L("\229\136\151\232\161\168\230\152\175\231\169\186\231\154\132", 781)); return end
            F.take(p, rows)
        end, _L("\231\149\182\229\137\141\229\136\134\233\161\158 + \230\144\156\231\180\162\231\181\144\230\158\156\232\163\161\231\154\132\230\157\177\232\165\191\239\188\140\229\133\168\233\131\168\230\139\191\233\129\142\228\190\134\239\188\136\230\140\137\227\128\140\229\133\168\233\131\168\231\137\169\229\147\129\227\128\141\233\160\129\231\154\132\232\168\173\231\189\174\230\148\190\232\131\140\229\140\133\230\136\150\232\133\179\228\184\139\239\188\137", 1695))

        -- \229\143\179\239\188\154\233\129\184\228\184\173\231\154\132\230\157\177\232\165\191\233\131\189\229\156\168\229\147\170
        local ry = y + FS * 2 + 26
        local bh = (BTN_H + 8) * 4 + FS + 10
        sl = self:list(dx, ry, detW, CB - ry - bh - 4, FS + 12)
        sl.emptyText = _L("\229\183\166\233\130\138\233\129\184\228\184\128\230\168\163\230\157\177\232\165\191", 1696)
        sl.drawRow = function(l, s, r0, w)
            local ty = r0 + (l.rowH - FS) / 2
            text(l, fit(F.where(p, s), w - 56), 8, ty, C.text)
            if s.same and s.same > 1 then l:drawTextRight("\195\151" .. s.same, w - 8, ty, C.accent.r, C.accent.g, C.accent.b, 1, UIFont.Small) end
        end
        sl.onClick = function(s) spot = s; F.spot = s end
        sl.onDouble = function(s) F.goTo(p, s) end
        local by = CB - bh + 4
        by = self:grid(by, {
            { _L("\230\139\191 1 \229\128\139", 1697), function() if sel then F.take(p, { sel }, 1) else warn(p, _L("\229\133\136\233\129\184\228\184\128\230\168\163\230\157\177\232\165\191", 1698)) end end, _L("\233\154\148\231\169\186\230\139\191\230\156\128\232\191\145\231\154\132\228\184\128\229\128\139", 1699), "accent" },
            { _L("\229\133\168\233\131\168\230\139\191\228\190\134", 1700), function() if sel then F.take(p, { sel }) else warn(p, _L("\229\133\136\233\129\184\228\184\128\230\168\163\230\157\177\232\165\191", 1698)) end end, _L("\230\137\128\230\156\137\229\156\176\230\150\185\231\154\132\233\128\153\231\168\174\230\157\177\232\165\191\233\131\189\230\139\191\233\129\142\228\190\134", 1701), "accent" },
            { _L("\230\140\135\232\183\175", 1702), function() if sel then F.mark(p, sel); self:close() else warn(p, _L("\229\133\136\233\129\184\228\184\128\230\168\163\230\157\177\232\165\191", 1698)) end end, _L("\231\174\173\233\160\173\230\140\135\229\144\145\230\156\128\232\191\145\231\154\132\228\184\128\229\128\139\239\188\140\230\156\137\233\128\153\230\157\177\232\165\191\231\154\132\229\156\176\230\150\185\233\131\189\231\149\171\229\156\136", 1703) },
            { _L("\229\130\179\233\128\129\233\129\142\229\142\187", 1704), function() if spot then F.goTo(p, spot) else warn(p, _L("\229\133\136\233\129\184\228\184\128\229\128\139\229\156\176\230\150\185", 1705)) end end, _L("\229\130\179\233\128\129\229\136\176\228\184\138\233\157\162\233\129\184\228\184\173\231\154\132\233\130\163\229\128\139\229\156\176\230\150\185\230\151\129\233\130\138\239\188\136\228\185\159\229\143\175\228\187\165\233\155\153\230\147\138\239\188\137", 1706) },
        }, 2, dx, detW)
        self:label(_L("\230\149\180\231\144\134\239\188\154\232\186\171\228\184\138\231\154\132\230\157\177\232\165\191\230\148\190\233\128\178\233\153\132\232\191\145\231\154\132\231\174\177\229\173\144", 1707), dx, by - 2)
        by = by + FS + 4
        self:grid(by, {
            { _L("\229\144\140\230\172\190\230\148\190\228\184\128\232\181\183", 1708), function() ET.stackNearby(p, 7, false) end, _L("7 \230\160\188\229\133\167\231\154\132\231\174\177\229\173\144\232\163\161\229\183\178\231\182\147\230\156\137\229\144\140\230\168\163\231\154\132\230\157\177\232\165\191\239\188\140\229\176\177\230\138\138\232\186\171\228\184\138\231\154\132\228\185\159\230\148\190\233\128\178\229\142\187\239\188\136\230\148\182\232\151\143\231\154\132\227\128\129\229\191\171\230\141\183\230\172\132\228\184\138\231\154\132\227\128\129\231\169\191\232\145\151\230\139\191\232\145\151\231\154\132\228\184\141\229\139\149\239\188\137", 1709) },
            { _L("\229\144\140\233\161\158\230\148\190\228\184\128\232\181\183", 1710), function() ET.stackNearby(p, 7, true) end, _L("\230\178\146\230\156\137\229\144\140\230\172\190\231\154\132\239\188\140\229\176\177\230\148\190\233\128\178\232\163\157\232\145\151\229\144\140\228\184\128\233\161\158\230\157\177\232\165\191\231\154\132\231\174\177\229\173\144", 1711) },
        }, 2, dx, detW)

        if not F.busy and (not F.at or now() - F.at > 180000 or (p:getX() - F.cx) ^ 2 + (p:getY() - F.cy) ^ 2 > 225) then F.start(p); sel = nil end
        self.pageRender = function(win)
            if F.busy then
                self.statusRight = _L("\230\173\163\229\156\168\230\137\190... ", 1712) .. floor(F.done * 100) .. "%"
                lst.emptyText = _L("\230\173\163\229\156\168\230\137\190... ", 1712) .. floor(F.done * 100) .. "%"
            elseif F.fresh then
                F.fresh = false
                lst.emptyText = _L("\230\178\146\230\156\137\231\172\166\229\144\136\231\154\132\230\157\177\232\165\191", 1692)
                if sel and sel ~= F.sel then sel = F.sel end
                fill(true)
                local n = 0
                for _, r in ipairs(F.list) do n = n + r.n end
                self.statusRight = _L("\231\191\187\228\186\134 ", 1713) .. F.conts .. _L(" \229\128\139\230\171\131\229\173\144\227\128\129\229\177\141\233\171\148\229\146\140\232\187\138\229\187\130\239\188\140\229\133\177 ", 1714) .. n .. _L(" \228\187\182", 225)
            end
            if sel then
                local ih = FS * 2 + 14
                win:drawRect(dx, y, detW, ih + 6, 1, C.card.r, C.card.g, C.card.b)
                local tex = sel.e and ET.itemTexture(sel.e)
                if tex then win:drawTextureScaledAspect2(tex, dx + 8, y + 5, ih - 4, ih - 4, 1, 1, 1, 1) end
                text(win, fit(sel.name, detW - ih - 20), dx + ih + 12, y + 6, C.text)
                text(win, _L("\229\133\177 ", 807) .. sel.n .. _L(" \229\128\139", 910) .. (sel.e and sel.e.sub and ("   " .. sel.e.sub) or ""), dx + ih + 12, y + 8 + FS, C.dim)
            else
                win:drawRect(dx, y, detW, FS * 2 + 20, 1, C.card.r, C.card.g, C.card.b)
                text(win, _L("\233\187\158\228\184\128\230\168\163\230\157\177\232\165\191\239\188\140\231\156\139\231\156\139\233\131\189\229\156\168\229\147\170\232\163\161", 1715), dx + 12, y + 10 + FS / 2, C.dim)
            end
        end
        fill()
        F.fresh = not F.busy
    end

    -- ================= \229\164\150\232\167\128 =================
    function W:page_look()
        local p = self.player
        local ppl = M.people(p)
        local idx = 1
        for i, w in ipairs(ppl) do if w.key == M.lookWho then idx = i end end
        local who = ppl[idx]
        local n = who.n
        local female = n:isFemale()
        M.lookTab = M.lookTab or "hair"
        if female and M.lookTab == "beard" then M.lookTab = "hair" end

        local leftW = floor(CW * 0.30)
        local y = CY
        -- \229\183\166\239\188\154\230\143\155\228\186\186 + \233\160\144\232\166\189
        if #ppl > 1 then
            self:button(CX, y, BTN_H, "<", function() M.lookWho = ppl[(idx + #ppl - 2) % #ppl + 1].key; self.needRefresh = true end, _L("\228\184\138\228\184\128\229\128\139\228\186\186", 1716))
            self:button(CX + leftW - BTN_H, y, BTN_H, ">", function() M.lookWho = ppl[idx % #ppl + 1].key; self.needRefresh = true end, _L("\228\184\139\228\184\128\229\128\139\228\186\186", 1717))
        end
        local topY = y
        y = y + BTN_H + 8
        local prevH = CB - y - (BTN_H + 8) * 4
        local pv = self:charPreview(CX, y, leftW, prevH)
        if not M.lookFace then self.previewModel = pv end       -- \231\156\139\232\135\137\230\153\130\228\184\141\232\135\170\229\139\149\232\189\137\232\186\171\239\188\140\232\135\170\229\183\177\230\140\137\228\189\143\230\139\150\232\145\151\232\189\137
        local function show()
            if not pv then return end
            if M.lookBare then pv:setSurvivorDesc(M.bareHead(n)) else pv:setCharacter(n) end
            pv.etLoaded = true
            pv:setVisible(true)
            pv:setZoom(M.lookFace and 14 or 0)
            pv:setYOffset(M.lookFace and -0.85 or 0)
        end
        show()
        self:toggle(CX, y + prevH + (BTN_H + 8) * 3 + 8, leftW, _L("\233\160\144\232\166\189\230\153\130\230\145\152\230\142\137\229\184\189\229\173\144\231\156\188\233\143\161", 1718), function() return M.lookBare == true end,
            function(on) M.lookBare = on; show() end, _L("\229\143\170\229\189\177\233\159\191\233\128\153\232\163\161\231\154\132\233\160\144\232\166\189\239\188\140\230\150\185\228\190\191\231\156\139\233\171\174\229\158\139\239\188\155\232\186\171\228\184\138\231\154\132\229\184\189\229\173\144\228\184\141\230\156\131\231\156\159\231\154\132\232\132\171\230\142\137", 1719))
        self:button(CX, y + prevH + 8, leftW, M.lookFace and _L("\231\156\139\229\133\168\232\186\171", 1720) or _L("\231\156\139\232\135\137", 1721), function() M.lookFace = not M.lookFace; self.needRefresh = true end, _L("\230\139\137\232\191\145\231\156\139\232\135\137\229\146\140\233\160\173\233\171\174 / \231\156\139\229\133\168\232\186\171", 1722))
        local hw = floor((leftW - 8) / 2)
        local function gender(f)
            return function() M.setGender(who, f); self.needRefresh = true end
        end
        self:button(CX, y + prevH + BTN_H + 16, hw, _L("\231\148\183", 1723), gender(false), _L("\232\174\138\230\136\144\231\148\183\230\128\167", 1724), not female and "accent" or nil)
        self:button(CX + hw + 8, y + prevH + BTN_H + 16, hw, _L("\229\165\179", 1725), gender(true), _L("\232\174\138\230\136\144\229\165\179\230\128\167", 1726), female and "accent" or nil)
        self:button(CX, y + prevH + (BTN_H + 8) * 2 + 8, leftW, _L("\233\154\168\230\169\159\230\143\155\229\128\139\230\168\163\229\173\144", 1727), function() M.randomLook(who); self.needRefresh = true end, _L("\233\171\174\229\158\139\227\128\129\233\172\141\229\173\144\227\128\129\233\171\174\232\137\178\227\128\129\232\134\154\232\137\178\229\133\168\233\131\168\233\154\168\230\169\159", 1728))

        -- \228\184\173\239\188\154\233\171\174\229\158\139 / \233\172\141\229\173\144 / \232\129\178\233\159\179
        local mx = CX + leftW + GAP
        local mw = floor(CW * 0.33)
        local tabs = { { "hair", _L("\233\171\174\229\158\139", 1729) } }
        if not female then table.insert(tabs, { "beard", _L("\233\172\141\229\173\144", 1730) }) end
        table.insert(tabs, { "voice", _L("\232\129\178\233\159\179", 1731) })
        local ly = radios(self, mx, topY, mw, tabs, M.lookTab, function(t) M.lookTab = t; self.needRefresh = true end)
        local lst = self:list(mx, ly, mw, CB - ly, FS + 12)
        local v = n:getHumanVisual()
        local rows, cur
        if M.lookTab == "hair" then rows, cur = M.hairList(female), v:getHairModel()
        elseif M.lookTab == "beard" then rows, cur = M.beardList(), v:getBeardModel()
        else
            rows = M.voiceList()
            local d = n:getDescriptor()
            for _, r in ipairs(rows) do if r.prefix == d:getVoicePrefix() and r.kind == d:getVoiceType() then r.on = true end end
        end
        lst:setRows(rows)
        for i, r in ipairs(rows) do if r.on or (r.id ~= nil and r.id == (cur or "")) then lst.selected = i; lst:ensureVisible(i) end end
        lst.drawRow = function(l, r, ry, w, i)
            text(l, r.name, 12, ry + (l.rowH - FS) / 2, i == l.selected and C.accent or C.text)
            if r.prefix then
                local t = r.prefix == "VoiceFemale" and _L("\229\165\179\232\129\178", 1732) or _L("\231\148\183\232\129\178", 1733)
                l:drawTextRight(t, w - 10, ry + (l.rowH - FS) / 2, C.dim.r, C.dim.g, C.dim.b, 1, UIFont.Small)
            end
        end
        lst.onClick = function(r)
            if M.lookTab == "hair" then M.setHair(who, r.id)
            elseif M.lookTab == "beard" then M.setBeard(who, r.id)
            else M.setVoice(who, r); n:playerVoiceSound("ShoutHey") end          -- \229\143\170\230\148\190\232\129\178\233\159\179\239\188\140\228\184\141\230\156\131\229\188\149\228\190\134\230\174\173\229\177\141
            show()
        end

        -- \229\143\179\239\188\154\233\161\143\232\137\178\229\146\140\229\176\143\233\150\139\233\151\156
        local rx = mx + mw + GAP
        local rw = CX + CW - rx
        local ry = topY
        self:label(_L("\233\160\173\233\171\174\229\146\140\233\172\141\229\173\144\231\154\132\233\161\143\232\137\178", 1734), rx, ry); ry = ry + FS + 6
        local cols = M.hairColors()
        local cw = floor((rw - 12) / 7)
        local lines = math.ceil(#cols / 7)
        local grid = self:list(rx, ry, rw, lines * cw + 2, cw)
        grid.cellW = cw
        grid:setRows(cols)
        local function swatch(l, c, x, y0, w, h) l:drawRect(x + 3, y0 + 3, w - 6, h - 6, 1, c.r, c.g, c.b) end
        grid.drawCell = swatch
        local hc = v:getHairColor()
        if hc then
            for i, c in ipairs(cols) do
                if math.abs(c.r - hc:getRedFloat()) + math.abs(c.g - hc:getGreenFloat()) + math.abs(c.b - hc:getBlueFloat()) < 0.03 then grid.selected = i end
            end
        end
        grid.onClick = function(c) M.setHairColor(who, c); show() end
        ry = ry + lines * cw + 14
        self:label(_L("\232\134\154\232\137\178", 1735), rx, ry); ry = ry + FS + 6
        local sk = self:list(rx, ry, rw, cw + 2, cw)
        sk.cellW = floor((rw - 12) / 5)
        sk:setRows(M.SKINS)
        sk.drawCell = swatch
        sk.selected = v:getSkinTextureIndex() + 1
        sk.onClick = function(c) for i, s in ipairs(M.SKINS) do if s == c then M.setSkin(who, i - 1) end end; show() end
        ry = ry + cw + 16
        local function tog(label, get, set, hint)
            self:toggle(rx, ry, rw, label, get, function(on) set(on); show() end, hint)
            ry = ry + BTN_H + 8
        end
        tog(_L("\233\160\173\231\154\174\228\184\138\231\154\132\231\153\188\232\140\172", 1736), function() return M.hasStubble(who, false) end, function(on) M.setStubble(who, false, on) end, _L("\229\137\131\229\133\137\233\160\173\228\187\165\229\190\140\233\130\132\231\156\139\229\190\151\232\166\139\231\154\132\228\184\128\229\177\164\231\159\173\233\171\174\232\140\172", 1737))
        if not female then
            tog(_L("\232\131\161\232\140\172", 1738), function() return M.hasStubble(who, true) end, function(on) M.setStubble(who, true, on) end, _L("\232\135\137\228\184\138\230\178\146\229\136\174\228\185\190\230\183\168\231\154\132\232\131\161\232\140\172", 1739))
            tog(_L("\233\171\148\230\175\155", 1740), function() return v:getBodyHairIndex() >= 0 end, function(on) v:setBodyHairIndex(on and 0 or -1); M.redraw(who) end, _L("\232\131\184\229\143\163\231\154\132\233\171\148\230\175\155", 1741))
        end
        self.hint = _L("\233\187\158\228\184\128\228\184\139\233\166\172\228\184\138\230\143\155\228\184\138\227\128\130\228\189\160\232\135\170\229\183\177\229\146\140\233\154\138\229\147\161\233\131\189\232\131\189\230\148\185\239\188\140\230\156\131\232\183\159\232\145\151\229\173\152\230\170\148\228\191\157\229\173\152\227\128\130", 1742)
        self.pageRender = function(win)
            win:drawTextCentre(fit(who.name, leftW - BTN_H * 2 - 16), CX + leftW / 2, topY + (BTN_H - FS) / 2, C.accent.r, C.accent.g, C.accent.b, 1, UIFont.Small)
        end
    end

    -- ================= \232\186\171\233\171\148\229\130\183\229\139\162 =================
    function W:page_body()
        local p = self.player
        local bd = p:getBodyDamage()
        local parts = bd:getBodyParts()
        local lw = floor(CW * 0.60)
        local y = CY
        local top = y
        y = y + FS * 2 + 26
        local rh = min(FS + 12, floor((CB - y) / parts:size()))
        local lst = self:list(CX, y, lw, CB - y, max(rh, FS + 2))
        local rows = {}
        for i = 0, parts:size() - 1 do
            local part = parts:get(i)
            local id = tostring(part:getType())
            table.insert(rows, { part = part, id = id, name = ET.npc and ET.npc.PARTS_CN[id] or BodyPartType.getDisplayName(part:getType()) })
        end
        lst:setRows(rows)
        lst.selected = M.bodySel or 1
        local nameW = textW(_L("\229\143\179\229\164\167\232\133\191\229\143\179", 1743)) + 14
        lst.drawRow = function(l, r, ry, w)
            local ty = ry + (l.rowH - FS) / 2
            local txt, lv = "", 0
            if ET.npc then txt, lv = ET.npc.partText(r.part) end
            text(l, r.name, 10, ty, lv > 0 and C.text or C.dim)
            bar(l, nameW, ry + (l.rowH - 10) / 2, 110, 10, math.min(1, r.part:getHealth() / 100), true)
            local col = lv == 2 and C.bad or lv == 1 and { r = 1, g = 0.8, b = 0.35 } or C.good
            text(l, fit(txt ~= "" and txt or _L("\230\178\146\228\186\139", 1744), w - nameW - 130), nameW + 122, ty, txt ~= "" and col or C.dim)
        end
        lst.onClick = function(r) for i, q in ipairs(rows) do if q == r then M.bodySel = i end end end
        local function cur() return rows[M.bodySel or 1] end

        local rx = CX + lw + GAP * 2
        local rw = CX + CW - rx
        local ry = y + FS + 10
        ry = self:grid(ry, {
            { _L("\230\178\187\229\165\189\233\128\153\228\184\128\232\153\149", 1745), function() M.healPart(p, cur().part); say(p, cur().name .. _L("\230\178\187\229\165\189\228\186\134", 1746)) end, _L("\233\128\153\229\128\139\233\131\168\228\189\141\231\154\132\230\137\128\230\156\137\229\130\183\233\131\189\230\178\146\228\186\134\239\188\140\232\161\128\228\185\159\229\155\158\230\187\191", 1747), "accent" },
            { _L("\229\140\133\231\180\174\229\165\189", 1748), function()
                local part = cur().part
                if not M.hurt(part) then say(p, cur().name .. _L("\230\178\146\230\156\137\229\130\183", 1749)); return end
                part:setBandaged(true, 10, true, "Base.AlcoholBandage")
                say(p, cur().name .. _L("\229\140\133\229\165\189\228\186\134\230\182\136\230\175\146\231\185\131\229\184\182", 1750))
            end, _L("\233\166\172\228\184\138\231\186\143\228\184\138\228\184\128\230\162\157\230\182\136\233\129\142\230\175\146\231\154\132\231\185\131\229\184\182\239\188\136\228\184\141\231\148\168\230\157\144\230\150\153\239\188\137\239\188\140\229\130\183\229\143\163\230\133\162\230\133\162\232\135\170\229\183\177\229\165\189", 1751) },
            { _L("\230\142\165\229\165\189\233\170\168\230\138\152", 1752), function()
                local part = cur().part
                if part:getFractureTime() <= 0 then say(p, cur().name .. _L("\230\178\146\230\156\137\233\170\168\230\138\152", 1753)); return end
                part:setFractureTime(0); part:setSplint(false, 0)
                say(p, cur().name .. _L("\231\154\132\233\170\168\233\160\173\230\142\165\229\165\189\228\186\134", 1754))
            end, _L("\233\170\168\230\138\152\233\166\172\228\184\138\233\149\183\229\165\189", 1755) },
            { _L("\229\143\150\229\135\186\229\173\144\229\189\136\229\146\140\231\142\187\231\146\131", 1756), function()
                local part = cur().part
                if not part:haveBullet() and not part:haveGlass() then say(p, _L("\232\163\161\233\157\162\230\178\146\230\156\137\230\157\177\232\165\191", 1757)); return end
                part:setHaveBullet(false, 0); part:setHaveGlass(false)
                say(p, _L("\229\143\150\229\135\186\228\190\134\228\186\134", 1758))
            end, _L("\228\184\141\231\150\188\239\188\140\228\185\159\228\184\141\231\148\168\233\145\183\229\173\144", 1759) },
            { _L("\229\130\183\229\143\163\228\184\141\231\153\188\231\130\142", 1760), function()
                local part = cur().part
                part:setInfectedWound(false); part:setWoundInfectionLevel(0)
                say(p, cur().name .. _L("\231\154\132\229\130\183\229\143\163\228\185\190\230\183\168\228\186\134", 1761))
            end, _L("\230\184\133\230\142\137\229\130\183\229\143\163\230\132\159\230\159\147\239\188\136\228\184\141\230\152\175\230\174\173\229\177\141\231\151\133\230\175\146\239\188\137", 1762) },
        }, 2, rx, rw)
        ry = ry + 6
        self:label(_L("\229\133\168\232\186\171", 1763), rx, ry); ry = ry + FS + 8
        self:grid(ry, {
            { _L("\229\130\183\229\133\168\230\178\187\229\165\189", 1764), function() ET.healAll(p) end, _L("\230\137\128\230\156\137\229\130\183\229\143\163\227\128\129\233\170\168\230\138\152\227\128\129\230\132\159\230\159\147\233\131\189\229\165\189\239\188\140\229\140\133\230\139\172\230\174\173\229\177\141\231\151\133\230\175\146", 1765), "accent" },
            { _L("\230\184\133\233\153\164\230\174\173\229\177\141\231\151\133\230\175\146", 1766), function() if ET.npc then ET.npc.cure(p) end; say(p, _L("\228\189\160\228\184\141\230\156\131\232\174\138\230\174\173\229\177\141\228\186\134", 1767)) end, _L("\229\143\170\230\184\133\231\151\133\230\175\146\239\188\140\229\130\183\229\143\163\231\149\153\232\145\151", 1768) },
            { _L("\229\133\168\233\131\168\229\140\133\231\180\174", 1769), function()
                local k = 0
                for _, r in ipairs(rows) do
                    if r.part:bleeding() or r.part:scratched() or r.part:isCut() or r.part:deepWounded() or r.part:bitten() then
                        r.part:setBandaged(true, 10, true, "Base.AlcoholBandage"); k = k + 1
                    end
                end
                say(p, k > 0 and (_L("\229\140\133\231\180\174\228\186\134 ", 1770) .. k .. _L(" \232\153\149", 1771)) or _L("\230\178\146\230\156\137\232\166\129\229\140\133\231\180\174\231\154\132\229\130\183\229\143\163", 1772))
            end, _L("\230\137\128\230\156\137\229\156\168\230\181\129\232\161\128\227\128\129\230\156\137\229\130\183\229\143\163\231\154\132\229\156\176\230\150\185\233\131\189\231\186\143\228\184\138\230\182\136\230\175\146\231\185\131\229\184\182", 1773) },
            { _L("\228\184\128\233\141\181\230\187\191\231\139\128\230\133\139", 830), ET.fullStatus, _L("\229\130\183\229\133\168\229\165\189 + \228\184\141\233\164\147\228\184\141\230\184\180\228\184\141\231\180\175 + \228\185\190\230\183\168\228\185\190\231\136\189", 1774) },
            { _L("\229\142\159\231\137\136\229\129\165\229\186\183\231\170\151", 1775), function()
                self:close()
                local win = getPlayerInfoPanel(0)
                if win then win:toggleView(xpSystemText.health) end
            end, _L("\230\137\147\233\150\139\233\129\138\230\136\178\232\135\170\229\183\177\231\154\132\229\129\165\229\186\183\231\149\140\233\157\162", 1776) },
        }, 2, rx, rw)
        self.pageRender = function(win)
            local hp = bd:getOverallBodyHealth()
            win:drawRect(CX, top, CW, FS * 2 + 18, 1, C.card.r, C.card.g, C.card.b)
            text(win, _L("\230\149\180\233\171\148\229\129\165\229\186\183", 1777), CX + 14, top + 6, C.dim)
            bar(win, CX + 24 + textW(_L("\230\149\180\233\171\148\229\129\165\229\186\183", 1777)), top + 10, 260, FS - 8, hp / 100, true)
            text(win, floor(hp) .. "%", CX + 296 + textW(_L("\230\149\180\233\171\148\229\129\165\229\186\183", 1777)), top + 6, C.text)
            local notes, red = {}, false
            if bd:isInfected() then table.insert(notes, _L("\230\132\159\230\159\147\228\186\134\230\174\173\229\177\141\231\151\133\230\175\146", 1778)); red = true end
            if bd:getNumPartsBleeding() > 0 then table.insert(notes, bd:getNumPartsBleeding() .. _L(" \232\153\149\229\156\168\230\181\129\232\161\128", 1779)); red = true end
            local k = 0
            for _, r in ipairs(rows) do if M.wounded(r.part) then k = k + 1 end end
            if k > 0 then table.insert(notes, k .. _L(" \229\128\139\233\131\168\228\189\141\230\156\137\229\130\183", 1780)) end
            local c = red and C.bad or k > 0 and C.accent or C.good
            text(win, #notes > 0 and table.concat(notes, "   ") or _L("\232\186\171\228\184\138\230\178\146\230\156\137\229\130\183", 1781), CX + 14, top + 8 + FS, c)
            text(win, _L("\233\129\184\228\184\173\239\188\154", 1782) .. cur().name, rx, y, C.accent)
        end
    end

    -- ================= \231\168\174\231\148\176 \194\183 \232\168\173\230\150\189 =================
    function W:page_farm()
        local p = self.player
        M.farmR = M.farmR or 20
        local y = CY
        self:label(_L("\231\175\132\229\156\141", 1783), CX, y + (BTN_H - FS) / 2)
        local lw = textW(_L("\231\175\132\229\156\141", 1783)) + 12
        for i, r in ipairs({ 5, 10, 20, 40 }) do
            self:button(CX + lw + (i - 1) * 78, y, 70, r .. _L(" \230\160\188", 612), function() M.farmR = r; self.needRefresh = true end, _L("\228\184\139\233\157\162\231\154\132\230\140\137\233\136\149\233\131\189\229\143\170\231\174\161\228\189\160\232\186\171\233\130\138 ", 1784) .. r .. _L(" \230\160\188\228\187\165\229\133\167", 1785), M.farmR == r and "accent" or nil)
        end
        local R = M.farmR
        y = y + BTN_H + 12
        local half = floor((CW - GAP * 2) / 2)
        local rx = CX + half + GAP * 2
        local rw = CX + CW - rx

        -- \229\183\166\239\188\154\228\189\156\231\137\169
        self:label(_L("\228\189\156\231\137\169", 1786), CX, y)
        local ly = y + FS + 8
        local gridH = (BTN_H + 8) * 2 + 8
        local lst = self:list(CX, ly, half, floor((CB - ly) * 0.62) - gridH, FS + 12)
        lst.emptyText = _L("\233\153\132\232\191\145\230\178\146\230\156\137\231\168\174\230\157\177\232\165\191", 1787)
        lst.drawRow = function(l, r, ry, w)
            local ty = ry + (l.rowH - FS) / 2
            text(l, r.name .. " \195\151" .. r.n, 10, ty, C.text)
            local t = {}
            if r.ready > 0 then table.insert(t, r.ready .. _L(" \232\131\189\230\148\182", 1788)) end
            if r.dry > 0 then table.insert(t, r.dry .. _L(" \231\188\186\230\176\180", 1789)) end
            if r.sick > 0 then table.insert(t, r.sick .. _L(" \230\156\137\231\151\133\232\159\178\232\141\137", 1790)) end
            if r.dead > 0 then table.insert(t, r.dead .. _L(" \230\173\187\228\186\134", 1791)) end
            local s = #t > 0 and table.concat(t, _L("\239\188\140", 1792)) or _L("\233\149\183\229\190\151\229\190\136\229\165\189", 1793)
            local c = r.ready > 0 and C.good or #t > 0 and C.bad or C.dim
            l:drawTextRight(s, w - 10, ty, c.r, c.g, c.b, 1, UIFont.Small)
        end
        local function fillPlants()
            local by, rows = {}, {}
            for _, pl in ipairs(M.plants(p, R)) do
                local r = by[pl.typeOfSeed]
                if not r then r = { name = M.plantName(pl), n = 0, ready = 0, dry = 0, sick = 0, dead = 0 }; by[pl.typeOfSeed] = r; table.insert(rows, r) end
                r.n = r.n + 1
                if not pl:isAlive() then r.dead = r.dead + 1
                else
                    if pl:canHarvest() then r.ready = r.ready + 1 end
                    if pl.waterNeeded and pl.waterLvl and pl.waterLvl < pl.waterNeeded then r.dry = r.dry + 1 end
                    if M.plantSick(pl) then r.sick = r.sick + 1 end
                end
            end
            table.sort(rows, function(a, b) return a.n > b.n end)
            lst:setRows(rows, true)
        end
        local function farm(what) return function() M.farmDo(p, what, R); fillPlants() end end
        local by = lst:getY() + lst:getHeight() + 8
        by = self:grid(by, {
            { _L("\229\133\168\233\131\168\229\130\172\231\134\159", 1794), farm("ripen"), _L("\233\166\172\228\184\138\233\149\183\229\136\176\232\131\189\230\148\182", 1795), "accent" }, { _L("\233\149\183\228\184\128\230\136\170", 1796), farm("grow"), _L("\229\143\170\233\149\183\228\184\128\229\128\139\233\154\142\230\174\181", 1797) }, { _L("\229\133\168\233\131\168\230\148\182\231\141\178", 1798), farm("harvest"), _L("\230\136\144\231\134\159\231\154\132\233\131\189\230\148\182\233\128\178\232\131\140\229\140\133\239\188\140\231\168\174\229\173\144\228\185\159\228\184\128\232\181\183", 1799), "accent" },
            { _L("\230\190\134\229\165\189\230\176\180", 1800), farm("water"), _L("\230\175\143\228\184\128\230\163\181\233\131\189\230\190\134\229\136\176\230\173\163\229\165\189\239\188\136\228\184\141\230\156\131\230\190\134\233\129\142\233\160\173\239\188\137", 1801) }, { _L("\233\153\164\231\151\133\232\159\178\233\155\156\232\141\137", 1802), farm("cure"), _L("\233\156\137\227\128\129\232\154\156\232\159\178\227\128\129\232\146\188\232\160\133\227\128\129\232\155\158\232\157\147\227\128\129\233\155\156\232\141\137\229\133\168\233\131\168\230\178\146\228\186\134", 1803) }, { _L("\230\184\133\230\142\137\230\158\175\230\173\187\231\154\132", 1804), farm("dead"), _L("\230\173\187\230\142\137\227\128\129\231\136\155\230\142\137\227\128\129\230\148\182\233\129\142\231\154\132\233\131\189\233\143\159\230\142\137", 1805) },
        }, 3, CX, half)
        self:label(_L("\229\139\149\231\137\169", 168), CX, by); by = by + FS + 8
        local function ani(what) return function() M.animalDo(p, what, R) end end
        by = self:grid(by, {
            { _L("\229\150\130\233\163\189\229\150\157\232\182\179", 1806), ani("feed"), _L("\233\153\132\232\191\145\231\154\132\229\139\149\231\137\169\228\184\141\233\164\147\228\185\159\228\184\141\230\184\180", 1807) }, { _L("\230\178\187\229\165\189\228\184\166\232\166\170\232\191\145", 1808), ani("love"), _L("\229\139\149\231\137\169\229\129\165\229\186\183\227\128\129\228\184\141\231\183\138\229\188\181\239\188\140\232\128\140\228\184\148\228\191\161\228\187\187\228\189\160", 1809) },
            { _L("\229\165\182\229\146\140\230\175\155\233\149\183\230\187\191", 1810), ani("milk"), _L("\233\166\172\228\184\138\229\143\175\228\187\165\230\147\160\229\165\182\227\128\129\229\137\170\230\175\155", 1811) }, { _L("\233\166\172\228\184\138\228\184\139\232\155\139", 1812), ani("egg"), _L("\230\175\141\233\155\158\233\128\153\228\186\155\230\156\131\228\184\139\232\155\139\231\154\132", 1813) },
        }, 2, CX, half)

        -- \229\143\179\239\188\154\231\153\188\233\155\187\230\169\159
        self:label(_L("\231\153\188\233\155\187\230\169\159", 1814), rx, y)
        local gl = self:list(rx, ly, rw, (FS * 2 + 18) * 2 + 4, FS * 2 + 18)
        gl.emptyText = _L("\233\153\132\232\191\145\230\178\146\230\156\137\231\153\188\233\155\187\230\169\159", 1815)
        gl.drawRow = function(l, r, ry, w)
            local g = r.g
            text(l, _L("\231\153\188\233\155\187\230\169\159 \194\183 ", 1816) .. r.where, 10, ry + 5, C.text)
            local on = g:isActivated()
            local s = on and _L("\233\150\139\232\145\151", 1817) or _L("\233\151\156\232\145\151", 1818)
            local c = on and C.good or C.dim
            l:drawTextRight(s, w - 10, ry + 5, c.r, c.g, c.b, 1, UIFont.Small)
            text(l, _L("\230\178\185 ", 1819) .. floor(g:getFuel() / g:getMaxFuel() * 100 + 0.5) .. _L("%   \232\128\144\228\185\133 ", 1820) .. g:getCondition() .. "%   " .. (g:isConnected() and _L("\229\183\178\230\142\165\233\155\187", 1821) or _L("\230\178\146\230\142\165\233\155\187", 1822)), 10, ry + 9 + FS, C.dim)
        end
        local function fillGens()
            local rows = {}
            for _, g in ipairs(M.generators(p, R)) do
                table.insert(rows, { g = g, where = M.find.where(p, { kind = "gen", x = g:getX(), y = g:getY(), z = g:getZ() }):gsub("^%? \194\183 ", "") })
            end
            gl:setRows(rows, true)
        end
        local function gens(what) return function() M.generatorDo(p, what, R); fillGens() end end
        local gy = gl:getY() + gl:getHeight() + 8
        gy = self:grid(gy, {
            { _L("\229\138\160\230\187\191\230\178\185", 989), gens("fuel"), _L("\233\153\132\232\191\145\230\137\128\230\156\137\231\153\188\233\155\187\230\169\159", 1823), "accent" },
            { _L("\228\191\174\229\165\189", 1636), gens("fix"), _L("\232\128\144\228\185\133\228\191\174\230\187\191", 1824) },
            { _L("\229\149\159\229\139\149", 1825), gens("on"), _L("\230\142\165\228\184\138\233\155\187\228\184\166\229\149\159\229\139\149\239\188\136\230\178\146\230\178\185\230\156\131\229\133\136\229\138\160\230\187\191\239\188\137", 1826) },
            { _L("\233\151\156\230\142\137", 1827), gens("off") },
        }, 2, rx, rw)
        self:label(_L("\230\176\180\229\146\140\229\156\176\233\157\162", 1828), rx, gy); gy = gy + FS + 8
        self:grid(gy, {
            { _L("\230\176\180\230\161\182\230\176\180\230\167\189\232\163\157\230\187\191", 1829), function() M.fillWater(p, R) end, _L("\233\155\168\230\176\180\230\161\182\227\128\129\230\176\180\230\167\189\227\128\129\230\156\168\230\161\182\232\163\157\230\187\191\228\185\190\230\183\168\231\154\132\230\176\180\239\188\136\232\163\157\232\145\151\230\178\185\231\154\132\228\184\141\229\139\149\239\188\137", 1830), "accent" },
            { _L("\231\160\141\229\128\146\230\168\185\230\156\168", 1831), function() M.fellTrees(p, R) end, _L("\231\175\132\229\156\141\229\133\167\231\154\132\230\168\185\229\133\168\233\131\168\231\160\141\229\128\146\239\188\140\230\156\168\233\160\173\230\142\137\229\156\168\229\156\176\228\184\138", 1832) },
            { _L("\230\184\133\230\142\137\233\155\156\232\141\137\231\129\140\230\156\168", 1833), function() M.clearGrass(p, R) end, _L("\229\143\170\230\184\133\232\131\189\230\139\148\230\142\137\231\154\132\232\141\137\229\146\140\231\129\140\230\156\168", 1834) },
            { _L("\230\146\191\232\181\183\229\156\176\228\184\138\230\157\177\232\165\191", 1835), function() ET.pickupGround(p, R) end, _L("\230\175\148\229\166\130\231\160\141\228\184\139\228\190\134\231\154\132\230\156\168\233\160\173", 1836) },
        }, 2, rx, rw)
        local at = 0
        self.pageRender = function()
            local t = now()
            if t < at then return end
            at = t + 1500
            fillPlants(); fillGens()
        end
    end
end

ET._uiExtra = ET._uiExtra or {}
table.insert(ET._uiExtra, pages)
