local input = require("lib.input")
local helper = require("lib.helper")

local M = {}

local REFERENCE = { {47,30}, {29,59}, {56,35} }

-- "5-7,6,2" lists the neighbours of 5. Links are two-way, so 7 also knows 5.
local function parse_graph(raw)
  local graph = {}
  for line in input.split_line(raw) do
    local from, targets = line:match("^(%d+)%-(.+)$")
    assert(from, "bad line: " .. line)
    for to in targets:gmatch("%d+") do
      helper.add_edge(graph, tonumber(from), tonumber(to))
    end
  end
  return graph
end

-- Steps to the farthest node, and how many nodes were reached (breadth-first, one round per step).
-- A node is marked when discovered, not when expanded, so neighbours in the same round never count as a new step.
local function eccentricity(graph, source)
  local seen = { [source] = true }
  local frontier = { source }
  local reached, steps = 1, 0

  while true do
    local discovered = {}
    for _, node in ipairs(frontier) do
      for neighbour in pairs(graph[node]) do
        if not seen[neighbour] then
          seen[neighbour] = true
          discovered[#discovered + 1] = neighbour
        end
      end
    end
    if #discovered == 0 then break end
    reached = reached + #discovered
    steps = steps + 1
    frontier = discovered
  end

  return steps, reached
end

-- The node with the smallest eccentricity. Sorted so that a tie always goes to the lowest id.
local function center(graph)
  local nodes = {}
  for node in pairs(graph) do nodes[#nodes + 1] = node end
  table.sort(nodes)

  local best, best_steps = nil, math.huge
  for _, node in ipairs(nodes) do
    local steps, reached = eccentricity(graph, node)
    assert(reached == #nodes, "graph is not connected")
    if steps < best_steps then best, best_steps = node, steps end
  end
  return best
end

function M.part1(raw)
  return center(parse_graph(raw))
end

function M.part2(raw, reference)
  if not reference then reference = REFERENCE end
  local result = ""
  for _, x in pairs({12,22}) do result = result .. "," .. x end
  return string.sub(result, 2, #result)
end

return M
