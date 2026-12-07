local C = Req("Server/Core/Const.lua")

local U = {}

local HEX = "%x"
local GUID_PATTERN = "(" .. HEX:rep(8) .. "%-" .. HEX:rep(4) .. "%-" .. HEX:rep(4) .. "%-"
    .. HEX:rep(4) .. "%-" .. HEX:rep(12) .. ")$"

function U.StartsWith(s, prefix)
    return s:sub(1, #prefix) == prefix
end

-- Reads the origin and kind of a v2 id (ARC-0037): "Target_Arcana_Drawn_Spell_X" or the .stats form
-- "Arcana_Drawn_Spell_X". Upcast variants ride along (the words sit before the name).
function U.Category(spellId)
    if type(spellId) ~= "string" then return nil end
    local origin, kind = spellId:match("^%a*_?Arcana_(%a+)_(%a+)_")
    if origin == "Drawn" then return C.DRAWN_KIND[kind] end
    if origin then
        local cat = C.ORIGIN_CATEGORY[origin]
        if cat then return cat end
    end
    return C.DEBUG_CATEGORY[U.StripUpcast(spellId)]
end

function U.StripUpcast(spellId)
    return (spellId:gsub("_%d+$", ""))
end

-- Upcast variants (a card with a "_N" tail) are generated copies of a card that
-- differ only in which slot level they cost. The deck must never treat one as a card of its own.
function U.IsUpcast(spellId)
    return type(spellId) == "string" and U.StripUpcast(spellId) ~= spellId
end

function U.Guid(s)
    if type(s) ~= "string" then return s end
    return s:match(GUID_PATTERN) or s
end

function U.Shuffle(t, rand)
    rand = rand or math.random
    for i = #t, 2, -1 do
        local j = rand(i)
        t[i], t[j] = t[j], t[i]
    end
    return t
end

function U.DeepCopy(v)
    if type(v) ~= "table" then return v end
    local out = {}
    for k, x in pairs(v) do out[k] = U.DeepCopy(x) end
    return out
end

function U.IndexOf(list, value)
    for i, x in ipairs(list) do
        if x == value then return i end
    end
    return nil
end

function U.SortedKeys(t)
    local keys = {}
    for k in pairs(t) do keys[#keys + 1] = k end
    table.sort(keys)
    return keys
end

return U
