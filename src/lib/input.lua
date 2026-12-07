local M = {}

function M.split_line(raw)
  return raw:gmatch"[^\r\n]+"
end

function M.chars(raw)
  return (raw:gsub("[\r\n]+$", "")):gmatch(".")
end

return M
