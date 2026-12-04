local M = {}

function M.split_line(raw)
  return raw:gmatch"[^\r\n]+"
end

return M
