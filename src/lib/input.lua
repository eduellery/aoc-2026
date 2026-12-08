local M = {}

function M.split_line(raw)
  return raw:gmatch("[^\r\n]+")
end

function M.chars(raw)
  return (raw:gsub("[\r\n]+$", "")):gmatch(".")
end

function M.grid(raw)
  local grid = {}
  for line in M.split_line(raw) do
    local row = {}
    for c in M.chars(line) do row[#row + 1] = c end
    grid[#grid + 1] = row
  end
  return grid
end

return M
