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

local function count_squares(matrix)
  local squares = 0
  local size = #matrix
  for i = 1, size-1 do
    for j = 1, size-1 do
      if matrix[i][j] == '#' then
        local delta = 0
        for a = i+1, size do
          delta = delta + 1
          if matrix[a][j] == '#' and matrix[i][j+delta] == '#' and matrix[a][j+delta] == '#' then
            squares = squares + 1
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
end

return M
