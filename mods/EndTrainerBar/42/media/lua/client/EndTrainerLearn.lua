-- =====================================================================
--  \230\155\184\231\177\141 \194\183 \233\133\141\230\150\185   Project Zomboid B42 -- \229\150\174\230\169\159\231\155\180\230\142\165\231\148\168\239\188\155\232\129\175\230\169\159\230\153\130\230\156\141\228\184\187\232\188\184\229\133\165\229\175\134\233\145\176\228\187\165\229\190\140\230\137\141\232\131\189\231\148\168
--
--  \230\138\128\232\131\189\233\155\156\232\170\140\229\146\140\229\156\150\231\180\153\227\128\129\229\150\174\233\160\133\231\159\165\232\173\152\239\188\136\231\153\188\233\155\187\230\169\159\227\128\129\230\177\189\232\187\138\231\182\173\228\191\174\227\128\129\231\168\174\230\164\141\229\173\163\231\175\128\227\128\129\230\175\143\228\184\128\229\128\139\232\166\129\229\173\184\231\154\132\233\133\141\230\150\185\239\188\137\227\128\129\230\138\128\232\131\189\230\155\184\227\128\129\233\140\132\229\131\143\229\184\182\227\128\129\229\176\143\232\170\170\229\160\177\229\136\138\239\188\154
--  \233\131\189\232\131\189\231\155\180\230\142\165\229\173\184\230\156\131\227\128\129\229\191\152\230\142\137\239\188\140\230\136\150\232\128\133\230\139\191\228\184\128\230\156\172\227\128\130\227\128\140\232\167\163\233\142\150\229\133\168\233\131\168\233\133\141\230\150\185\227\128\141\233\128\153\229\128\139\233\150\139\233\151\156\228\185\159\229\156\168\233\128\153\232\163\161\229\175\166\231\143\190\227\128\130
-- =====================================================================
local ET = EndTrainer
if not ET or not ET.util then return end
local U = ET.util
local say, warn, data, trim = U.say, U.warn, U.data, U.trim
local batch = U.batch
local floor, max, min = math.floor, math.max, math.min

local L = {}
ET.learn = L

-- =====================================================================
-- \231\159\165\232\173\152\229\146\140\233\133\141\230\150\185
-- =====================================================================
-- \228\184\141\230\152\175\227\128\140\232\163\189\228\189\156\233\133\141\230\150\185\227\128\141\231\154\132\231\159\165\232\173\152\239\188\154\230\142\165\231\153\188\233\155\187\230\169\159\227\128\129\230\139\134\232\163\157\232\187\138\233\155\182\228\187\182\227\128\129\232\170\141\230\175\146\232\152\145\232\143\135\231\154\132\230\153\130\229\128\153\239\188\140\233\129\138\230\136\178\231\155\180\230\142\165\229\149\143\228\189\160\230\156\131\228\184\141\230\156\131
L.Words = {
    { "Generator", _L("\228\189\191\231\148\168\231\153\188\233\155\187\230\169\159", 1342), _L("\230\142\165\231\183\154\227\128\129\229\149\159\229\139\149\227\128\129\229\138\160\230\178\185\227\128\129\228\191\174\231\144\134\231\153\188\233\155\187\230\169\159\239\188\140\233\131\189\232\166\129\229\133\136\230\156\131\233\128\153\229\128\139\227\128\130", 1343), "Base.Generator", _L("machine \233\155\187", 1344) },
    { "Basic Mechanics", _L("\229\159\186\230\156\172\230\177\189\232\187\138\231\182\173\228\191\174", 1345), _L("\230\139\134\232\163\157\230\153\174\233\128\154\229\176\143\230\177\189\232\187\138\231\154\132\233\155\182\228\187\182\232\166\129\229\133\136\230\156\131\233\128\153\229\128\139\227\128\130", 1346), "Base.Wrench", _L("machine \230\169\159\230\162\176 \228\191\174\232\187\138", 1347) },
    { "Intermediate Mechanics", _L("\228\184\173\231\180\154\230\177\189\232\187\138\231\182\173\228\191\174\239\188\136\229\149\134\231\148\168\232\187\138\239\188\137", 1348), _L("\230\139\134\232\163\157\231\154\174\229\141\161\227\128\129\232\178\168\232\187\138\227\128\129\229\187\130\229\158\139\232\187\138\231\154\132\233\155\182\228\187\182\232\166\129\229\133\136\230\156\131\233\128\153\229\128\139\227\128\130", 1349), "Base.Wrench", _L("machine \230\169\159\230\162\176 \228\191\174\232\187\138", 1347) },
    { "Advanced Mechanics", _L("\233\171\152\231\180\154\230\177\189\232\187\138\231\182\173\228\191\174\239\188\136\230\128\167\232\131\189\232\187\138\239\188\137", 1350), _L("\230\139\134\232\163\157\232\183\145\232\187\138\227\128\129\232\177\170\232\143\175\232\187\138\227\128\129\230\150\176\230\172\190\232\187\138\231\154\132\233\155\182\228\187\182\232\166\129\229\133\136\230\156\131\233\128\153\229\128\139\227\128\130", 1351), "Base.Wrench", _L("machine \230\169\159\230\162\176 \228\191\174\232\187\138", 1347) },
    { "Herbalist", _L("\232\141\137\232\151\165\229\173\184", 1352), _L("\232\170\141\229\190\151\229\135\186\230\156\137\230\175\146\231\154\132\232\152\145\232\143\135\229\146\140\230\188\191\230\158\156\227\128\130", 1353), "Base.HerbalistMag", _L("\230\142\161\233\155\134 \230\175\146", 1354) },
    { "Nutritionist", _L("\231\135\159\233\164\138\229\173\184", 5948), _L("\231\156\139\229\190\151\229\136\176\228\187\187\228\189\149\233\163\159\231\137\169\231\154\132\231\134\177\233\135\143\227\128\129\231\162\179\230\176\180\227\128\129\232\155\139\231\153\189\232\179\170\229\146\140\232\132\130\232\130\170\227\128\130", 5949), "Base.NutritionistMag", _L("\231\135\159\233\164\138 \233\163\159\231\137\169 \231\134\177\233\135\143", 5950) },          -- 42.23 \230\150\176\229\162\158
}
-- \233\129\138\230\136\178\231\154\132\232\163\189\228\189\156\229\136\134\233\161\158 -> \228\184\173\230\150\135\239\188\140\228\185\159\230\152\175\229\136\151\232\161\168\232\163\161\231\154\132\233\160\134\229\186\143
L.Cats = {
    { "word", _L("\229\159\186\230\156\172\231\159\165\232\173\152", 1355) }, { "Electrical", _L("\233\155\187\229\153\168", 1356) }, { "Welding", _L("\231\132\138\230\142\165\233\135\145\229\183\165", 1357) }, { "Metalworking", _L("\233\135\145\229\177\172\229\138\160\229\183\165", 1358) }, { "Blacksmithing", _L("\233\141\155\233\128\160", 1359) },
    { "Tools", _L("\229\183\165\229\133\183", 1360) }, { "Weaponry", _L("\230\173\166\229\153\168", 83) }, { "Blade", _L("\229\136\128\229\138\141", 1361) }, { "Armor", _L("\232\173\183\231\148\178", 1362) }, { "Cookware", _L("\231\130\138\229\133\183", 1363) }, { "Furniture", _L("\229\174\182\229\133\183", 171) },
    { "Carpentry", _L("\230\156\168\229\183\165", 1364) }, { "Cooking", _L("\231\131\185\233\163\170", 1365) }, { "Tailoring", _L("\232\163\129\231\184\171", 1366) }, { "Medical", _L("\233\134\171\231\153\130", 140) }, { "Farming", _L("\232\190\178\229\139\153", 1367) }, { "Fishing", _L("\233\135\163\233\173\154", 1368) },
    { "Glassmaking", _L("\231\142\187\231\146\131", 1369) }, { "Carving", _L("\233\155\149\229\136\187", 1370) }, { "Knapping", _L("\231\159\179\229\153\168", 1371) }, { "Repair", _L("\228\191\174\231\144\134", 1372) }, { "Miscellaneous", _L("\233\155\156\233\160\133", 1373) },
}
local CAT_CN = {}
for _, c in ipairs(L.Cats) do CAT_CN[c[1]] = c[2] end

