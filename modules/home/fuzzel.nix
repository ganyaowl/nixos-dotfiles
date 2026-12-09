{
  config,
  lib,
  ...
}: {
  programs.fuzzel = {
    enable = true;
    settings = {
      border.radius = 0;
      colors.background = lib.mkForce "${config.lib.stylix.colors.base00-hex}e6";
    };
  };
}
