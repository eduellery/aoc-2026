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

function M.part2(raw)
end

return M
