local input = require("lib.input")

local M = {}

local function get_matrix(raw)
  local matrix = {}
  local i = 0
  for l in input.split_line(raw) do
    i = i + 1
    matrix[i] = {}
    local j = 0
    for c in input.chars(l) do
      j = j + 1
      matrix[i][j] = c
    end
  end
  return matrix
end

local function count_squares(matrix, rotated)
  local squares = 0
  local size = #matrix
  local maxshift = rotated and math.huge or 0
  for i = 1, size-1 do
    for j = 1, size-1 do
      if matrix[i][j] == '#' then
        local delta = 0
        for a = i+1, size do
          delta = delta + 1
          for shift = 0, math.min(size - i - delta, j - 1, maxshift) do
            if matrix[a][j-shift] == '#' and matrix[i+shift][j+delta] == '#' and matrix[a+shift][j+delta-shift] == '#' then
              squares = squares + 1
            end
          end
        end
      end
    end
  end
  return squares
end

function M.part1(raw)
  local matrix = get_matrix(raw)
  return count_squares(matrix)
end

function M.part2(raw)
  local matrix = get_matrix(raw)
  return count_squares(matrix, "rotate")
end

return M
