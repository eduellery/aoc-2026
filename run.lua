package.path = "src/?.lua;lib/?.lua;" .. package.path

local year, day = arg[1], string.format("%02d", tonumber(arg[2]))
local mod = require(("y%s.day%s"):format(year, day))

local f = assert(io.open(("inputs/%s/%s.txt"):format(year, day), "r"),
                 "missing input file for " .. year .. " day " .. day)
local raw = f:read("a")   -- LuaJIT / 5.1: use "*a"
f:close()

for _, part in ipairs({ "part1", "part2" }) do
  if mod[part] then
    local t = os.clock()
    local answer = mod[part](raw)
    print(("%s: %s  (%.3fs)"):format(part, tostring(answer), os.clock() - t))
  end
end
