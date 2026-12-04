local M = {}

function M.split_line(raw)
  return raw:gmatch"[^\r\n]+"
end

function M.chars(raw)
  return (raw:gsub("%s+$", "")):gmatch(".")
end

return M
