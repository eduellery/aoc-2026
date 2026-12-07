local input = require("lib.input")

local M = {}

function M.part1(raw)
  local score = 0
  for l in input.split_line(raw) do
    local length = #l
    for s = 1, length do
      local i = 0
      local d = {}
      for c in input.chars(l) do
        if c == '?' or c == d[i % s] then elseif d[i % s] == nil then
          d[i % s] = c
        else
          goto next
        end
        i = i + 1
      end
      score = score + s
      goto outside
      ::next::
    end
    ::outside::
  end
  return score
end

function M.part2(raw)
  local single_line = ""
  for l in input.split_line(raw) do
    single_line = single_line .. l
  end
  return M.part1(single_line)
end

return M
