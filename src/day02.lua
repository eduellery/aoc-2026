local input = require("lib.input")

local M = {}

local START = "r"
local ORDER = { "r", "v", "b", "g", "y", "o" }
local distances = { r = 0, o = 1, y = 2, g = 3, b = 4, v = 5 }

-- Steps from colour a to b on the 6-colour wheel; staying on the same colour costs a full lap (6).
local function distance(a, b)
  assert(distances[b], "unknown colour: " .. tostring(b))
  return (distances[b] - distances[a] - 1) % 6 + 1
end

function M.part1(raw)
  local total, origin = 0, START
  for dest in input.chars(raw) do
    total = total + distance(origin, dest)
    origin = dest
  end
  return total
end

function M.part2(raw)
  local count = {}
  for colour in input.chars(raw) do
    count[colour] = (count[colour] or 0) + 1
  end

  local total, position = 0, START
  for _, colour in ipairs(ORDER) do
    if count[colour] then
      total = total + distance(position, colour) + (count[colour] - 1) * 6
      position = colour
    end
  end
  return total
end

return M
