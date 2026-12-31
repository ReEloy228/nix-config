#!/usr/bin/env lua
-- theme_generator.lua — generate caelestia-theme.yaml from scheme.json.
-- Adapted to current Caelestia keys (no legacy base/mantle/overlay/subtext).

local SLOT_CANDIDATES = {
  { "background" },            -- base00
  { "surfaceContainer" },      -- base01
  { "surfaceContainerHigh" },  -- base02
  { "outlineVariant" },        -- base03
  { "onSurfaceVariant" },      -- base04
  { "onSurface" },             -- base05
  { "primary" },               -- base06
  { "secondary" },             -- base07
  { "red" },                   -- base08
  { "sapphire" },              -- base09
  { "blue" },                  -- base0A
  { "tertiary" },              -- base0B
  { "primaryContainer" },      -- base0C
  { "primary" },               -- base0D
  { "primaryFixed" },          -- base0E
  { "flamingo" },              -- base0F
}

local BASE16_KEYS = {
  "base00", "base01", "base02", "base03",
  "base04", "base05", "base06", "base07",
  "base08", "base09", "base0A", "base0B",
  "base0C", "base0D", "base0E", "base0F",
}

-- ── logging ────────────────────────────────────────────────────────────────
local LEVEL_WARN, LEVEL_INFO, LEVEL_DEBUG = 30, 20, 10
local LEVEL = LEVEL_INFO
local LEVEL_NAMES = {
  [LEVEL_DEBUG] = "DEBUG", [LEVEL_INFO] = "INFO", [LEVEL_WARN] = "WARNING",
}
local function log(lvl, fmt, ...)
  if lvl < LEVEL then return end
  io.stderr:write(string.format("%s [%s] %s\n", os.date("%H:%M:%S"),
    LEVEL_NAMES[lvl] or "?", string.format(fmt, ...)))
end

-- ── helpers ────────────────────────────────────────────────────────────────
local function shq(s)
  return "'" .. tostring(s):gsub("'", "'\\''") .. "'"
end

local function quote(v)
  local s = tostring(v)
  s = s:gsub("\\", "\\\\")
  s = s:gsub('"', '\\"')
  return '"' .. s .. '"'
end

local function expanduser(path)
  if path:sub(1, 1) == "~" then
    local home = os.getenv("HOME") or ""
    return home .. path:sub(2)
  end
  return path
end

local function is_dir(path)
  local p = io.popen(string.format("test -d %s && echo yes", shq(path)))
  if not p then return false end
  local r = p:read("*l")
  p:close()
  return r == "yes"
end

local function resolve_target(arg)
  local path = expanduser(arg)
  if is_dir(path) then
    if path:sub(-1) ~= "/" then path = path .. "/" end
    return path .. "theme.yaml"
  end
  if arg:sub(-1) == "/" then
    return path .. "theme.yaml"
  end
  return path
end

local function mkdirp(dir)
  if dir and dir ~= "" and dir ~= "." then
    os.execute(string.format("mkdir -p %s", shq(dir)))
  end
end

-- ── JSON ───────────────────────────────────────────────────────────────────
-- Sentinel for JSON null. We use a unique table instead of Lua nil so that
-- "key exists but is null" is distinguishable from "key absent", and so that
-- linters don't complain about nil leaking into table indexing.
local JSON_NULL = setmetatable({}, { __tostring = function() return "null" end })

local function is_null(v)
  return v == nil or v == JSON_NULL
end

