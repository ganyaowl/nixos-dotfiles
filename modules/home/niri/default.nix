{...}: {
  programs.yami = {
    enable = true;
    extraPackages = [];
    defaultApplications = false;
  };

  xdg.configFile."niri/config.kdl".source = ./config.kdl;
}
