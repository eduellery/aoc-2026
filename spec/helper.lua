function example(day)
  local f = assert(io.open(("examples/%02d.txt"):format(day), "r"))
  local s = f:read("a"); f:close()
  return s
end

function example_file(day_as_string)
  local f = assert(io.open(("examples/" .. day_as_string .. ".txt"), "r"))
  local s = f:read("a"); f:close()
  return s
end