local function json_decode(text)
  local pos = 1
  local function skip_ws()
    local _, e = text:find("^[ \t\r\n]*", pos)
    pos = (e or (pos - 1)) + 1
  end
  local parse_value

  local function parse_string()
    pos = pos + 1  -- skip opening quote
    local out = {}
    while pos <= #text do
      local c = text:sub(pos, pos)
      if c == '"' then
        pos = pos + 1
        return table.concat(out)
      elseif c == "\\" then
        local nxt = text:sub(pos + 1, pos + 1)
        if nxt == "n" then table.insert(out, "\n"); pos = pos + 2
        elseif nxt == "t" then table.insert(out, "\t"); pos = pos + 2
        elseif nxt == "r" then table.insert(out, "\r"); pos = pos + 2
        elseif nxt == '"' then table.insert(out, '"'); pos = pos + 2
        elseif nxt == "\\" then table.insert(out, "\\"); pos = pos + 2
        elseif nxt == "/" then table.insert(out, "/"); pos = pos + 2
        elseif nxt == "b" then table.insert(out, "\b"); pos = pos + 2
        elseif nxt == "f" then table.insert(out, "\f"); pos = pos + 2
        elseif nxt == "u" then
          local cp = tonumber(text:sub(pos + 2, pos + 5), 16)
          if cp and cp >= 0xD800 and cp <= 0xDBFF then
            if text:sub(pos + 6, pos + 7) == "\\u" then
              local low = tonumber(text:sub(pos + 8, pos + 11), 16)
              if low then
                cp = 0x10000 + (cp - 0xD800) * 0x400 + (low - 0xDC00)
                pos = pos + 12
              else
                pos = pos + 6
              end
            else
              pos = pos + 6
            end
          elseif cp then
            pos = pos + 6
          else
            error("invalid \\u escape at pos " .. pos)
          end
          table.insert(out, utf8.char(cp))
        else
          table.insert(out, nxt); pos = pos + 2
        end
      else
        table.insert(out, c); pos = pos + 1
      end
    end
    error("unterminated string")
  end

  local function parse_number()
    local rest = text:sub(pos)
    local numstr = rest:match("^%-?%d+%.?%d*[eE]?[%+%-]?%d*")
    if not numstr or numstr == "" then
      error("invalid number at pos " .. pos)
    end
    pos = pos + #numstr
    return tonumber(numstr)
  end

  local function parse_object()
    pos = pos + 1  -- skip {
    local obj = {}
    skip_ws()
    if text:sub(pos, pos) == "}" then pos = pos + 1; return obj end
    while true do
      skip_ws()
      local key = parse_string()
      skip_ws()
      if text:sub(pos, pos) ~= ":" then error("expected ':'") end
      pos = pos + 1
      obj[key] = parse_value()
      skip_ws()
      local c = text:sub(pos, pos)
      if c == "," then pos = pos + 1
      elseif c == "}" then pos = pos + 1; return obj
      else error("expected ',' or '}' at pos " .. pos) end
    end
  end

  local function parse_array()
    pos = pos + 1  -- skip [
    local arr = {}
    skip_ws()
    if text:sub(pos, pos) == "]" then pos = pos + 1; return arr end
    while true do
      arr[#arr + 1] = parse_value()
      skip_ws()
      local c = text:sub(pos, pos)
      if c == "," then pos = pos + 1
      elseif c == "]" then pos = pos + 1; return arr
      else error("expected ',' or ']' at pos " .. pos) end
    end
  end

  parse_value = function()
    skip_ws()
    local c = text:sub(pos, pos)
    if c == "{" then return parse_object()
    elseif c == "[" then return parse_array()
    elseif c == '"' then return parse_string()
    elseif c == "t" then pos = pos + 4; return true
    elseif c == "f" then pos = pos + 5; return false
    elseif c == "n" then pos = pos + 4; return JSON_NULL
    elseif c == "" then error("unexpected end of JSON")
    else return parse_number() end
  end

  return parse_value()
end

-- ── palette ────────────────────────────────────────────────────────────────
local function build_palette(colours)
  local palette = {}
  local missing = {}
  for i, candidates in ipairs(SLOT_CANDIDATES) do
    local key = BASE16_KEYS[i]
    local found = nil
    local found_value = nil
    for _, candidate in ipairs(candidates) do
      local v = colours[candidate]
      if v ~= nil and v ~= JSON_NULL then
        found = candidate
        found_value = v
        break
      end
    end
    if found == nil then
      table.insert(missing,
        key .. " (tried: " .. table.concat(candidates, ", ") .. ")")
    else
      palette[key] = found_value
    end
  end
  if #missing > 0 then
    error("missing colour keys:\n  " .. table.concat(missing, "\n  "))
  end
  return palette
end

-- ── YAML ───────────────────────────────────────────────────────────────────
local function render_yaml(theme)
  local lines = {
    "system: "  .. quote(theme.system),
    "name: "    .. quote(theme.name),
    "author: "  .. quote(theme.author),
    "variant: " .. quote(theme.variant),
    "palette:",
  }
  for _, key in ipairs(BASE16_KEYS) do
    lines[#lines + 1] = "  " .. key .. ": " .. quote(theme.palette[key])
  end
  return table.concat(lines, "\n") .. "\n"
end

-- ── arg parsing ────────────────────────────────────────────────────────────
local args = { output = nil, scheme = "~/.local/state/caelestia/scheme.json" }
do
  local i = 1
  while i <= #arg do
    local a = arg[i]
    if a == "--scheme" then
      i = i + 1
      if not arg[i] then
        io.stderr:write("--scheme requires an argument\n"); os.exit(2)
      end
      args.scheme = arg[i]
    elseif a == "-h" or a == "--help" then
      print([[Usage: theme_generator.lua OUTPUT [--scheme PATH]
  OUTPUT          Path to theme.yaml or directory to place theme.yaml
  --scheme PATH   Path to scheme.json (default: ~/.local/state/caelestia/scheme.json)]])
      os.exit(0)
    else
      if not args.output then args.output = a
      else io.stderr:write("unexpected argument: " .. a .. "\n"); os.exit(2) end
    end
    i = i + 1
  end
end

if not args.output then
  log(LEVEL_WARN, "output path is not specified")
  os.exit(2)
end

-- ── main ───────────────────────────────────────────────────────────────────
local scheme_path = expanduser(args.scheme)
log(LEVEL_DEBUG, "scheme path: %s", scheme_path)

local f = io.open(scheme_path, "r")
if not f then
  log(LEVEL_WARN, "scheme file not found: %s", scheme_path)
  os.exit(1)
end
local content = f:read("*a")
f:close()

local ok, scheme = pcall(json_decode, content)
if not ok then
  log(LEVEL_WARN, "failed to parse JSON in %s: %s", scheme_path, tostring(scheme))
  os.exit(1)
end

if scheme == nil or scheme == JSON_NULL or type(scheme) ~= "table" then
  log(LEVEL_WARN, "JSON document must be an object: %s", scheme_path)
  os.exit(1)
end

local colours = scheme.colours
if is_null(colours) or type(colours) ~= "table" then
  log(LEVEL_WARN, "missing 'colours' object in %s", scheme_path)
  os.exit(1)
end

local ok2, palette = pcall(build_palette, colours)
if not ok2 then
  log(LEVEL_WARN, "%s", tostring(palette))
  os.exit(1)
end

local name = (not is_null(scheme.name)) and tostring(scheme.name) or ""
local mode = (not is_null(scheme.mode)) and tostring(scheme.mode) or ""

log(LEVEL_DEBUG, "name=%s, mode=%s", name, mode)

local theme = {
  system  = "base16",
  name    = name .. " (Caelestia)",
  author  = "Caelestia",
  variant = (mode == "dark") and "dark" or "light",
  palette = palette,
}

local target = resolve_target(args.output)
local parent = target:match("^(.*)/")
if parent and parent ~= "" then mkdirp(parent) end

log(LEVEL_DEBUG, "target: %s", target)

local out = io.open(target, "w")
if not out then
  log(LEVEL_WARN, "failed to write %s", target)
  os.exit(1)
end
out:write(render_yaml(theme))
out:close()

log(LEVEL_INFO, "WRITTEN: %s", target)