-- \233\155\156\232\170\140\230\140\137\229\144\141\229\173\151\229\136\134\233\161\158
local MAG_CATS = {
    { _L("\230\177\189\232\187\138\231\182\173\228\191\174", 1374), "^MechanicMag" }, { _L("\233\155\187\229\153\168\233\155\187\232\135\186", 1375), "^ElectronicsMag", "^RadioMag" }, { _L("\229\183\165\231\168\139\231\136\134\231\130\184\231\137\169", 1376), "^EngineerMag" }, { _L("\233\135\145\229\183\165", 1377), "^MetalworkMag" },
    { _L("\233\141\155\233\128\160", 1359), "^SmithingMag" }, { _L("\230\173\166\229\153\168", 83), "^WeaponMag" }, { _L("\232\173\183\231\148\178", 1362), "^ArmorMag" }, { _L("\232\163\129\231\184\171\231\183\168\231\185\148", 1378), "^TailoringMag", "^KnittingMag" },
    { _L("\232\190\178\230\165\173\231\168\174\230\164\141", 1379), "^FarmingMag", "^HempMag" }, { _L("\232\141\137\232\151\165\230\142\161\233\155\134", 1380), "^HerbalistMag" }, { _L("\233\135\163\233\173\154\231\139\169\231\141\181", 1381), "^FishingMag", "^HuntingMag" }, { _L("\231\131\185\233\163\170", 1365), "^CookingMag", "^NutritionistMag" },
    { _L("\231\142\187\231\146\131", 1369), "^GlassmakingMag" }, { _L("\229\142\159\229\167\139\229\183\165\229\133\183", 1382), "^PrimitiveToolMag" }, { _L("\229\133\182\228\187\150\233\155\156\232\170\140", 1383) }, { _L("\229\156\150\231\180\153\229\137\170\229\160\177", 144), "Schematic$", "^RecipeClipping$", "^SewingPattern$" },
}
-- \232\191\148\229\155\158\229\136\134\233\161\158\229\144\141\227\128\129\230\142\146\231\172\172\229\185\190
local function magCat(short)
    for k, c in ipairs(MAG_CATS) do
        for i = 2, #c do if short:find(c[i]) then return c[1], k end end
    end
    return _L("\229\133\182\228\187\150\233\155\156\232\170\140", 1383), #MAG_CATS - 1
end
-- \229\150\174\229\188\181\229\156\150\231\180\153\231\148\168\229\147\170\231\168\174\231\180\153
local PAPER = { Armor = "Base.ArmorSchematic", Weaponry = "Base.MeleeWeaponSchematic", Blade = "Base.MeleeWeaponSchematic",
    Tools = "Base.BSToolsSchematic", Blacksmithing = "Base.BSToolsSchematic", Cookware = "Base.CookwareSchematic",
    Cooking = "Base.RecipeClipping", Tailoring = "Base.SewingPattern", Electrical = "Base.ExplosiveSchematic" }

