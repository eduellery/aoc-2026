local day = require("day02")

describe("day 02", function()
  local samples = {["obbvb"] = 16, ["roygbv"] = 11, ["vbgyor"] = 30, ["vvvvvv"] = 35}
  for k, v in pairs(samples) do
    it("part1 - " .. k, function() assert.are.equal(samples[k], day.part1(k)) end)
  end
  pending("part2")
end)
