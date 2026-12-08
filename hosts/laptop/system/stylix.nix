{
  config,
  pkgs,
  ...
}: {
  stylix = {
    enable = true;
    autoEnable = false;
    polarity = "dark";
    base16Scheme = "${pkgs.base16-schemes}/share/themes/everforest.yaml";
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
    i3.enable = true;
    kde.enable = true;
    kitty.enable = true;
    mako.enable = true;
    qt.enable = true;
    rofi.enable = true;
    waybar.enable = true;
  };
}
