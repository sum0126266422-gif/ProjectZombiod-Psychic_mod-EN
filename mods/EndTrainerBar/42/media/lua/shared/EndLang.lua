-- EndLang.lua : the language of the three mods (the same file is in all three, and on servers too)
-- The scripts contain the Chinese texts; _L(text, number) answers the Chinese text or the English one from EndLangEN.lua.
-- Which language: 1. the player's own choice (Zomboid/Lua/EndLang.txt, set in the options of the mods), 2. 42/lang.txt in the folder of the mod (EN = the English package), 3. the language of the game
EndLang = EndLang or {}
local E = EndLang
local function firstLine(r)
    if not r then return nil end
    local s = r:readLine()
    r:close()
    s = s and string.upper((string.gsub(s, "%s", ""))) or nil
    return (s == "EN" or s == "CN") and s or nil
end
-- Since 42.23 every mod keeps its files in a folder of its own (Zomboid/mod_storage/endtrainerbar). Reading still finds older files in Zomboid/Lua.
function E.reader(name) if getModStorage then return getModStorage():reader(name) end return getFileReader(name, false) end
function E.writer(name) if getModStorage then return getModStorage():writer(name) end return getFileWriter(name, true, false) end
function E.own() local ok, v = pcall(function() return firstLine(E.reader("EndLang.txt")) end) return ok and v or nil end
function E.package()
    for _, m in ipairs({ "EndTrainerBar", "EndEsper" }) do
        local ok, v = pcall(function() return firstLine(getModFileReader(m, "lang.txt", false)) end)
        if ok and v then return v end
    end
    return nil
end
local ok, g = pcall(function() return Translator.getLanguage():name() end)
E.game = ok and g or "EN"
E.canCN = E.game == "CH" or E.game == "CN"                    -- the fonts of the other languages have no Chinese letters
E.id = E.own() or E.package() or (E.canCN and "CN" or "EN")
if E.id == "CN" and not E.canCN then E.id = "EN" end
function E.use(id) E.en = id == "EN" and E.EN or nil end
-- the choice of the player: "EN", "CN" or nil = automatic; works after a restart
function E.choose(id)
    local w = E.writer("EndLang.txt")
    if not w then return end
    w:write(id or "AUTO"); w:close()
    E.next = id or E.package() or (E.canCN and "CN" or "EN")
end
function _L(s, n)
    local e = E.en
    return e and e[n] or s
end
-- both wordings of a text (for names that stand in a save)
function _LB(s, n) return s, E.EN and E.EN[n] or s end
-- a server does not know who will read its texts: it sends number + Chinese text, and every client turns that into its own language with plain()
if isServer() then
    function _L(s, n) return "\1" .. n .. "\3" .. s .. "\2" end
end
-- (the game hands only the first capture to a function, so number and text come as one piece)
local function one(s)
    local i = s:find("\3", 1, true)
    if not i then return s end
    local e = E.en
    return e and e[tonumber(s:sub(1, i - 1))] or s:sub(i + 1)
end
function E.plain(s) return (string.gsub(tostring(s), "\1([^\2]*)\2", one)) end
