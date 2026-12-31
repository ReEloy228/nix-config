#!/usr/bin/env lua
-- sync.lua — синхронизация директории с /etc/nixos (запускать под sudo).

local DEFAULT_TARGET = "/etc/nixos"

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

-- ── shell helpers ──────────────────────────────────────────────────────────
local function shq(s)
  return "'" .. tostring(s):gsub("'", "'\\''") .. "'"
end
local function run(cmd)
  local ok, how, code = os.execute(cmd)
  if ok == true then return 0 end
  if how == "exit" then return code end
  return -1
end
local function abspath(p)
  local pp = io.popen(string.format("realpath -m %s 2>/dev/null", shq(p)))
  if pp then
    local r = pp:read("*l"); pp:close()
    if r and r ~= "" then return r end
  end
  return p
end

-- ── fnmatch-подобные паттерны ──────────────────────────────────────────────
local glob_cache = {}
local function glob_to_pattern(pat)
  if glob_cache[pat] then return glob_cache[pat] end
  local out = {"^"}
  for i = 1, #pat do
    local c = pat:sub(i, i)
    if c == "*" then out[#out+1] = ".*"
    elseif c == "?" then out[#out+1] = "."
    elseif c:match("%w") or c == "/" or c == "_" then out[#out+1] = c
    else out[#out+1] = "%" .. c end
  end
  out[#out+1] = "$"
  glob_cache[pat] = table.concat(out)
  return glob_cache[pat]
end

local function match_pattern(rel_path, patterns)
  if not patterns or #patterns == 0 then return false end
  rel_path = rel_path:gsub("\\", "/")
  for _, raw in ipairs(patterns) do
    local pat = raw:match("^%s*(.-)%s*$")
    if pat ~= "" and not pat:match("^#") then
      pat = pat:gsub("/+$", "")
      if pat ~= "" then
        local lp = glob_to_pattern(pat)
        if not pat:find("/") then
          for part in rel_path:gmatch("[^/]+") do
            if part:match(lp) then return true end
          end
        else
          if rel_path:match(lp) then return true end
        end
      end
    end
  end
  return false
end

local function load_patterns_file(path)
  local patterns = {}
  if not path then return patterns end
  local f = io.open(path, "r")
  if not f then
    log(LEVEL_WARN, "Не удалось прочитать %s", path)
    return patterns
  end
  for raw in f:lines() do
    local line = raw:match("^%s*(.-)%s*$")
    if line ~= "" and not line:match("^#") then
      table.insert(patterns, line)
    end
  end
  f:close()
  log(LEVEL_DEBUG, "Загружены паттерны из %s: %d шт.", path, #patterns)
  return patterns
end

-- ── FS ─────────────────────────────────────────────────────────────────────
local function collect_files(base)
  local result = {}
  if run(string.format("test -d %s", shq(base))) ~= 0 then return result end
  local p = io.popen(string.format("find %s -type f 2>/dev/null", shq(base)))
  if not p then return result end
  local prefix = base:sub(-1) == "/" and base or (base .. "/")
  for line in p:lines() do
    if line ~= "" and line:sub(1, #prefix) == prefix then
      result[line:sub(#prefix + 1)] = line
    end
  end
  p:close()
  return result
end

local function files_equal(a, b)
  return run(string.format("cmp -s %s %s", shq(a), shq(b))) == 0
end

local function cleanup_empty_dirs(target, dry_run)
  if dry_run then
    local p = io.popen(string.format(
      "find %s -mindepth 1 -type d -empty 2>/dev/null", shq(target)))
    if p then
      for line in p:lines() do log(LEVEL_DEBUG, "RMDIR: %s", line) end
      p:close()
    end
  else
    run(string.format(
      "find %s -mindepth 1 -type d -empty -delete 2>/dev/null", shq(target)))
  end
end

-- ── sync ───────────────────────────────────────────────────────────────────
local function sync(src, tgt, ignore_patterns, dontsync_patterns, dry_run)
  local src_files, tgt_files = {}, {}
  for rel, abs in pairs(collect_files(src)) do
    if not match_pattern(rel, ignore_patterns) then src_files[rel] = abs end
  end
  for rel, abs in pairs(collect_files(tgt)) do
    if not match_pattern(rel, ignore_patterns) then tgt_files[rel] = abs end
  end

  local created, updated, deleted, skipped, unchanged = 0, 0, 0, 0, 0

  local rels = {}
  for rel in pairs(src_files) do rels[#rels+1] = rel end
  table.sort(rels)

  for _, rel in ipairs(rels) do
    local src_path = src_files[rel]
    if match_pattern(rel, dontsync_patterns) then
      log(LEVEL_INFO, "SKIP:    %s", rel)
      skipped = skipped + 1
    else
      local tgt_path = tgt .. "/" .. rel
      local tgt_dir = rel:match("^(.*)/") or "."
      if tgt_files[rel] then
        if files_equal(src_path, tgt_path) then
          log(LEVEL_DEBUG, "UNCHANGED: %s", rel)
          unchanged = unchanged + 1
        else
          log(LEVEL_INFO, "UPDATE:  %s", rel)
          if not dry_run then
            run(string.format("mkdir -p %s", shq(tgt .. "/" .. tgt_dir)))
            run(string.format("cp %s %s", shq(src_path), shq(tgt_path)))
          end
          updated = updated + 1
        end
      else
        log(LEVEL_INFO, "CREATE:  %s", rel)
        if not dry_run then
          run(string.format("mkdir -p %s", shq(tgt .. "/" .. tgt_dir)))
          run(string.format("cp %s %s", shq(src_path), shq(tgt_path)))
        end
        created = created + 1
      end
    end
  end

  local tgt_rels = {}
  for rel in pairs(tgt_files) do tgt_rels[#tgt_rels+1] = rel end
  table.sort(tgt_rels)

  for _, rel in ipairs(tgt_rels) do
    if not src_files[rel] then
      if match_pattern(rel, dontsync_patterns) then
        log(LEVEL_INFO, "SKIP DELETE (dontsync): %s", rel)
        skipped = skipped + 1
      else
        log(LEVEL_INFO, "DELETE:  %s", rel)
        if not dry_run then
          run(string.format("rm -f %s", shq(tgt .. "/" .. rel)))
        end
        deleted = deleted + 1
      end
    end
  end

  cleanup_empty_dirs(tgt, dry_run)
  log(LEVEL_INFO,
    "SUMMARY: CREATED = %d, UPDATED = %d, DELETED = %d, SKIPPED = %d, UNCHANGED = %d",
    created, updated, deleted, skipped, unchanged)
end

-- ── arg parsing ────────────────────────────────────────────────────────────
local args = {
  target = DEFAULT_TARGET,
  ignore = {}, ignore_file = nil,
  dontsync = {}, dontsync_file = nil,
  dry_run = false, verbose = 0, quiet = false,
}
do
  local i = 1
  local function take_until_flag()
    local r = {}
    while i + 1 <= #arg and not arg[i+1]:match("^%-") do
      i = i + 1; table.insert(r, arg[i])
    end
    return r
  end
  while i <= #arg do
    local a = arg[i]
    if a == "--ignore-file" then i = i + 1; args.ignore_file = arg[i]
    elseif a == "--ignore" then
      for _, v in ipairs(take_until_flag()) do table.insert(args.ignore, v) end
    elseif a == "--dontsync-file" then i = i + 1; args.dontsync_file = arg[i]
    elseif a == "--dontsync" then
      for _, v in ipairs(take_until_flag()) do table.insert(args.dontsync, v) end
    elseif a == "--target" then i = i + 1; args.target = arg[i]
    elseif a == "--dry-run" then args.dry_run = true
    elseif a == "-v" then args.verbose = args.verbose + 1
    elseif a == "-vv" then args.verbose = args.verbose + 2
    elseif a == "-q" then args.quiet = true
    elseif a == "-h" or a == "--help" then
      print([[Usage: sync.lua SOURCE [OPTIONS]
  SOURCE                    Source directory
  --target DIR              Target (default /etc/nixos)
  --ignore PAT [PAT ...]    Patterns: ignore completely
  --ignore-file FILE        File with ignore patterns
  --dontsync PAT [PAT ...]  Patterns: don't modify in target
  --dontsync-file FILE      File with dontsync patterns
  --dry-run                 Show plan only
  -v / -vv                  INFO / DEBUG
  -q                        WARNING+ only]])
      os.exit(0)
    else
      if not args.source then args.source = a
      else io.stderr:write("Unexpected argument: " .. a .. "\n"); os.exit(2) end
    end
    i = i + 1
  end
end

if not args.source then
  io.stderr:write("Source directory not specified\n"); os.exit(2)
end
if args.quiet then LEVEL = LEVEL_WARN
elseif args.verbose >= 1 then LEVEL = LEVEL_DEBUG
else LEVEL = LEVEL_INFO end

local src = abspath(args.source)
local tgt = abspath(args.target)

if run(string.format("test -d %s", shq(src))) ~= 0 then
  log(LEVEL_WARN, "Исходная директория не существует: %s", src); os.exit(1)
end
if run(string.format("test -d %s", shq(tgt))) ~= 0 then
  log(LEVEL_INFO, "Создаю целевую директорию: %s", tgt)
  if not args.dry_run and run(string.format("mkdir -p %s", shq(tgt))) ~= 0 then
    log(LEVEL_WARN, "Не удалось создать %s", tgt); os.exit(1)
  end
end

local ignore_patterns = {}
for _, v in ipairs(args.ignore) do table.insert(ignore_patterns, v) end
local ignore_file = args.ignore_file or (src .. "/.ignore")
for _, v in ipairs(load_patterns_file(ignore_file)) do
  table.insert(ignore_patterns, v)
end
do
  local fdir = ignore_file:match("^(.*)/") or "."
  if fdir == src then table.insert(ignore_patterns, ignore_file:match("([^/]+)$")) end
end

local dontsync_patterns = {}
for _, v in ipairs(args.dontsync) do table.insert(dontsync_patterns, v) end
if args.dontsync_file then
  for _, v in ipairs(load_patterns_file(args.dontsync_file)) do
    table.insert(dontsync_patterns, v)
  end
end

log(LEVEL_DEBUG, "Source: %s", src)
log(LEVEL_DEBUG, "Target: %s", tgt)
log(LEVEL_DEBUG, "Ignore: %s", table.concat(ignore_patterns, ", "))
log(LEVEL_DEBUG, "Dontsync: %s", table.concat(dontsync_patterns, ", "))
if args.dry_run then log(LEVEL_INFO, "Режим --dry-run") end

sync(src, tgt, ignore_patterns, dontsync_patterns, args.dry_run)
os.exit(0)
