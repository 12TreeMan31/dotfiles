{
  config,
  pkgs,
  lib,
  ...
}:
{
  desktop.modkey = "Mod1";
  wayland.windowManager.sway.config.startup = [
    { command = "mako"; }
    { command = "sunshine"; }
  ];
}