-- \229\133\168\233\131\168\232\166\129\229\173\184\231\154\132\239\188\154{ id = \233\129\138\230\136\178\232\163\161\231\154\132\229\144\141\229\173\151, name, cat, r = \232\163\189\228\189\156\233\133\141\230\150\185, meta = \229\144\140\228\184\128\231\181\132\231\154\132\229\144\141\229\173\151, tip, item = \230\139\191\228\190\134\231\149\182\229\156\150\230\168\153\231\154\132\231\137\169\229\147\129 }
local byId, byMeta = {}, {}
function L.recipes()
    if L.recCache then return L.recCache end
    local list = {}
    byId, byMeta = {}, {}
    local function add(e)
        if byId[e.id] then return end
        e.kind = "one"
        if not e.name or e.name == "" then e.name = e.id end
        byId[e.id] = e
        list[#list + 1] = e
    end
    for _, w in ipairs(L.Words) do add({ id = w[1], name = w[2], tip = w[3], item = w[4], alias = w[5], cat = "word" }) end
    local sm = getScriptManager()
    for _, all in ipairs({ sm:getAllCraftRecipes(), sm:getAllBuildableRecipes() }) do
        for i = 0, all:size() - 1 do
            local r = all:get(i)
            if r:needToBeLearn() and not byId[r:getName()] then
                local e = { id = r:getName(), r = r, name = r:getTranslationName(), cat = r:getCategory(), meta = r:getMetaRecipe() }
                add(e)
                if e.meta then
                    byMeta[e.meta] = byMeta[e.meta] or {}
                    table.insert(byMeta[e.meta], e)
                end
            end
        end
    end
    for _, prop in pairs(farming_vegetableconf and farming_vegetableconf.props or {}) do
        local id = prop.seasonRecipe
        if id then add({ id = id, name = getRecipeDisplayName(id), cat = "season", tip = _L("\231\168\174\233\128\153\231\168\174\228\189\156\231\137\169\231\154\132\229\165\189\229\173\163\231\175\128\239\188\140\232\190\178\230\165\173\228\191\161\230\129\175\232\163\161\230\156\131\233\161\175\231\164\186\227\128\130", 1384) }) end
    end
    if farming_vegetableconf then L.recCache = list end      -- \228\184\187\232\143\156\229\150\174\232\163\161\233\130\132\230\178\146\230\156\137\232\190\178\230\165\173\230\149\184\230\147\154\239\188\140\229\133\136\228\184\141\232\168\152
    return list
end

-- \233\155\156\232\170\140\232\163\161\229\175\171\231\154\132\229\144\141\229\173\151 -> \229\176\141\230\135\137\231\154\132\230\162\157\231\155\174\239\188\136\230\156\137\231\154\132\228\184\128\229\128\139\229\144\141\229\173\151\228\187\163\232\161\168\228\184\128\230\149\180\231\181\132\233\133\141\230\150\185\239\188\137\239\188\155\228\184\141\231\148\168\229\173\184\229\176\177\230\156\131\231\154\132\229\150\174\231\141\168\230\168\153\229\135\186\228\190\134
local free = {}
function L.resolve(raw)
    L.recipes()
    local list, seen = {}, {}
    local function put(e) if not seen[e] then seen[e] = true; list[#list + 1] = e end end
    for _, id in ipairs(raw) do
        if byId[id] then put(byId[id]) end
        for _, e in ipairs(byMeta[id] or {}) do put(e) end
        if not byId[id] and not byMeta[id] then
            free[id] = free[id] or { kind = "one", id = id, name = getRecipeDisplayName(id), cat = "Miscellaneous", free = true }
            put(free[id])
        end
    end
    return list
end
function L.nameOf(id)
    L.recipes()
    return byId[id] and byId[id].name or getRecipeDisplayName(id)
end

function L.knows(p, e)
    if e.r then return p:isRecipeActuallyKnown(e.r) end
    return p:getKnownRecipes():contains(e.id)
end
-- \232\191\148\229\155\158\230\152\175\228\184\141\230\152\175\230\150\176\229\173\184\231\154\132
function L.learnOne(p, e)
    if L.knows(p, e) then return false end
    p:learnRecipe(e.id, false)
    return true
end
local function drop(known, id)
    for _ = 1, 9 do if known:contains(id) then known:remove(id) else break end end
end
function L.forgetOne(p, e)
    local known = p:getKnownRecipes()
    -- \230\152\175\232\183\159\232\145\151\230\149\180\231\181\132\229\173\184\230\156\131\231\154\132\239\188\154\229\133\136\230\138\138\229\144\140\231\181\132\231\154\132\229\133\182\228\187\150\229\185\190\229\128\139\229\150\174\231\141\168\232\168\152\228\184\139\239\188\140\229\134\141\229\142\187\230\142\137\233\128\153\228\184\128\231\181\132
    if e.meta and known:contains(e.meta) then
        for _, o in ipairs(byMeta[e.meta]) do if o ~= e and not known:contains(o.id) then known:add(o.id) end end
        drop(known, e.meta)
    end
    drop(known, e.id)
    if e.r then drop(known, e.r:getTranslationName()) end        -- \229\137\170\229\160\177\232\168\152\231\154\132\230\152\175\231\191\187\232\173\175\233\129\142\231\154\132\229\144\141\229\173\151
end
function L.forgetNames(p, raw)
    for _, e in ipairs(L.resolve(raw)) do L.forgetOne(p, e) end
    local known = p:getKnownRecipes()
    for _, id in ipairs(raw) do drop(known, id) end
end

-- \227\128\140\232\167\163\233\142\150\229\133\168\233\131\168\233\133\141\230\150\185\227\128\141\239\188\154\232\168\152\228\184\139\230\152\175\228\191\174\230\148\185\229\153\168\230\149\153\231\154\132\239\188\140\233\151\156\230\142\137\230\153\130\229\143\170\229\191\152\230\142\137\233\128\153\228\186\155
ET.CheatImpl.KnowAllRecipes = {
    on = function(p)
        local d = data(p)
        d.etRecipes = d.etRecipes or {}
        local n = 0
        for _, e in ipairs(L.recipes()) do
            if L.learnOne(p, e) then table.insert(d.etRecipes, e.id); n = n + 1 end
        end
        if n > 0 then say(p, _L("\229\173\184\230\156\131\228\186\134 ", 1385) .. n .. _L(" \233\160\133\233\133\141\230\150\185\229\146\140\231\159\165\232\173\152", 1386)) end
    end,
    off = function(p)
        local d = data(p)
        L.forgetNames(p, d.etRecipes or {})
        d.etRecipes = {}
    end,
}
local function cheatNote(p)
    return data(p).cheats.KnowAllRecipes and _L("\239\188\136\227\128\140\232\167\163\233\142\150\229\133\168\233\131\168\233\133\141\230\150\185\227\128\141\233\130\132\233\150\139\232\145\151\239\188\140\232\174\128\230\170\148\229\190\140\230\156\131\233\135\141\230\150\176\229\173\184\230\156\131\239\188\137", 1387) or ""
end

-- =====================================================================
-- \228\186\148\231\168\174\230\157\177\232\165\191\231\154\132\230\184\133\229\150\174\227\128\130\230\175\143\228\184\128\230\162\157\239\188\154{ kind, id, name, sub = \231\172\172\228\186\140\232\161\140\229\176\143\229\173\151, cats = \229\177\172\230\150\188\229\147\170\228\186\155\229\136\134\233\161\158, search, e = \231\137\169\229\147\129 }
-- =====================================================================
local function itemOf(full)
    if not L.itemIx then
        L.itemIx = {}
        for _, e in ipairs(ET.getItemCache()) do L.itemIx[e.full] = e end
    end
    return L.itemIx[full]
end
local function joinNames(list, n)
    local t = {}
    for i = 1, min(n, #list) do t[i] = list[i].name end
    return table.concat(t, _L("\227\128\129", 70)) .. (#list > n and _L(" \231\173\137 ", 71) .. #list .. _L(" \233\160\133", 72) or "")
end

-- \233\155\156\232\170\140\227\128\129\229\156\150\231\180\153\227\128\130\231\168\174\229\173\144\229\140\133\228\185\159\230\156\131\230\149\153\231\168\174\230\164\141\229\173\163\231\175\128\239\188\140\228\189\134\228\184\141\231\174\151\233\155\156\232\170\140\239\188\140\229\143\170\232\168\152\228\184\139\227\128\140\229\147\170\232\163\161\232\131\189\229\173\184\229\136\176\227\128\141
function L.mags()
    if L.magCache then return L.magCache end
    L.recipes()
    local out = {}
    for _, it in ipairs(ET.getItemCache()) do
        local s = it.script
        if s:isItemType(ItemType.LITERATURE) then
            local short, list = s:getName(), s:getLearnedRecipes()
            local cat, rank = magCat(short)
            local paper = cat == _L("\229\156\150\231\180\153\229\137\170\229\160\177", 144)
            if paper or list and list:size() > 0 then
                local m = { kind = "mag", id = it.full, e = it, name = it.name, paper = paper, raw = {}, recs = {} }
                if list and not paper then for i = 0, list:size() - 1 do m.raw[#m.raw + 1] = list:get(i) end end
                m.recs = L.resolve(m.raw)
                m.seed = short:find("BagSeed") ~= nil
                for _, r in ipairs(m.recs) do
                    r.src = r.src or {}
                    table.insert(r.src, m)
                    if m.seed and r.cat == "season" and not r.item then r.item = it.full end
                end
                if not m.seed and not it.hidden then
                    local num = tonumber(short:match("(%d+)$") or "") or 0
                    m.cats = { [cat] = true }
                    m.order = string.format("%02d%s%03d", rank, (short:gsub("%d+$", "")), num)
                    m.sub = paper and _L("\233\154\168\230\169\159\230\149\153\228\184\128\229\136\176\229\185\190\230\168\163", 1388) or _L("\230\149\153\239\188\154", 1389) .. joinNames(m.recs, 6)
                    local words = {}
                    for _, r in ipairs(m.recs) do words[#words + 1] = r.name .. " " .. r.id .. " " .. (r.alias or "") end
                    m.search = ET.skey(m.name .. " " .. it.full .. " " .. cat .. " " .. table.concat(words, " "))
                    out[#out + 1] = m
                end
            end
        end
    end
    table.sort(out, function(a, b) return a.order < b.order end)
    L.magCache = out
    return out
end

-- \229\150\174\233\160\133\239\188\154\232\163\156\228\184\138\231\172\172\228\186\140\232\161\140\229\176\143\229\173\151\229\146\140\227\128\140\229\147\170\232\163\161\232\131\189\229\173\184\229\136\176\227\128\141
function L.singles()
    if L.oneCache then return L.oneCache end
    L.mags()
    L.tapes()
    local rank = {}
    for i, c in ipairs(L.Cats) do rank[c[1]] = i end
    rank.season = 99
    local out = {}
    for _, e in ipairs(L.recipes()) do
        local from = nil
        for _, m in ipairs(e.src or {}) do if not m.seed then from = from or m end end
        e.mag = from
        e.cats = { [e.cat] = true }
        e.sub = (e.cat == "season" and _L("\231\168\174\230\164\141\229\173\163\231\175\128", 1390) or CAT_CN[e.cat] or e.cat) .. (from and " \194\183 " .. from.name or "")
        e.search = ET.skey(e.name .. " " .. e.id .. " " .. (e.alias or "") .. " " .. e.sub)
        e.order = string.format("%02d", rank[e.cat] or 50) .. (e.cat == "word" and tostring(#out) or e.name)
        out[#out + 1] = e
    end
    table.sort(out, function(a, b) return a.order < b.order end)
    L.oneCache = out
    return out
end

local function perkName(perk) return PerkFactory.getPerk(perk):getName() end

function L.skillBooks()
    if L.skillCache then return L.skillCache end
    local out = {}
    for _, b in ipairs(ET.bookList()) do
        if b.isSkill and not b.hidden then
            local perk = SkillBook[b.skill].perk
            local nm = perkName(perk)
            local lv = b.lvl == b.max and tostring(b.lvl) or b.lvl .. "-" .. b.max
            out[#out + 1] = { kind = "book", id = b.full, b = b, e = b.e, name = b.name, perk = perk, cats = { [nm] = true },
                sub = nm .. " " .. lv .. _L(" \231\180\154", 254), order = nm .. string.format("%02d", b.lvl), search = ET.skey(b.search .. " " .. nm) }
        end
    end
    table.sort(out, function(a, b) return a.order < b.order end)
    L.skillCache = out
    return out
end

local READ_CATS = { { _L("\229\176\143\232\170\170\230\155\184\231\177\141", 145), "^Book", "^Paperback" }, { _L("\233\155\156\232\170\140\230\188\171\231\149\171", 1391), "^Magazine", "^TVMagazine", "^ComicBook", "^HottieZ", "^ChildsPictureBook" }, { _L("\229\160\177\231\180\153", 1392), "^Newspaper" }, { _L("\229\133\182\228\187\150", 174) } }
function L.reads()
    if L.readCache then return L.readCache end
    local out = {}
    for _, b in ipairs(ET.bookList()) do
        if not b.isSkill and #b.recipes == 0 and not b.hidden and magCat(b.e.script:getName()) ~= _L("\229\156\150\231\180\153\229\137\170\229\160\177", 144) then
            local cat = _L("\229\133\182\228\187\150", 174)
            for _, c in ipairs(READ_CATS) do
                for i = 2, #c do if cat == _L("\229\133\182\228\187\150", 174) and b.e.script:getName():find(c[i]) then cat = c[1] end end
            end
            out[#out + 1] = { kind = "book", id = b.full, b = b, e = b.e, name = b.name, cats = { [cat] = true }, sub = cat, order = b.name, search = b.search }
        end
    end
    table.sort(out, function(a, b) return a.order < b.order end)
    L.readCache = out
    return out
end

-- ---------------- \233\140\132\229\131\143\229\184\182\227\128\129\229\133\137\231\155\164 ----------------
-- \232\135\186\232\169\158\232\163\161\231\154\132\228\187\163\231\162\188 -> \230\138\128\232\131\189\239\188\136\229\146\140\229\142\159\231\137\136\231\156\139\233\140\132\229\131\143\228\184\128\230\168\163\239\188\137
local CODE = { SPR = "Sprinting", LFT = "Lightfoot", NIM = "Nimble", SNE = "Sneak", BAA = "Axe", BUA = "Blunt", CRP = "Woodwork", COO = "Cooking",
    FRM = "Farming", DOC = "Doctor", ELC = "Electricity", MTL = "MetalWelding", FKN = "FlintKnapping", CRV = "Carving", AIM = "Aiming", REL = "Reloading",
    FIS = "Fishing", TRA = "Trapping", FOR = "PlantScavenging", TAI = "Tailoring", MEC = "Mechanics", SPE = "Spear", SBU = "SmallBlunt",
    LBA = "LongBlade", SBA = "SmallBlade", MAS = "Masonry", POT = "Pottery", BLA = "Blacksmith", GLA = "Glassmaking", HUS = "Husbandry",
    BUT = "Butchering", TRK = "Tracking" }
local MEDIA_CN = { ["Retail-VHS"] = _L("\233\155\182\229\148\174\233\140\132\229\131\143\229\184\182", 1393), ["Home-VHS"] = _L("\229\174\182\229\186\173\233\140\132\229\131\143\229\184\182", 1394), CDs = _L("\229\133\137\231\155\164", 1395) }

-- \228\184\128\229\143\165\232\135\186\232\169\158\230\149\153\228\187\128\233\186\188\239\188\154{ { perk, \231\182\147\233\169\151 } \230\136\150 { recipe = \229\144\141\229\173\151 } ... }\239\188\140\228\187\128\233\186\188\233\131\189\228\184\141\230\149\153\232\191\148\229\155\158 nil
local function teaches(codes)
    if not codes or codes == "" then return nil end
    local out, from = nil, 1
    while from <= #codes do
        local comma = codes:find(",", from, true) or #codes + 1
        local part = trim(codes:sub(from, comma - 1))
        from = comma + 1
        local key, op, rest = part:sub(1, 3), part:sub(4, 4), part:sub(5)
        if key == "RCP" then
            out = out or {}
            out[#out + 1] = { recipe = rest }
        elseif CODE[key] and op ~= "-" and tonumber(rest) then
            out = out or {}
            out[#out + 1] = { perk = Perks[CODE[key]], xp = 50 * tonumber(rest) }
        end
    end
    return out
end

function L.tapes()
    if L.tapeCache then return L.tapeCache end
    local item = {}
    for _, it in ipairs(ET.getItemCache()) do
        local c = it.script:getRecordedMediaCat()
        if c and not item[c] then item[c] = it end
    end
    local out, skills, seen = {}, {}, {}
    local rm = getZomboidRadio():getRecordedMedia()
    local cats = rm:getCategories()
    for i = 0, cats:size() - 1 do
        local c = cats:get(i)
        local all = rm:getAllMediaForCategory(c)
        for k = 0, all:size() - 1 do
            local md = all:get(k)
            local t = { kind = "tape", id = md:getId(), md = md, e = item[c], name = md:getTranslatedItemDisplayName(), guid = {}, gain = {}, xp = {}, recs = {},
                cats = { [MEDIA_CN[c] or c] = true } }
            local raw, sum = {}, {}
            for n = 0, md:getLineCount() - 1 do
                local ln = md:getLine(n)
                t.guid[n + 1] = ln:getTextGuid()
                local g = teaches(ln:getCodes())
                t.gain[n + 1] = g or false
                for _, x in ipairs(g or {}) do
                    if x.recipe then raw[#raw + 1] = x.recipe
                    else
                        local nm = perkName(x.perk)
                        if not sum[nm] then sum[nm] = { name = nm, perk = x.perk, xp = 0 }; table.insert(t.xp, sum[nm]) end
                        sum[nm].xp = sum[nm].xp + x.xp
                    end
                end
            end
            t.recs = L.resolve(raw)
            for _, r in ipairs(t.recs) do r.shown = r.shown or {}; table.insert(r.shown, t) end      -- \229\147\170\228\186\155\233\140\132\229\131\143\230\156\131\230\149\153\229\174\131
            local parts = {}
            for _, x in ipairs(t.xp) do
                parts[#parts + 1] = x.name .. " +" .. floor(x.xp)
                t.cats[_L("\230\149\153", 1396) .. x.name] = true
                if not seen[x.name] then seen[x.name] = true; skills[#skills + 1] = x.name end
            end
            if #t.recs > 0 then parts[#parts + 1] = joinNames(t.recs, 3); t.cats[_L("\230\149\153\233\133\141\230\150\185", 1397)] = true end
            t.sub = #parts > 0 and _L("\230\149\153\239\188\154", 1389) .. table.concat(parts, _L("\227\128\129", 70)) or MEDIA_CN[c] or c
            t.order = (#parts > 0 and "0" or "1") .. t.name
            t.search = ET.skey(t.name .. " " .. t.sub .. " " .. (MEDIA_CN[c] or c))
            if t.e then out[#out + 1] = t end
        end
    end
    table.sort(out, function(a, b) return a.order < b.order end)
    table.sort(skills)
    L.tapeCats = {}
    for _, s in ipairs(skills) do table.insert(L.tapeCats, _L("\230\149\153", 1396) .. s) end
    for _, s in ipairs({ _L("\230\149\153\233\133\141\230\150\185", 1397), _L("\233\155\182\229\148\174\233\140\132\229\131\143\229\184\182", 1393), _L("\229\174\182\229\186\173\233\140\132\229\131\143\229\184\182", 1394), _L("\229\133\137\231\155\164", 1395) }) do table.insert(L.tapeCats, s) end
    if #out > 0 then L.tapeCache = out end          -- \233\140\132\229\131\143\231\154\132\230\184\133\229\150\174\233\130\132\230\178\146\232\174\128\233\128\178\228\190\134\229\176\177\229\133\136\228\184\141\232\168\152
    return out
end

-- =====================================================================
-- \229\173\184\230\156\131 / \229\191\152\230\142\137 / \230\139\191\228\184\128\228\187\189\239\188\154\228\186\148\231\168\174\230\157\177\232\165\191\229\144\140\228\184\128\229\165\151\231\148\168\230\179\149
-- =====================================================================
-- \232\191\148\229\155\158 \231\139\128\230\133\139\230\150\135\229\173\151, 0 \230\178\146\229\173\184 / 1 \229\173\184\228\186\134\228\184\128\233\131\168\229\136\134 / 2 \229\133\168\230\156\131
function L.state(p, e)
    if e.kind == "one" then
        local k = L.knows(p, e)
        return k and _L("\229\183\178\229\173\184\230\156\131", 1398) or _L("\230\178\146\229\173\184\233\129\142", 1399), k and 2 or 0
    elseif e.kind == "mag" then
        if e.paper then return _L("\233\154\168\230\169\159", 605), 0 end
        local n, k = 0, 0
        for _, r in ipairs(e.recs) do if not r.free then n = n + 1; if L.knows(p, r) then k = k + 1 end end end
        if n == 0 then                             -- \232\163\161\233\157\162\230\149\153\231\154\132\230\156\172\228\190\134\229\176\177\230\156\131\239\188\140\229\143\170\231\156\139\232\174\128\233\129\142\230\178\146\230\156\137
            local read = p:getAlreadyReadBook():contains(e.id)
            return read and _L("\232\174\128\233\129\142", 1400) or _L("\230\178\146\232\174\128\233\129\142", 1401), read and 2 or 0
        end
        if k == n then return _L("\229\183\178\229\173\184\230\156\131", 1398), 2 end
        if k == 0 then return _L("\230\178\146\229\173\184\233\129\142", 1399), 0 end
        return _L("\229\173\184\230\156\131 ", 1402) .. k .. "/" .. n, 1
    elseif e.kind == "tape" then
        local n = 0
        for _, g in ipairs(e.guid) do if p:isKnownMediaLine(g) then n = n + 1 end end
        if n == 0 then return _L("\230\178\146\231\156\139\233\129\142", 1403), 0 end
        if n >= #e.guid then return _L("\231\156\139\229\174\140\228\186\134", 1404), 2 end
        return _L("\231\156\139\228\186\134 ", 1405) .. floor(n / #e.guid * 100) .. "%", 1
    end
    local st, done, outgrown = ET.bookState(p, e.b)
    if outgrown then return _L("\230\138\128\232\131\189\229\183\178\229\164\160", 1406), 2 end
    return st, done and 2 or p:getAlreadyReadPages(e.id) > 0 and 1 or 0
end

-- \231\156\139\233\129\142\231\154\132\230\175\143\228\184\128\229\143\165\233\140\132\229\131\143\232\135\186\232\169\158\239\188\136\230\173\187\229\190\140\230\143\155\230\150\176\232\167\146\232\137\178\230\153\130\231\185\188\230\137\191\239\188\137
function L.watched(p)
    local t = {}
    for _, e in ipairs(L.tapes()) do
        for _, g in ipairs(e.guid) do if p:isKnownMediaLine(g) then t[#t + 1] = g end end
    end
    return t
end

-- \229\146\140\231\156\159\231\154\132\232\174\128\229\174\140\227\128\129\231\156\139\229\174\140\228\184\128\230\168\163\227\128\130\232\191\148\229\155\158\230\156\137\230\178\146\230\156\137\229\173\184\229\136\176\230\150\176\230\157\177\232\165\191
function L.learn(p, e)
    if e.kind == "one" then return L.learnOne(p, e) end
    if e.kind == "mag" then
        if e.paper then return false end
        local new = false
        for _, id in ipairs(e.raw) do if p:learnRecipe(id) then new = true end end
        for _, r in ipairs(e.recs) do if not r.free and L.learnOne(p, r) then new = true end end
        local read = p:getAlreadyReadBook()
        if not read:contains(e.id) then read:add(e.id); new = true end
        return new
    end
    if e.kind == "tape" then
        local cut, new = SandboxVars.LevelForMediaXPCutoff or 99, false
        for i, g in ipairs(e.guid) do
            if not p:isKnownMediaLine(g) then
                p:addKnownMediaLine(g)
                new = true
                for _, x in ipairs(e.gain[i] or {}) do
                    if x.recipe then p:learnRecipe(x.recipe)
                    elseif p:getPerkLevel(x.perk) < cut then addXp(p, x.perk, x.xp) end
                end
            end
        end
        return new
    end
    local _, done = ET.bookReadState(p, e.b)
    ET.markBookRead(p, e.b, true)
    return not done
end

function L.forget(p, e)
    if e.kind == "one" then L.forgetOne(p, e)
    elseif e.kind == "mag" then
        L.forgetNames(p, e.raw)
        p:getAlreadyReadBook():remove(e.id)
        p:getReadLiterature():remove(e.id)
    elseif e.kind == "tape" then
        for _, g in ipairs(e.guid) do p:removeKnownMediaLine(g) end
    else ET.forgetBook(p, e.b, true) end
end

local function put(p, it)
    local sq = p:getCurrentSquare()
    if ET.toGround(p) and sq then sq:AddWorldInventoryItem(it, ZombRand(15, 86) / 100, ZombRand(15, 86) / 100, 0)
    else p:getInventory():AddItem(it) end
    return it
end
local function where(p) return ET.toGround(p) and _L("\239\188\136\229\156\176\228\184\138\239\188\137", 65) or _L("\239\188\136\232\131\140\229\140\133\239\188\137", 66) end

-- \229\143\170\230\149\153\233\128\153\228\184\128\230\168\163\231\154\132\229\156\150\231\180\153
function L.paper(p, e)
    local full = PAPER[e.cat] or "Base.SurvivalSchematic"
    local it = instanceItem(full)
    local l = ArrayList.new()
    l:add(e.id)
    it:setLearnedRecipes(l)
    local name = getScriptManager():FindItem(full):getDisplayName() .. ": " .. e.name
    it:setName(name)
    it:setCustomName(true)
    it:getModData().collectibleKey = name
    return put(p, it)
end
-- \230\139\191\228\184\128\228\187\189\227\128\130\229\150\174\233\160\133\231\181\166\230\149\153\229\174\131\231\154\132\233\155\156\232\170\140\239\188\140\230\178\146\230\156\137\233\155\156\232\170\140\230\149\153\229\176\177\231\181\166\228\184\128\229\188\181\229\156\150\231\180\153
function L.give(p, e, quiet)
    if e.kind == "tape" then
        local it = instanceItem(e.e.full)
        it:setRecordedMediaData(e.md)
        put(p, it)
    elseif e.kind == "one" and not e.mag then L.paper(p, e)
    else put(p, instanceItem(e.kind == "one" and e.mag.id or e.id)) end
    if not quiet then say(p, (e.kind == "one" and e.mag and e.mag.name or e.name) .. where(p)) end
    return true
end
function L.giveAll(p, rows, what)
    if #rows == 0 then warn(p, _L("\229\136\151\232\161\168\230\152\175\231\169\186\231\154\132", 781)); return end
    local list, seen = {}, {}
    for _, e in ipairs(rows) do
        local key = e.kind == "one" and e.mag and e.mag.id or e          -- \229\144\140\228\184\128\230\156\172\233\155\156\232\170\140\230\149\153\229\165\189\229\185\190\230\168\163\239\188\140\229\143\170\231\181\166\228\184\128\230\156\172
        if not seen[key] then seen[key] = true; list[#list + 1] = e end
    end
    batch(#list, function(i) return L.give(p, list[i], true) end, function(n) say(p, (what or _L("\230\139\191\228\186\134", 1407)) .. " " .. n .. _L(" \228\187\189", 1408) .. where(p)) end, 10)
end

-- =====================================================================
-- \233\160\129\233\157\162
-- =====================================================================
L.Tabs = {
    { id = "mag", name = _L("\230\138\128\232\131\189\233\155\156\232\170\140", 143), list = "mags", tip = _L("\232\174\128\228\186\134\229\176\177\229\173\184\230\156\131\233\133\141\230\150\185\229\146\140\231\159\165\232\173\152\231\154\132\233\155\156\232\170\140\227\128\129\229\156\150\231\180\153\239\188\154\229\166\130\228\189\149\228\189\191\231\148\168\231\153\188\233\155\187\230\169\159\227\128\129\230\177\189\232\187\138\231\182\173\228\191\174\227\128\129\233\135\145\229\183\165\227\128\129\233\141\155\233\128\160......", 1409),
      no = _L("\230\178\146\229\173\184\231\154\132", 1410), yes = _L("\229\173\184\233\129\142\231\154\132", 1411), give = _L("\230\139\191\228\184\128\230\156\172", 1412), learn = _L("\231\155\180\230\142\165\229\173\184\230\156\131", 1413), forget = _L("\229\191\152\230\142\137", 1414), learnTip = _L("\228\184\141\231\148\168\230\139\191\229\136\176\227\128\129\228\184\141\231\148\168\232\174\128\239\188\140\233\166\172\228\184\138\229\173\184\230\156\131\232\163\161\233\157\162\230\149\153\231\154\132\229\133\168\233\131\168", 1415), forgetTip = _L("\232\174\138\229\155\158\230\178\146\232\174\128\233\129\142\239\188\140\232\163\161\233\157\162\230\149\153\231\154\132\228\185\159\229\191\152\230\142\137", 1416) },
    { id = "one", name = _L("\229\150\174\233\160\133\231\159\165\232\173\152", 1417), list = "singles", tip = _L("\230\175\143\228\184\128\230\168\163\232\166\129\229\173\184\231\154\132\231\159\165\232\173\152\227\128\129\233\133\141\230\150\185\227\128\129\231\168\174\230\164\141\229\173\163\231\175\128\239\188\140\228\184\128\233\160\133\228\184\128\233\160\133\229\173\184\230\136\150\229\191\152", 1418),
      no = _L("\230\178\146\229\173\184\231\154\132", 1410), yes = _L("\229\173\184\233\129\142\231\154\132", 1411), give = _L("\230\139\191\230\149\153\229\174\131\231\154\132\230\155\184", 1419), learn = _L("\231\155\180\230\142\165\229\173\184\230\156\131", 1413), forget = _L("\229\191\152\230\142\137", 1414), giveTip = _L("\231\181\166\228\189\160\230\149\153\229\174\131\231\154\132\233\130\163\230\156\172\233\155\156\232\170\140\239\188\155\230\178\146\230\156\137\233\155\156\232\170\140\230\149\153\231\154\132\239\188\140\231\181\166\228\184\128\229\188\181\229\143\170\230\149\153\233\128\153\228\184\128\230\168\163\231\154\132\229\156\150\231\180\153", 1420), learnTip = _L("\233\166\172\228\184\138\229\173\184\230\156\131\233\129\184\228\184\173\231\154\132\233\128\153\228\184\128\230\168\163", 1421), forgetTip = _L("\229\143\170\229\191\152\230\142\137\233\128\153\228\184\128\230\168\163", 1422) },
    { id = "skill", name = _L("\230\138\128\232\131\189\230\155\184", 142), list = "skillBooks", tip = _L("\232\174\128\229\174\140\228\187\165\229\190\140\239\188\140\229\176\141\230\135\137\230\138\128\232\131\189\230\188\178\231\182\147\233\169\151\230\155\180\229\191\171", 1423),
      no = _L("\230\178\146\232\174\128\229\174\140", 1424), yes = _L("\232\174\128\229\174\140\231\154\132", 1425), give = _L("\230\139\191\228\184\128\230\156\172", 1412), learn = _L("\230\168\153\231\130\186\229\183\178\232\174\128", 1426), forget = _L("\233\129\186\229\191\152", 1427), learnTip = _L("\231\155\180\230\142\165\231\174\151\232\174\128\229\174\140\239\188\140\230\139\191\229\136\176\231\182\147\233\169\151\229\128\141\231\142\135", 1428), forgetTip = _L("\232\174\138\229\155\158\230\178\146\232\174\128\233\129\142\239\188\140\233\128\153\230\156\172\230\155\184\231\154\132\231\182\147\233\169\151\229\128\141\231\142\135\228\185\159\229\142\187\230\142\137", 1429) },
    { id = "tape", name = _L("\233\140\132\229\131\143\229\184\182", 1430), list = "tapes", tip = _L("\233\140\132\229\131\143\229\184\182\229\146\140\229\133\137\231\155\164\227\128\130\230\156\137\228\186\155\231\156\139\228\186\134\230\188\178\230\138\128\232\131\189\231\182\147\233\169\151\230\136\150\229\173\184\230\156\131\233\133\141\230\150\185", 1431),
      no = _L("\230\178\146\231\156\139\229\174\140", 1432), yes = _L("\231\156\139\229\174\140\231\154\132", 1433), give = _L("\230\139\191\228\184\128\231\155\164", 1434), learn = _L("\231\155\180\230\142\165\231\156\139\229\174\140", 1435), forget = _L("\231\149\182\228\189\156\230\178\146\231\156\139\233\129\142", 1436), learnTip = _L("\228\184\141\231\148\168\233\155\187\232\166\150\230\169\159\239\188\140\233\166\172\228\184\138\229\190\151\229\136\176\231\156\139\229\174\140\229\174\131\231\154\132\231\182\147\233\169\151\229\146\140\233\133\141\230\150\185", 1437), forgetTip = _L("\232\174\138\229\155\158\230\178\146\231\156\139\233\129\142\239\188\140\229\143\175\228\187\165\229\134\141\231\156\139\228\184\128\233\129\141\239\188\136\229\183\178\231\182\147\229\190\151\229\136\176\231\154\132\228\184\141\230\156\131\230\148\182\229\155\158\239\188\137", 1438) },
    { id = "read", name = _L("\229\176\143\232\170\170\229\160\177\229\136\138", 1439), list = "reads", tip = _L("\229\176\143\232\170\170\227\128\129\233\155\156\232\170\140\227\128\129\229\160\177\231\180\153\227\128\129\230\188\171\231\149\171\239\188\140\229\143\170\232\131\189\232\167\163\230\130\182", 1440),
      no = _L("\230\178\146\232\174\128\233\129\142", 1401), yes = _L("\232\174\128\233\129\142\231\154\132", 1441), give = _L("\230\139\191\228\184\128\230\156\172", 1412), learn = _L("\230\168\153\231\130\186\229\183\178\232\174\128", 1426), forget = _L("\233\129\186\229\191\152", 1427), learnTip = _L("\231\155\180\230\142\165\231\174\151\232\174\128\233\129\142", 1442), forgetTip = _L("\232\174\138\229\155\158\230\178\146\232\174\128\233\129\142", 1443) },
}
L.tabById = {}
for _, t in ipairs(L.Tabs) do L.tabById[t.id] = t end
L.tab, L.show = "mag", "all"
L.pick, L.cat, L.find = {}, {}, {}

-- \229\136\134\233\161\158\231\154\132\233\160\134\229\186\143
local function catList(tab, rows)
    local out, have = {}, {}
    for _, e in ipairs(rows) do for c in pairs(e.cats) do have[c] = true end end
    local function add(id, name) if have[id] then have[id] = nil; out[#out + 1] = { id = id, name = name or id } end end
    if tab == "mag" then for _, c in ipairs(MAG_CATS) do add(c[1]) end
    elseif tab == "one" then
        for _, c in ipairs(L.Cats) do add(c[1], c[2]) end
        local season = have.season
        have.season = nil
        for c in pairs(have) do out[#out + 1] = { id = c, name = c } end
        if season then out[#out + 1] = { id = "season", name = _L("\231\168\174\230\164\141\229\173\163\231\175\128", 1390) } end
        return out
    elseif tab == "tape" then for _, c in ipairs(L.tapeCats) do add(c) end
    elseif tab == "read" then for _, c in ipairs(READ_CATS) do add(c[1]) end end
    local rest = {}
    for c in pairs(have) do rest[#rest + 1] = c end
    table.sort(rest)
    for _, c in ipairs(rest) do add(c) end
    return out
end

-- \229\143\179\233\130\138\231\154\132\232\170\170\230\152\142\239\188\154\230\175\143\232\161\140 { t = \229\183\166\233\130\138\231\154\132\229\173\151, r = \229\143\179\233\130\138\231\154\132\229\173\151, ok = \229\164\160\228\184\141\229\164\160, head = \229\176\143\230\168\153\233\161\140, go = \233\155\153\230\147\138\229\129\154\228\187\128\233\186\188 }
local function detail(p, e, wrap)
    local out = {}
    local function head(t) out[#out + 1] = { t = t, head = true } end
    local function line(t, r, ok, go) out[#out + 1] = { t = t, r = r, ok = ok, go = go } end
    local function para(t) for _, s in ipairs(wrap(t)) do out[#out + 1] = { t = s, dim = true } end end
    local function recs(list)
        for _, r in ipairs(list) do
            if r.free then line(r.name, _L("\228\184\141\231\148\168\229\173\184", 1444), nil)
            else
                local k = L.knows(p, r)
                line(r.name, k and _L("\229\183\178\230\156\131", 1445) or _L("\230\178\146\229\173\184", 1446), k, function() if k then L.forgetOne(p, r) else L.learnOne(p, r) end end)
            end
        end
    end
    if e.kind == "mag" then
        if e.paper then
            para(_L("\229\133\167\229\174\185\230\152\175\233\154\168\230\169\159\231\154\132\239\188\140\230\175\143\229\188\181\230\149\153\228\184\128\229\136\176\229\185\190\230\168\163\227\128\130\230\131\179\230\140\135\229\174\154\229\133\167\229\174\185\239\188\154\229\136\176\227\128\140\229\150\174\233\160\133\231\159\165\232\173\152\227\128\141\232\163\161\233\129\184\229\165\189\239\188\140\233\187\158\227\128\140\230\139\191\229\188\181\229\156\150\231\180\153\227\128\141\227\128\130", 1447))
        else head(_L("\232\163\161\233\157\162\230\149\153\239\188\136\233\155\153\230\147\138\229\150\174\231\141\168\229\173\184\230\156\131\230\136\150\229\191\152\230\142\137\239\188\137", 1448)); recs(e.recs) end
    elseif e.kind == "one" then
        if e.tip then para(e.tip) end
        local r = e.r
        if r and r:getRequiredSkillCount() > 0 then
            head(_L("\229\129\154\231\154\132\230\153\130\229\128\153\232\166\129\231\154\132\230\138\128\232\131\189", 1449))
            for i = 0, r:getRequiredSkillCount() - 1 do
                local s = r:getRequiredSkill(i)
                local lv = p:getPerkLevel(s:getPerk())
                line(perkName(s:getPerk()) .. " " .. s:getLevel() .. _L(" \231\180\154", 254), _L("\228\189\160 ", 1450) .. lv .. _L(" \231\180\154", 254), lv >= s:getLevel())
            end
        end
        if r and r:getAutoLearnAnySkillCount() + r:getAutoLearnAllSkillCount() > 0 then
            head(_L("\230\138\128\232\131\189\231\183\180\229\136\176\228\186\134\230\156\131\232\135\170\229\183\177\229\173\184\230\156\131", 1451))
            for i = 0, r:getAutoLearnAnySkillCount() - 1 do
                local s = r:getAutoLearnAnySkill(i)
                line(perkName(s:getPerk()) .. " " .. s:getLevel() .. _L(" \231\180\154", 254))
            end
            for i = 0, r:getAutoLearnAllSkillCount() - 1 do
                local s = r:getAutoLearnAllSkill(i)
                line(perkName(s:getPerk()) .. " " .. s:getLevel() .. _L(" \231\180\154", 254))
            end
        end
        head(_L("\229\147\170\232\163\161\232\131\189\229\173\184\229\136\176\239\188\136\233\155\153\230\147\138\229\142\187\231\156\139\233\130\163\230\156\172\239\188\137", 1452))
        local n = 0
        local function link(tab, to, kind)
            n = n + 1
            line(to.name, kind, nil, function() L.tab, L.pick[tab], L.cat[tab], L.find[tab], L.show = tab, to, nil, nil, "all"; return true end)
        end
        for _, m in ipairs(e.src or {}) do if not m.seed then link("mag", m, _L("\233\155\156\232\170\140", 1453)) end end
        for _, t in ipairs(e.shown or {}) do link("tape", t, _L("\233\140\132\229\131\143", 1454)) end
        for _, m in ipairs(e.src or {}) do if m.seed and not tostring(m.e.full):find("_Empty") then n = n + 1; line(m.name, _L("\231\168\174\229\173\144\229\140\133", 1456)) end end
        if n == 0 then line(_L("\233\155\156\232\170\140\229\146\140\233\140\132\229\131\143\233\131\189\228\184\141\230\149\153\239\188\140\229\143\175\228\187\165\230\139\191\229\188\181\229\156\150\231\180\153", 1457)) end
    elseif e.kind == "tape" then
        if #e.xp + #e.recs == 0 then para(_L("\231\156\139\228\186\134\229\143\170\232\131\189\232\167\163\230\130\182\239\188\140\228\184\141\230\149\153\230\157\177\232\165\191\227\128\130", 1458))
        else
            head(_L("\231\156\139\229\174\140\229\190\151\229\136\176", 1459))
            for _, x in ipairs(e.xp) do line(x.name, "+" .. floor(x.xp) .. _L(" \231\182\147\233\169\151", 1460), true) end
            recs(e.recs)
            local cut = SandboxVars.LevelForMediaXPCutoff
            if #e.xp > 0 and cut then para(_L("\230\138\128\232\131\189\229\136\176 ", 1461) .. cut .. _L(" \231\180\154\228\187\165\229\190\140\239\188\140\231\156\139\233\140\132\229\131\143\228\184\141\229\134\141\230\188\178\231\182\147\233\169\151\239\188\136\230\178\153\231\155\146\232\168\173\231\189\174\232\163\161\232\131\189\230\148\185\239\188\137\227\128\130", 1462)) end
        end
    else
        local b = e.b
        if b.isSkill then
            local perk, mult = ET._bookMultiplier(b, b.pages)
            local lv = p:getPerkLevel(perk)
            line(_L("\230\138\128\232\131\189", 1314), perkName(perk))
            line(_L("\233\129\169\229\144\136", 1463), _L("\229\141\135 ", 1464) .. e.sub:match("([%d%-]+)") .. _L(" \231\180\154\230\153\130\232\174\128", 1465))
            line(_L("\232\174\128\229\174\140\231\182\147\233\169\151", 1466), "\195\151" .. floor(mult * 10 + 0.5) / 10)
            line(_L("\228\189\160\231\143\190\229\156\168", 1467), lv .. _L(" \231\180\154", 254), lv + 1 >= b.lvl and lv < b.max)
        else para(_L("\229\143\170\232\131\189\232\167\163\230\130\182\239\188\140\228\184\141\230\149\153\230\157\177\232\165\191\227\128\130", 1468)) end
        if b.pages and b.pages > 0 then line(_L("\233\160\129\230\149\184", 1469), p:getAlreadyReadPages(b.full) .. " / " .. b.pages) end
    end
    return out
end

L._detail = detail

local function pages(W, K)
    local C, FS, BTN_H, CX, CW, CY, CB = K.C, K.FS, K.BTN_H, K.CX, K.CW, K.CY, K.CB
    local textW, wrapText = K.textW, K.wrapText
    local GAP = 10

    local function fit(s, w)
        if textW(s) <= w then return s end
        while #s > 1 and textW(s .. "...") > w do s = s:sub(1, #s - 1) end
        return s .. "..."
    end
    local function text(l, s, x, y, c) l:drawText(s, x, y, c.r, c.g, c.b, 1, UIFont.Small) end
    local function right(l, s, x, y, c) l:drawTextRight(s, x, y, c.r, c.g, c.b, 1, UIFont.Small) end
    local function row(self, x, y, w, list, cur, fn)
        local bw = floor((w - (#list - 1) * 6) / #list)
        for i, r in ipairs(list) do
            self:button(x + (i - 1) * (bw + 6), y, bw, r[2], function() fn(r[1]) end, r[3], cur == r[1] and "accent" or nil)
        end
    end
    -- \229\156\150\230\168\153\239\188\154\231\137\169\229\147\129\231\154\132\232\178\188\229\156\150\239\188\140\233\133\141\230\150\185\231\148\168\230\136\144\229\147\129\231\154\132\229\156\150
    local function icon(e)
        if e.tex == nil then
            local tex = e.r and e.r:getIconTexture()
            local it = e.e or e.item and itemOf(e.item) or e.mag and e.mag.e
            if not tex and it then tex = ET.itemTexture(it) end
            e.tex = tex or false
        end
        return e.tex or nil
    end

    function W:page_books()
        local p = self.player
        local tab = L.tabById[L.tab] or L.Tabs[1]
        local tid = tab.id
        local y = CY
        -- \231\172\172\228\184\128\232\161\140\239\188\154\228\186\148\231\168\174\230\157\177\232\165\191
        local tabs = {}
        for i, t in ipairs(L.Tabs) do tabs[i] = { t.id, t.name, t.tip } end
        row(self, CX, y, CW, tabs, tid, function(id) L.tab = id; self.needRefresh = true end)
        y = y + BTN_H + 8
        -- \231\172\172\228\186\140\232\161\140\239\188\154\230\144\156\231\180\162\227\128\129\229\143\170\231\156\139\229\147\170\228\186\155
        local all = L[tab.list]()
        local sw = floor(CW * 0.52)
        local lst, cats, info, fill
        local box = self:searchBox(CX, y, sw, function() L.find[tid] = self.searches[1].box:getText(); fill() end)
        if L.find[tid] then box:setText(L.find[tid]); self.searches[1].last = L.find[tid] end
        row(self, CX + sw + GAP, y, CW - sw - GAP, { { "all", _L("\229\133\168\233\131\168", 911) }, { "no", tab.no }, { "yes", tab.yes } }, L.show,
            function(id) L.show = id; self.needRefresh = true end)
        y = y + BTN_H + 8

        local catW, detW = floor(CW * 0.19), floor(CW * 0.33)
        local mx, mw = CX + catW + GAP, CW - catW - detW - GAP * 2
        local dx = CX + CW - detW

        -- \229\183\166\239\188\154\229\136\134\233\161\158\239\188\140\229\143\179\233\130\138\231\154\132\230\149\184\229\173\151\230\152\175\227\128\140\229\173\184\230\156\131 / \228\184\128\229\133\177\227\128\141
        cats = self:list(CX, y, catW, CB - y, FS + 12)
        local catRows = catList(tid, all)
        table.insert(catRows, 1, { name = _L("\229\133\168\233\131\168", 911) })
        cats.drawRow = function(l, c, ry, w)
            local n = c.n > 0 and c.know .. "/" .. c.n or tostring(c.rnd)
            local ty = ry + (l.rowH - FS) / 2
            if c.fitW ~= w then c.fitW, c.short = w, fit(c.name, w - textW(n) - 22) end
            text(l, c.short, 8, ty, C.text)
            right(l, n, w - 6, ty, c.n > 0 and c.know == c.n and C.accent or C.dim)
        end
        cats.onClick = function(c) L.cat[tid] = c.id; fill() end

        -- \228\184\173\239\188\154\229\136\151\232\161\168\239\188\140\230\175\143\230\162\157\229\133\169\232\161\140
        lst = self:list(mx, y, mw, CB - y, FS * 2 + 12)
        lst.emptyText = _L("\230\178\146\230\156\137\231\172\166\229\144\136\231\154\132", 1470)
        lst.drawRow = function(l, e, ry, w)
            local tex = icon(e)
            local size = l.rowH - 10
            if tex then l:drawTextureScaledAspect2(tex, 6, ry + 4, size, size, 1, 1, 1, 1) end
            local x = size + 14
            if e.fitW ~= w or e.fitS ~= e.st then
                e.fitW, e.fitS = w, e.st
                e.short, e.short2 = fit(e.name, w - x - textW(e.st) - 18), fit(e.sub, w - x - 8)
            end
            text(l, e.short, x, ry + 4, C.text)
            right(l, e.st, w - 8, ry + 4, e.know == 2 and C.accent or e.know == 1 and C.text or C.dim)
            text(l, e.short2, x, ry + FS + 6, C.dim)
        end

        -- \229\143\179\239\188\154\232\170\170\230\152\142\229\146\140\230\140\137\233\136\149
        local headH = 52
        local btnY = CB - 4 * (BTN_H + 6) + 6
        info = self:list(dx, y + headH + 6, detW, btnY - 12 - y - headH - 6, FS + 8)
        info.drawRow = function(l, r, ry, w)
            local ty = ry + (l.rowH - FS) / 2
            local rw = r.r and textW(r.r) + 12 or 0
            if r.fitW ~= w then r.fitW, r.short = w, fit(r.t, w - rw - 14) end
            text(l, r.short, 8, ty, r.head and C.accent or r.dim and C.dim or C.text)
            if r.r then right(l, r.r, w - 6, ty, r.ok and C.accent or C.dim) end
        end
        local cur = nil
        local function showInfo(keep)
            info:setRows(cur and detail(p, cur, function(t) return wrapText(t, detW - 28) end) or {}, keep)
        end
        local function choose(e) cur = e; L.pick[tid] = e; showInfo() end
        lst.onClick = choose

        fill = function(keep)
            local q = ET.skey(trim(L.find[tid] or ""))
            local cat, rows = L.cat[tid], {}
            for _, c in ipairs(catRows) do c.n, c.know, c.rnd = 0, 0, 0 end      -- rnd\239\188\154\229\133\167\229\174\185\233\154\168\230\169\159\231\154\132\229\156\150\231\180\153\239\188\140\230\178\146\230\156\137\229\173\184\228\184\141\229\173\184\230\156\131
            for _, e in ipairs(all) do
                e.st, e.know = L.state(p, e)
                for _, c in ipairs(catRows) do
                    if not c.id or e.cats[c.id] then
                        if e.paper then c.rnd = c.rnd + 1 else c.n = c.n + 1 end
                        if e.know == 2 then c.know = c.know + 1 end
                    end
                end
                if (not cat or e.cats[cat]) and (q == "" or e.search:find(q, 1, true))
                    and (L.show == "all" or (L.show == "yes") == (e.know == 2)) then rows[#rows + 1] = e end
            end
            local old = lst.selected
            cats:setRows(catRows, true)
            cats.selected = 1
            for i, c in ipairs(catRows) do if c.id == cat then cats.selected = i end end
            lst:setRows(rows, keep)
            lst.selected = 0
            for i, e in ipairs(rows) do if e == L.pick[tid] then lst.selected = i end end
            if lst.selected == 0 and #rows > 0 then lst.selected = keep and math.max(1, min(old, #rows)) or 1 end
            if not keep and lst.selected > 1 then lst:ensureVisible(lst.selected) end
            cur = rows[lst.selected]
            if cur then L.pick[tid] = cur end
            showInfo(keep)
            local know = 0
            for _, e in ipairs(rows) do if e.know == 2 then know = know + 1 end end
            self.statusRight = _L("\229\133\177 ", 807) .. #rows .. _L("\239\188\140\229\183\178\230\156\137 ", 1471) .. know
        end

        local function learn(e)
            if e.paper then warn(p, _L("\229\156\150\231\180\153\230\149\153\228\187\128\233\186\188\230\152\175\233\154\168\230\169\159\231\154\132\239\188\140\229\136\176\227\128\140\229\150\174\233\160\133\231\159\165\232\173\152\227\128\141\232\163\161\230\140\145", 1472)); return end
            if L.learn(p, e) then say(p, tab.learn .. _L("\239\188\154", 916) .. e.name) else warn(p, _L("\229\183\178\231\182\147\230\156\131\228\186\134\239\188\154", 1473) .. e.name) end
            fill(true)
        end
        local function forget(e)
            L.forget(p, e)
            say(p, tab.forget .. _L("\239\188\154", 916) .. e.name .. ((tid == "mag" or tid == "one") and cheatNote(p) or ""))
            fill(true)
        end
        local function need(fn) return function() if cur then fn(cur) else warn(p, _L("\229\133\136\229\156\168\229\136\151\232\161\168\232\163\161\233\129\184\228\184\128\229\128\139", 1474)) end end end
        lst.onDouble = function(e) choose(e); if e.know == 2 then forget(e) else learn(e) end end
        info.onDouble = function(r)
            if not r.go then return end
            if r.go() then self.needRefresh = true else fill(true) end
        end

        local by = btnY
        local bw = floor((detW - 6) / 2)
        self:button(dx, by, bw, tab.give, need(function(e) L.give(p, e) end), tab.giveTip or _L("\231\181\166\228\189\160\228\184\128\228\187\189\231\156\159\231\154\132\239\188\140", 1475) .. (ET.toGround(p) and _L("\230\148\190\229\156\168\232\133\179\228\184\139", 1476) or _L("\230\148\190\233\128\178\232\131\140\229\140\133\232\163\161", 5875)) .. _L("\239\188\136\229\156\168\227\128\140\229\191\171\230\141\183\231\137\169\232\179\135\227\128\141\233\160\129\229\143\175\228\187\165\230\148\185\230\148\190\229\147\170\239\188\137", 1477), "accent")
        self:button(dx + bw + 6, by, bw, tab.learn, need(learn), tab.learnTip, "accent")
        by = by + BTN_H + 6
        self:button(dx, by, bw, tab.forget, need(forget), tab.forgetTip, "danger")
        if tid == "one" then
            self:button(dx + bw + 6, by, bw, _L("\230\139\191\229\188\181\229\156\150\231\180\153", 1478), need(function(e) L.paper(p, e); say(p, e.name .. _L(" \231\154\132\229\156\150\231\180\153", 1479) .. where(p)) end), _L("\231\181\166\228\189\160\228\184\128\229\188\181\229\143\170\230\149\153\233\128\153\228\184\128\230\168\163\231\154\132\229\156\150\231\180\153\239\188\140\232\174\128\228\186\134\230\137\141\230\156\131", 1480))
        end
        by = by + BTN_H + 6
        self:button(dx, by, bw, tid == "tape" and _L("\229\133\168\233\131\168\231\156\139\229\174\140", 5876) or (tid == "mag" or tid == "one") and _L("\229\133\168\233\131\168\229\173\184\230\156\131", 5877) or _L("\229\133\168\233\131\168\229\183\178\232\174\128", 5878), function()
            local n = 0
            for _, e in ipairs(lst.rows) do if L.learn(p, e) then n = n + 1 end end
            say(p, _L("\229\136\151\232\161\168\232\163\161\231\154\132\233\131\189\229\173\184\228\186\134\239\188\140\230\150\176\231\154\132\230\156\137 ", 1483) .. n .. _L(" \229\128\139", 910))
            fill(true)
        end, _L("\229\136\151\232\161\168\232\163\161\231\143\190\229\156\168\233\161\175\231\164\186\231\154\132\229\133\168\233\131\168\239\188\136\229\133\136\231\148\168\229\183\166\233\130\138\231\154\132\229\136\134\233\161\158\227\128\129\230\144\156\231\180\162\231\184\174\229\176\143\231\175\132\229\156\141\239\188\137", 1484))
        self:button(dx + bw + 6, by, bw, _L("\230\175\143\230\168\163\230\139\191\228\184\128\228\187\189", 1485), function() L.giveAll(p, lst.rows) end, _L("\229\136\151\232\161\168\232\163\161\231\143\190\229\156\168\233\161\175\231\164\186\231\154\132\230\175\143\230\168\163\231\181\166\228\184\128\228\187\189\239\188\140\229\143\175\232\131\189\229\190\136\229\164\154", 1486), "confirm")
        by = by + BTN_H + 6
        self:button(dx, by, detW, tid == "tape" and _L("\229\136\151\232\161\168\232\163\161\229\133\168\233\131\168\231\149\182\228\189\156\230\178\146\231\156\139\233\129\142", 1487) or _L("\229\136\151\232\161\168\232\163\161\229\133\168\233\131\168\229\191\152\230\142\137", 1488), function()
            local n = #lst.rows
            for _, e in ipairs(lst.rows) do L.forget(p, e) end
            say(p, _L("\229\191\152\230\142\137\228\186\134 ", 1489) .. n .. _L(" \229\128\139", 910) .. ((tid == "mag" or tid == "one") and cheatNote(p) or ""))
            fill(true)
        end, _L("\229\136\151\232\161\168\232\163\161\231\143\190\229\156\168\233\161\175\231\164\186\231\154\132\229\133\168\233\131\168\229\191\152\230\142\137\239\188\136\229\133\136\231\148\168\229\183\166\233\130\138\231\154\132\229\136\134\233\161\158\227\128\129\230\144\156\231\180\162\231\184\174\229\176\143\231\175\132\229\156\141\239\188\137", 1490), "confirm")

        self.pageRender = function(win)
            win:drawRect(dx, y, detW, headH, 1, C.card.r, C.card.g, C.card.b)
            if not cur then return end
            local tex = icon(cur)
            if tex then win:drawTextureScaledAspect2(tex, dx + 6, y + 6, 40, 40, 1, 1, 1, 1) end
            if cur.headW ~= detW then cur.headW, cur.lines = detW, wrapText(cur.name, detW - 62) end
            local n = min(2, #cur.lines)
            for i = 1, n do text(win, i == 2 and #cur.lines > 2 and fit(cur.lines[2] .. (EndLang.en and "..." or "......"), detW - 62) or cur.lines[i], dx + 54, y + headH / 2 - n * (FS + 2) / 2 + (i - 1) * (FS + 2), C.accent) end
        end
        fill()
        self.hint = tab.tip .. _L("\227\128\130\233\155\153\230\147\138\239\188\154\230\178\146\229\173\184\231\154\132\229\173\184\230\156\131\239\188\140\229\173\184\233\129\142\231\154\132\229\191\152\230\142\137\227\128\130", 1491)
    end
end

ET._uiExtra = ET._uiExtra or {}
table.insert(ET._uiExtra, pages)
-- \230\184\133\229\150\174\231\172\172\228\184\128\230\172\161\232\166\129\230\149\180\231\144\134\229\176\143\229\141\138\231\167\146\239\188\140\232\182\129\232\188\137\229\133\165\231\149\171\233\157\162\233\130\132\230\178\146\230\182\136\229\164\177\229\133\136\229\129\154\229\165\189\239\188\140\230\137\147\233\150\139\233\160\129\233\157\162\229\176\177\228\184\141\230\156\131\233\160\147\228\184\128\228\184\139
Events.OnGameStart.Add(ET._guarded(_L("\230\155\184\231\177\141\230\184\133\229\150\174", 1492), function() L.singles(); L.skillBooks() end, "trainer"))
