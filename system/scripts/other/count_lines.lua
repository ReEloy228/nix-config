#!/usr/bin/env lua
local dir = arg[1] or "."

local counts = {}
local files  = {}
local total       = 0
local total_files = 0

local function get_ext(name)
  local ext = name:match("%.([^%.]+)$")
  if not ext then return "(no ext)" end
  return "." .. ext
end

local function count_lines(path)
  local f, err = io.open(path, "r")
  if not f then return 0 end
  local n = 0
  for _ in f:lines() do n = n + 1 end
  f:close()
  return n
end

local function walk(path)
  local cmd = string.format(
    [[find %q -type f -not -path '*/.git/*' 2>/dev/null]],
    path
  )
  local p = io.popen(cmd)
  if not p then return end
  for file in p:lines() do
    local ext = get_ext(file)
    local n = count_lines(file)
    counts[ext] = (counts[ext] or 0) + n
    files[ext]  = (files[ext]  or 0) + 1
    total       = total + n
    total_files = total_files + 1
  end
  p:close()
end

walk(dir)

local keys = {}
for k in pairs(counts) do keys[#keys + 1] = k end
table.sort(keys, function(a, b) return counts[a] > counts[b] end)

print(string.format("%-20s %10s %10s", "EXT", "LINES", "FILES"))
print(string.rep("-", 42))
for _, k in ipairs(keys) do
  print(string.format("%-20s %10d %10d", k, counts[k], files[k]))
end
print(string.rep("-", 42))
print(string.format("%-20s %10d %10d", "TOTAL", total, total_files))
