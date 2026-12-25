{
  lib,
  vars,
  hl,
  ...
}:
let
  allBinds = lib.concatLists (
    map (f: import f { inherit lib vars hl; }) [
      ./apps.nix
      ./windows.nix
      ./workspaces.nix
      ./groups.nix
      ./media.nix
      ./screenshots.nix
      ./system.nix
      ./mouse.nix
      ./layout.nix
    ]
  );

  hasFlags =
    b: (b.repeating or false) || (b.locked or false) || (b.mouse or false) || (b.release or false);

  normalBinds = builtins.filter (b: !(hasFlags b)) allBinds;
  flagBinds = builtins.filter hasFlags allBinds;

  renderHandler =
    h:
    if builtins.isAttrs h && h ? _type && h._type == "lua-inline" then
      h.expr
    else if builtins.isString h then
      h
    else
      "hl.dsp.exec_cmd(${builtins.toJSON (toString h)})";

  renderFlagBind =
    b:
    let
      flags = lib.concatStringsSep ", " (
        (lib.optional (b.repeating or false) "repeating = true")
        ++ (lib.optional (b.locked or false) "locked = true")
        ++ (lib.optional (b.mouse or false) "mouse = true")
        ++ (lib.optional (b.release or false) "release = true")
      );
    in
    ''hl.bind("${b.key}", ${renderHandler b.handler}, { ${flags} })'';
in
{
  normal = normalBinds;
  extraLua = lib.concatStringsSep "\n" (map renderFlagBind flagBinds);
}
