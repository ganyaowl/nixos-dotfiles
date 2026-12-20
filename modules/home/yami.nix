{
  config,
  pkgs,
  ...
}: {
  programs.yami = {
    enable = true;
    extraPackages = [];
    defaultApplications = false;
  };

  # Yami detects the terminal and file manager when it writes Niri bindings.
  home.extraActivationPath = [
    pkgs.kitty
    config.programs.yami.package
  ];
}
