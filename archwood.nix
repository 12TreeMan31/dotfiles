{
  config,
  pkgs,
  lib,
  ...
}:
{
  desktop.modkey = "Mod1";
  wayland.windowManager.sway.startup = [
    { command = "mako"; }
    { command = "sunshine"; }
  ];
}
