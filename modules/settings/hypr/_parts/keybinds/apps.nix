{ lib, vars, hl, ... }:
let
  appBinds = lib.mapAttrsToList (_: app: {
    key = app.bind;
    handler = hl.dsp.exec_cmd (
      if app.app2unit or false then "app2unit -- ${app.exec}" else app.exec
    );
  }) vars.apps;
in
appBinds
