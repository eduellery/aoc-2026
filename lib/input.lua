local M = {}

function list(raw)
  return raw:gmatch"[^\r\n]+"
end


return M
