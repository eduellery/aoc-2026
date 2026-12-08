local input = require("lib.input")

local M = {}

-- True if the line is a repetition of a block of length s; '?' matches anything.
local function has_period(line, s)
  local seen = {}
  for i = 1, #line do
    local c = line:sub(i, i)
    if c ~= "?" then
      local slot = (i - 1) % s
      if seen[slot] == nil then
        seen[slot] = c
      elseif seen[slot] ~= c then
        return false
      end
    end
  end
  return true
end

local function score_line(line)
  for s = 1, #line do
    if has_period(line, s) then return s end
  end
  return 0
end

function M.part1(raw)
  local score = 0
  for line in input.split_line(raw) do
    score = score + score_line(line)
  end
  return score
end

function M.part2(raw)
  return score_line((raw:gsub("[\r\n]+", "")))
end

return M
