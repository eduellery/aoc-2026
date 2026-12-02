function example(day)
  local f = assert(io.open(("examples/%02d.txt"):format(day), "r"))
  local s = f:read("a"); f:close()
  return s
end
