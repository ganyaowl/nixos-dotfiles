{pkgs, ...}: {
  xdg.configFile."niri/config.kdl".source = ./config.kdl;

  home.packages = with pkgs; [
    swaybg
    swaylock
    waypaper
  ];

  programs.fuzzel.enable = true;
  services.mako.enable = true;

  programs.waybar = {
    enable = true;
    style = ./waybar.css;
    settings.main = {
      position = "bottom";
      height = 36;
      modules-left = ["niri/workspaces" "cpu" "memory" "disk"];
      modules-center = ["clock"];
      modules-right = ["battery" "network" "pulseaudio"];

      "niri/workspaces".format = "";
      cpu.format = ''<span foreground="#88c0d0" size="small">CPU</span> {usage}%'';
      memory.format = ''<span foreground="#88c0d0" size="small">RAM</span> {used:0.1f}/{total:0.1f} GiB'';
      disk.format = ''<span foreground="#88c0d0" size="small">Disk</span> {free}'';
      clock.format = "{:%a %d/%m %H:%M}";
      battery.format = ''<span foreground="#88c0d0" size="small">BAT</span> {capacity}%'';
      network = {
        format-wifi = ''<span foreground="#88c0d0" size="small">Wi-Fi</span> {signalStrength}%'';
        format-ethernet = "Ethernet";
        format-disconnected = "Offline";
      };
      pulseaudio = {
        format = ''<span foreground="#88c0d0" size="small">VOL</span> {volume}%'';
        format-muted = "Muted";
        on-click = "${pkgs.pavucontrol}/bin/pavucontrol";
      };
    };
  };
}
