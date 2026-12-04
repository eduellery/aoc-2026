local input = require("lib.input")
local helper = require("lib.helper")

local M = {}

function M.part1(raw)
  local count = {}
  for v in input.split_line(raw) do
    count[v] = (count[v] or 0) + 1
  end
  local top = helper.top_keys(count, 3)
  return helper.product(top)
end

function M.part2(raw)
  local count = {}
  for v in input.split_line(raw) do
    count[v] = (count[v] or 0) + 1
  end
  local bottom = helper.bottom_keys(count, 3)
  return helper.product(bottom)
end

return M
