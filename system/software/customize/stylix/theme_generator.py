#!/usr/bin/env python3
"""
Генератор caelestia-theme.yaml из scheme.json (base16, base palette).
Адаптирован под актуальные ключи Caelestia (без legacy base/mantle/overlay/subtext).
"""

import argparse
import json
import sys
from pathlib import Path

# Порядок base16: base00..base0F
# Для каждого слота — список возможных ключей (первый найденный используется).
SLOT_CANDIDATES = [
    ["background", "surface", "base"],                                # base00
    ["surfaceContainerLowest", "surfaceContainerLow", "mantle"],      # base01
    ["surfaceContainer", "surfaceContainerHigh", "overlay0"],         # base02
    ["outlineVariant", "overlay1"],                                   # base03
    ["onSurfaceVariant", "subtext1"],                                 # base04
    ["onSurface", "text"],                                            # base05
    ["rosewater"],                                                    # base06
    ["tertiaryPaletteKeyColour", "tertiary_paletteKeyColor"],         # base07
    ["red"],                                                          # base08
    ["sapphire"],                                                     # base09
    ["blue"],                                                         # base0A
    ["tertiary"],                                                     # base0B
    ["primaryContainer"],                                             # base0C
    ["primary"],                                                      # base0D
    ["surfaceTint", "primaryPaletteKeyColour", "lavender", "mauve", "pink"],  # base0E
    ["flamingo"],                                                     # base0F
]

BASE16_KEYS = [
    "base00", "base01", "base02", "base03",
    "base04", "base05", "base06", "base07",
    "base08", "base09", "base0A", "base0B",
    "base0C", "base0D", "base0E", "base0F",
]

def quote(value: str) -> str:
    escaped = value.replace("\\", "\\\\").replace('"', '\\"')
    return f'"{escaped}"'

def build_palette(colours: dict) -> dict:
    palette = {}
    missing = []
    for idx, candidates in enumerate(SLOT_CANDIDATES):
        key = BASE16_KEYS[idx]
        found = None
        for candidate in candidates:
            if candidate in colours:
                found = candidate
                break
        if found is None:
            missing.append(f"{key} (tried: {', '.join(candidates)})")
        else:
            palette[key] = colours[found]
    if missing:
        raise KeyError("Missing colour keys:\n  " + "\n  ".join(missing))
    return palette

def render_yaml(theme: dict) -> str:
    lines = [
        f'system: {quote(theme["system"])}',
        f'name: {quote(theme["name"])}',
        f'author: {quote(theme["author"])}',
        f'variant: {quote(theme["variant"])}',
        "palette:",
    ]
    for key in BASE16_KEYS:
        lines.append(f'  {key}: {quote(theme["palette"][key])}')
    return "\n".join(lines) + "\n"

def resolve_target(arg: str) -> Path:
    path = Path(arg).expanduser()
    if path.exists() and path.is_dir():
        return path / "theme.yaml"
    if arg.endswith("/"):
        return path / "theme.yaml"
    return path

def main() -> int:
    parser = argparse.ArgumentParser(
        description="Generate caelestia-theme.yaml from scheme.json (base16, base palette)."
    )
    parser.add_argument(
        "output",
        help="Путь к theme.yaml или к директории, в которой нужно создать theme.yaml",
    )
    parser.add_argument(
        "--scheme",
        default="~/.local/state/caelestia/scheme.json",
        help="Путь к scheme.json (по умолчанию: ~/.local/state/caelestia/scheme.json)",
    )
    args = parser.parse_args()

    scheme_path = Path(args.scheme).expanduser()
    try:
        with scheme_path.open("r", encoding="utf-8") as f:
            scheme = json.load(f)
    except FileNotFoundError:
        print(f"Ошибка: файл схемы не найден: {scheme_path}", file=sys.stderr)
        return 1
    except json.JSONDecodeError as exc:
        print(f"Ошибка: не удалось разобрать JSON в {scheme_path}: {exc}", file=sys.stderr)
        return 1

    colours = scheme.get("colours")
    if not isinstance(colours, dict):
        print("Ошибка: в scheme.json отсутствует объект 'colours'", file=sys.stderr)
        return 1

    try:
        palette = build_palette(colours)
    except KeyError as exc:
        print(f"Ошибка: {exc}", file=sys.stderr)
        return 1

    name = scheme.get("name", "")
    mode = scheme.get("mode", "")

    theme = {
        "system": "base16",
        "name": f"{name} (Caelestia)",
        "author": "Caelestia",
        "variant": "dark" if mode == "dark" else "light",
        "palette": palette,
    }

    target = resolve_target(args.output)
    target.parent.mkdir(parents=True, exist_ok=True)
    target.write_text(render_yaml(theme), encoding="utf-8")

    print(f"Записано: {target}")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
