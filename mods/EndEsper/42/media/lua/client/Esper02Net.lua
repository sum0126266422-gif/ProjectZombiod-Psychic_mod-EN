-- =====================================================================
--  \232\182\133\232\131\189\229\138\155 \194\183 \232\129\175\230\169\159\239\188\154\232\170\176\232\131\189\231\148\168\227\128\129\229\146\140\230\156\141\229\139\153\229\153\168\232\170\170\232\169\177
--  \229\150\174\230\169\159\230\153\130\233\128\153\232\163\161\228\187\128\233\186\188\233\131\189\228\184\141\229\129\154\227\128\130\232\129\175\230\169\159\230\153\130\239\188\154\230\156\141\228\184\187\239\188\136\232\135\170\229\183\177\233\150\139\230\156\141\231\154\132\228\186\186\227\128\129\231\174\161\231\144\134\229\147\161\239\188\137\229\133\168\233\131\168\232\131\189\231\148\168\239\188\155\229\133\182\228\187\150\231\142\169\229\174\182\229\143\170\230\156\137\229\150\157\228\186\134\232\151\165\229\138\145\227\128\129\232\174\128\228\186\134\232\166\186\233\134\146\229\141\183\232\187\184\230\137\141\230\156\137\229\176\141\230\135\137\231\154\132\232\131\189\229\138\155
--  Project Zomboid B42
-- =====================================================================
local ES = Esper
if not ES or not ES.z then return end
local min, max, floor = math.min, math.max, math.floor
ES.mp = isClient()
-- \228\189\160\230\152\175\228\184\141\230\152\175\230\156\141\228\184\187\239\188\136\229\150\174\230\169\159\230\176\184\233\129\160\230\152\175\239\188\137\227\128\130\229\133\169\231\167\146\230\159\165\228\184\128\230\172\161\229\176\177\229\164\160
local bossV, bossT, conn = false, -1, false                         -- conn\239\188\154\229\183\178\231\182\147\233\128\163\228\184\138\230\156\141\229\139\153\229\153\168\239\188\136\230\178\146\233\128\163\228\184\138\231\154\132\230\153\130\229\128\153\229\149\143\230\172\138\233\153\144\239\188\140\233\129\138\230\136\178\230\156\131\229\160\177\233\140\175\239\188\137
if Events.OnConnected then Events.OnConnected.Add(function() conn, bossT = true, -1 end); Events.OnDisconnect.Add(function() conn, bossT = false, -1 end) end
function ES.boss()
    if not isClient() then return true end
    local t = getTimestampMs()
    if t < bossT then return bossV end
    bossT = t + 2000
    local p = getSpecificPlayer(0)
    local r = p and p:getAccessLevel() or conn and getAccessLevel() or nil
    bossV = isCoopHost() == true or r ~= nil and tostring(r):lower() == "admin"
    return bossV
