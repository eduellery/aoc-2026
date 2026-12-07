local M = {}

function M.top_keys(t, n)
  local keys = {}
  for k in pairs(t) do keys[#keys + 1] = k end

  table.sort(keys, function(a, b) return t[a] > t[b] end)

  local out = {}
  for i = 1, math.min(n, #keys) do out[i] = keys[i] end
  return out
end

function M.bottom_keys(t, n)
  local keys = {}
  for k in pairs(t) do keys[#keys + 1] = k end

  table.sort(keys, function(a, b) return t[a] < t[b] end)

  local out = {}
  for i = 1, math.min(n, #keys) do out[i] = keys[i] end
  return out
end

function M.product(list)
  local result = 1
  for _, v in ipairs(list) do
    result = result * v
  end
  return result
end

return M
