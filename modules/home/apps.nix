{
  config,
  pkgs,
  ...
}: {
  programs.zk.enable = true;

  home.packages = with pkgs; [
    # Browsing & messaging
    librewolf
    telegram-desktop

    # Desktop & Hardware control
    pavucontrol

    # Media & Documents viewer
    imv
    mpv
    zathura
    glow
    mdcat
    imagemagick
    kdePackages.gwenview
    kdePackages.okular

    # File management
    yazi
    p7zip
    unzip
    kdePackages.dolphin
    kdePackages.ark

    # Utils
    htop
    yt-dlp
    kdePackages.kate

    # for codex
    bubblewrap
  ];
}
