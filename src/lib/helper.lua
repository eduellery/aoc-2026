local M = {}

local function sorted_keys(t, n, before)
  local keys = {}
  for k in pairs(t) do keys[#keys + 1] = k end

  table.sort(keys, function(a, b)
    if t[a] ~= t[b] then return before(t[a], t[b]) end
    return tostring(a) < tostring(b)   -- deterministic ties
  end)

  local out = {}
  for i = 1, math.min(n, #keys) do out[i] = keys[i] end
  return out
end

function M.top_keys(t, n)    return sorted_keys(t, n, function(x, y) return x > y end) end
function M.bottom_keys(t, n) return sorted_keys(t, n, function(x, y) return x < y end) end

function M.product(list)
  local result = 1
  for _, v in ipairs(list) do
    result = result * assert(tonumber(v), "not a number: " .. tostring(v))
  end
  return result
end

function M.add_edge(graph, a, b)
  graph[a] = graph[a] or {}
  graph[b] = graph[b] or {}
  graph[a][b] = true
  graph[b][a] = true
end

return M
