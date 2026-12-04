local day = require("day02")

describe("day 02", function()
  local samples_part1 = {["obbvb"] = 16, ["roygbv"] = 11, ["vbgyor"] = 30, ["vvvvvv"] = 35}
  for k, v in pairs(samples_part1) do
    it("part1 - " .. k, function() assert.are.equal(samples_part1[k], day.part1(k)) end)
  end
  local samples_part2 = {["rybryb"] = 32, ["vrvbvg"] = 33, ["groovyyoyo"] = 55, ["roygbvroygbvroygbv"] = 103}
  for k, v in pairs(samples_part2) do
    it("part2 - " .. k, function() assert.are.equal(samples_part2[k], day.part2(k)) end)
  end
end)
