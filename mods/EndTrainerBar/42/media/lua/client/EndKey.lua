-- Multiplayer: the trainer only opens after the key (a long password) was typed or pasted. Single player needs no key.
-- The mods only hold the key's fingerprint (SHA-256), so nobody can read the key out of these files.
-- The key alone gives no rights on a server: whoever uses it must also be the host or an admin there.
-- The same file is in all three mods, the game loads it once.
EndKey = { open = false }
local PRINT = { 1007875232, 3759710776, 77043853, 1779804273, 3396454930, 3050992352, 3607283060, 467691646 }
local K = {
    1116352408, 1899447441, 3049323471, 3921009573, 961987163, 1508970993, 2453635748, 2870763221, 3624381080, 310598401, 607225278, 1426881987,
    1925078388, 2162078206, 2614888103, 3248222580, 3835390401, 4022224774, 264347078, 604807628, 770255983, 1249150122, 1555081692, 1996064986,
    2554220882, 2821834349, 2952996808, 3210313671, 3336571891, 3584528711, 113926993, 338241895, 666307205, 773529912, 1294757372, 1396182291,
    1695183700, 1986661051, 2177026350, 2456956037, 2730485921, 2820302411, 3259730800, 3345764771, 3516065817, 3600352804, 4094571909, 275423344,
    430227734, 506948616, 659060556, 883997877, 958139571, 1322822218, 1537002063, 1747873779, 1955562222, 2024104815, 2227730452, 2361852424,
    2428436474, 2756734187, 3204031479, 3329325298 }
local H = { 1779033703, 3144134277, 1013904242, 2773480762, 1359893119, 2600822924, 528734635, 1541459225 }
-- the game's Lua has no bit operations: xor and and work on four bits at a time with two small tables
local X, A = {}, {}
for a = 0, 15 do
    for b = 0, 15 do
        local x, n, p, u, v = 0, 0, 1, a, b
        for _ = 1, 4 do
            local i, j = u % 2, v % 2
            if i ~= j then x = x + p elseif i == 1 then n = n + p end
            u, v, p = (u - i) / 2, (v - j) / 2, p * 2
        end
        X[a * 16 + b], A[a * 16 + b] = x, n
    end
end
local function op(T, a, b)
    local r, p = 0, 1
    for _ = 1, 8 do
        local i, j = a % 16, b % 16
        r = r + T[i * 16 + j] * p
        a, b, p = (a - i) / 16, (b - j) / 16, p * 16
    end
    return r
end
local function xor3(a, b, c) return op(X, op(X, a, b), c) end
local function shr(x, n) local f = 2 ^ n; return (x - x % f) / f end
local function ror(x, n) local f = 2 ^ n; local l = x % f; return (x - l) / f + l * 2 ^ (32 - n) end
local BIG = 4294967296
-- up to 55 characters, that is one block
function EndKey.sha(s)
    local w, n = {}, #s
    for i = 0, 15 do
        local v = 0
        for k = 0, 3 do
            local q = i * 4 + k + 1
            v = v * 256 + (q <= n and s:byte(q) or q == n + 1 and 128 or 0)
        end
        w[i + 1] = v
    end
    w[16] = n * 8
    for i = 17, 64 do
        local a, b = w[i - 15], w[i - 2]
        w[i] = (w[i - 16] + xor3(ror(a, 7), ror(a, 18), shr(a, 3)) + w[i - 7] + xor3(ror(b, 17), ror(b, 19), shr(b, 10))) % BIG
    end
    local h = {}
    for i = 1, 8 do h[i] = H[i] end
    for i = 1, 64 do
        local a, b, c, e, f, g = h[1], h[2], h[3], h[5], h[6], h[7]
        local t = (h[8] + xor3(ror(e, 6), ror(e, 11), ror(e, 25)) + op(X, g, op(A, e, op(X, f, g))) + K[i] + w[i]) % BIG
        local u = (xor3(ror(a, 2), ror(a, 13), ror(a, 22)) + xor3(op(A, a, b), op(A, a, c), op(A, b, c))) % BIG
        h[8], h[7], h[6], h[5], h[4], h[3], h[2], h[1] = g, f, e, (h[4] + t) % BIG, c, b, a, (t + u) % BIG
    end
    for i = 1, 8 do h[i] = (h[i] + H[i]) % BIG end
    return h
end
-- spaces, dashes and small letters do not matter
function EndKey.try(s)
    s = tostring(s or ""):upper():gsub("[^%w]", "")
    if #s < 12 or #s > 40 then return false end
    local h = EndKey.sha("EndTrainer " .. s)
    for i = 1, 8 do if h[i] ~= PRINT[i] then return false end end
    EndKey.open = true
    return true
end
