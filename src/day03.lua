local input = require("lib.input")

local M = {}

local function is_square(matrix, i, j, a, delta, shift)
  return matrix[a][j - shift] == "#"
    and matrix[i + shift][j + delta] == "#"
    and matrix[a + shift][j + delta - shift] == "#"
end

local function count_squares(matrix, rotated)
  local size = #matrix
  assert(size == 0 or #matrix[1] == size, "grid must be square")

  local max_shift = rotated and math.huge or 0
  local squares = 0
  for i = 1, size - 1 do
    for j = 1, size - 1 do
      if matrix[i][j] == "#" then
        for delta = 1, size - i do
          local a = i + delta
          for shift = 0, math.min(size - i - delta, j - 1, max_shift) do
            if is_square(matrix, i, j, a, delta, shift) then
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
  return count_squares(input.grid(raw), false)
end

function M.part2(raw)
  return count_squares(input.grid(raw), true)
end

return M
