local input = require("lib.input")
local helper = require("lib.helper")

local M = {}

local function count_lines(raw)
  local count = {}
  for line in input.split_line(raw) do
    count[line] = (count[line] or 0) + 1
  end
  return count
end

function M.part1(raw)
  return helper.product(helper.top_keys(count_lines(raw), 3))
end

function M.part2(raw)
  return helper.product(helper.bottom_keys(count_lines(raw), 3))
end

return M
