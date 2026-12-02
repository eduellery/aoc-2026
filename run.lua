package.path = "src/?.lua;" .. package.path

local day = string.format("%02d", tonumber(arg[1]))
local mod = require("day" .. day)
local f = assert(io.open(("inputs/%s.txt"):format(day), "r"), "missing input for day " .. day)

local raw = f:read("a")   -- LuaJIT / 5.1: use "*a"
f:close()

for _, part in ipairs({ "part1", "part2" }) do
  if mod[part] then
    local t = os.clock()
    local answer = mod[part](raw)
    print(("%s: %s  (%.3fs)"):format(part, tostring(answer), os.clock() - t))
  end
end
