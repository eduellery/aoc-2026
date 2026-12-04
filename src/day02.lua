local input = require("lib.input")

local M = {}

local distances = { ['r'] = 0, ['o'] = 1, ['y'] = 2, ['g'] = 3, ['b'] = 4, ['v'] = 5 }

local function distance(a, b)
  if a ~= b then
    return (distances[b] - distances[a] + 6) % 6
  end
  return 6
end

function M.part1(raw)
  local total_distance = 0
  local origin = 'r'
  for dest in input.chars(raw) do
    total_distance = total_distance + distance(origin, dest)
    origin = dest
  end
  return total_distance
end

local function long_distance(origin, dest, count, total_distance)
  if count[dest] then
    total_distance = total_distance + distance(origin, dest)
    return dest, total_distance + ((count[dest] - 1) * 6)
  end
  return origin, total_distance
end

function M.part2(raw)
  local count = {}
  for v in input.chars(raw) do
    count[v] = (count[v] or 0) + 1
  end
  local total_distance = 0
  local position = 'r'
  for _, p in ipairs({'r','v','b','g','y','o'}) do
    position, total_distance = long_distance(position, p, count, total_distance)
  end
  return total_distance
end

return M
