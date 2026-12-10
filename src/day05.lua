local M = {}

local START = "0"   -- the calculator display before any button is pressed
local MAX_DIGITS = 4

-- Displays are kept as digit strings, so "09" must collapse to "9".
local function strip_leading_zeros(display)
  return (display:gsub("^0+(%d)", "%1"))
end

-- Turns a button label into a function: current display -> new display.
local function parse_button(label)
  if label:match("^%d+$") then
    return function(display) return strip_leading_zeros(display .. label) end
  end

  local factor = label:match("^%*(%d+)$")
  if factor then
    return function(display) return tostring(tonumber(display) * tonumber(factor)) end
  end

  local divisor = label:match("^/(%d+)$")
  if divisor then
    return function(display) return tostring(tonumber(display) // tonumber(divisor)) end
  end

  if label == "oct" then
    return function(display) return string.format("%o", tonumber(display)) end
  end

  if label == "bksp" then
    return function(display)
      local shorter = display:sub(1, -2)
      return shorter == "" and "0" or shorter
    end
  end

  local from, to = label:match("^(%d+)%->(%d+)$")
  if from then
    return function(display) return strip_leading_zeros((display:gsub(from, to))) end
  end

  error("unknown button: " .. label)
end

local function parse_buttons(raw)
  local buttons = {}
  for label in raw:gmatch("%[(.-)%]") do
    buttons[#buttons + 1] = parse_button(label)
  end
  return buttons
end

-- Every display reachable within max_presses presses (breadth-first, each display is expanded once).
-- A press whose result needs more than MAX_DIGITS digits is not allowed.
local function reachable(buttons, max_presses)
  local seen = { [START] = true }
  local current = { START }
  for _ = 1, max_presses do
    local discovered = {}
    for _, display in ipairs(current) do
      for _, press in ipairs(buttons) do
        local result = press(display)
        if #result <= MAX_DIGITS and not seen[result] then
          seen[result] = true
          discovered[#discovered + 1] = result
        end
      end
    end
    if #discovered == 0 then break end
    current = discovered
  end
  return seen
end

local function sum_reachable(raw, max_presses)
  local sum = 0
  for display in pairs(reachable(parse_buttons(raw), max_presses)) do
    sum = sum + tonumber(display)
  end
  return sum
end

function M.part1(raw)
  return sum_reachable(raw, 3)
end

function M.part2(raw)
  return sum_reachable(raw, math.huge)
end

return M
