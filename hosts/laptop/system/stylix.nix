{
  config,
  pkgs,
  ...
}: {
  stylix = {
    enable = true;
    autoEnable = false;
    polarity = "dark";
    base16Scheme = "${pkgs.base16-schemes}/share/themes/nord.yaml";
    opacity.terminal = 0.7;
    fonts = {
      monospace = {
        package = pkgs.nerd-fonts.jetbrains-mono;
        name = "JetBrainsMono Nerd Font";
      };
      sansSerif = config.stylix.fonts.monospace;
      sizes = {
        desktop = 12;
        terminal = 14;
      };
    };
  };

  home-manager.users.ganyaowl.stylix.targets = {
    fuzzel.enable = true;
    gtk.enable = true;
    kde.enable = true;
    kitty.enable = true;
    mako.enable = true;
    qt.enable = true;
    waybar.enable = false;
  };
}
