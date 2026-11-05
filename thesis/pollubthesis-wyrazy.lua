local glue_id    = node.id("glue")
local glyph_id   = node.id("glyph")
local hlist_id   = node.id("hlist")
local vlist_id   = node.id("vlist")
local penalty_id = node.id("penalty")
local math_id    = node.id("math")

-- Tylko odstępy między wyrazami, jak w luavlna (nie np. \hskip w makrach).
local space_types = {}
for k, v in pairs(node.subtypes("glue")) do
  if v == "spaceskip" or v == "xspaceskip" or v == "userskip" then
    space_types[k] = true
  end
end

-- Znaki, które mogą stać przed wyrazem: „od, (na, [do, »po.
local opening = {}
for _, c in utf8.codes("(„\"'«»‚[") do opening[c] = true end

local words = {}   -- words[lang][wyraz] = true
local lower = unicode.utf8.lower

local M = {}

function M.set(lang, list)
  local t = {}
  for w in list:gmatch("%S+") do t[lower(w)] = true end
  words[tonumber(lang)] = t
end

local function process(head)
  local word, lang, valid = {}, nil, true
  local n = head
  while n do
    local id = n.id
    if id == glyph_id then
      if #word == 0 and opening[n.char] then
        -- znak otwierający przed wyrazem pomijamy
      else
        if #word == 0 then lang = n.lang end
        word[#word + 1] = utf8.char(n.char)
      end
    elseif id == glue_id then
      if valid and #word > 0 and space_types[n.subtype] then
        local list = words[lang]
        local prev = n.prev
        if list and list[lower(table.concat(word))]
           and not (prev and prev.id == penalty_id) then
          local p = node.new(penalty_id)
          p.penalty = 10000
          head = node.insert_before(head, n, p)
        end
      end
      word, valid = {}, true
    elseif id == hlist_id or id == vlist_id then
      if n.head then n.head = process(n.head) end
      valid = false
    elseif id == math_id or id == penalty_id then
      valid = false
    end
    -- kerny (kerning, korekta kursywy) i węzły dyskrecjonalne nie przerywają wyrazu
    n = n.next
  end
  return head
end

luatexbase.add_to_callback("pre_linebreak_filter", function(head)
  return process(head)
end, "pollubthesis.krotkie-wyrazy")

return M