end
function ES.linked() if not conn then conn, bossT = true, -1 end end            -- \230\150\176\232\167\146\232\137\178\233\160\129\233\157\162\233\161\175\231\164\186\229\135\186\228\190\134\239\188\140\232\170\170\230\152\142\229\183\178\231\182\147\233\128\163\228\184\138\228\186\134
function ES.send(cmd, a) local p = getSpecificPlayer(0); if p and isClient() then sendClientCommand(p, "Esper", cmd, a or {}) end end
-- \230\156\141\228\184\187\230\138\138\229\141\183\232\187\184\227\128\129\232\151\165\229\138\145\231\155\180\230\142\165\230\148\190\233\128\178\229\136\165\228\186\186\231\154\132\232\131\140\229\140\133\227\128\130giftTo\239\188\1540 \232\135\170\229\183\177 / "all" \229\133\182\228\187\150\230\137\128\230\156\137\228\186\186 / \229\156\168\231\183\154\231\183\168\232\153\159
ES.giftTo = 0
function ES.friends()
    local l, r, me = getOnlinePlayers(), {}, getSpecificPlayer(0)
    if not l or not me then return r end
    for i = 0, l:size() - 1 do local q = l:get(i); if q and q:getOnlineID() ~= me:getOnlineID() then r[#r + 1] = { id = q:getOnlineID(), name = q:getUsername() } end end
    table.sort(r, function(a, b) return a.name < b.name end)
    return r
end
-- \231\143\190\229\156\168\231\153\188\231\181\166\232\170\176\239\188\154\229\144\141\229\173\151\239\188\155\231\153\188\231\181\166\232\135\170\229\183\177\230\152\175 nil\227\128\130\233\130\163\229\128\139\228\186\186\232\181\176\228\186\134\229\176\177\232\174\138\229\155\158\232\135\170\229\183\177
function ES.giftName()
    if not ES.mp or ES.giftTo == 0 then return nil end
    if ES.giftTo == "all" then return _L("\229\133\182\228\187\150\230\137\128\230\156\137\228\186\186", 5927) end
    for _, q in ipairs(ES.friends()) do if q.id == ES.giftTo then return q.name end end
    ES.giftTo = 0
end
-- items\239\188\154{ \231\137\169\229\147\129, \231\137\169\229\147\129, ... }\239\188\140\229\144\140\230\168\163\231\154\132\229\144\136\230\136\144\228\184\128\228\187\189
function ES.gift(items)
    local l = {}
    for _, it in ipairs(items) do
        local last, s = l[#l], it:getModData().espS
        if last and last[1] == it:getFullType() and last[4] == it:getName() then last[2] = last[2] + 1 else l[#l + 1] = { it:getFullType(), 1, { espS = s }, it:getName() } end
    end
    ES.send("gift", { to = ES.giftTo, l = l })
end
-- \232\129\175\230\169\159\230\153\130\229\129\154\228\184\141\229\136\176\231\154\132\229\139\149\228\189\156\239\188\136\232\166\129\230\134\145\231\169\186\233\128\160\230\174\173\229\177\141\227\128\129\230\148\185\230\149\180\229\128\139\228\184\150\231\149\140\231\154\132\239\188\137
ES.soloOnly = { raise = true, saveload = true }
-- \229\173\152\230\170\148\239\188\154\232\129\175\230\169\159\230\153\130\232\135\170\229\183\177\231\154\132\230\149\184\230\147\154\232\166\129\228\184\187\229\139\149\229\130\179\231\181\166\230\156\141\229\139\153\229\153\168\230\137\141\230\156\131\228\191\157\229\173\152
-- \232\135\170\229\183\177\231\154\132\232\131\189\229\138\155\227\128\129\232\151\165\229\138\145\227\128\129\232\168\173\231\189\174\230\156\137\232\174\138\229\140\150\229\176\177\229\130\179\239\188\136\229\185\190\231\167\146\231\156\139\228\184\128\230\172\161\239\188\137
local sigOld, sigT = nil, 0
local function ser(v) if type(v) ~= "table" then return tostring(v) end local k = {}; for a, b in pairs(v) do k[#k + 1] = tostring(a) .. "=" .. ser(b) end; table.sort(k); return "{" .. table.concat(k, ",") .. "}" end
function ES.netTick()
    if not ES.mp then return end
    local t = getTimestampMs()
    if t < sigT then return end
    sigT = t + 4000
    local p = ES.me()
    if not p or p:isDead() then return end
    local md = p:getModData()
    local s = ser(md.Esper) .. ser(md.EsperConf) .. ser(md.EndTrainer)          -- \229\191\171\230\141\183\230\172\132\231\154\132\230\147\186\230\179\149\228\185\159\229\156\168\233\128\153\232\163\161\233\157\162
    if s == sigOld then return end
    local first = sigOld == nil
    sigOld = s
    p:transmitModData()
    if ES.boss() then local g = ES.conf(); ES.send("conf", { noPotion = g.noPotion, scrOn = g.mpScroll, potAll = g.potAll, awkAll = g.awkAll, washF = g.washF, potLuck = g.potLuck, scrLuck = g.scrLuck, noPvp = g.noPvp }) end
    if first then ES.send("hello") end
end
-- \229\177\172\230\128\167\231\184\189\230\149\184\239\188\154\230\156\137\232\174\138\229\140\150\230\137\141\231\153\188
local SENT = { "guard", "regen", "stamina", "endreg", "hunger", "thirst", "fatigue", "stress", "panic", "pain", "mood", "wound", "carry", "xp" }
local FLAGS = { "notire", "nofood", "nosleep", "nobleed", "noinfect", "nobreak", "novirus", "nopoison", "god", "cold", "heat" }
local sentKey, sentAt = "", 0
function ES.sendSum(t)
    if not ES.mp or t < sentAt then return end
    sentAt = t + 1
    local s, a, k = ES.sum, {}, {}
    for _, n in ipairs(SENT) do local v = s[n] or 0; if v ~= 0 then v = floor(v * 1000 + 0.5) / 1000; a[n] = v; k[#k + 1] = n .. v end end
    for _, n in ipairs(FLAGS) do if s[n] then a[n] = true; k[#k + 1] = n end end
    if ES.pal and ES.pal.immune() then a.sys = true; k[#k + 1] = "sys" end          -- \231\179\187\231\181\177\231\180\154\239\188\154\230\137\147\228\184\141\229\130\183\239\188\140\229\136\165\228\186\186\229\129\156\230\153\130\233\150\147\228\185\159\229\129\156\228\184\141\228\189\143
    local key = table.concat(k, ",")
    if key ~= sentKey then sentKey = key; ES.send("sum", a) end
end
function ES.resend() sentKey = "?" end
