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
    settings.main = {
      position = "bottom";
      modules-left = ["niri/workspaces" "cpu" "memory" "disk"];
      modules-center = ["clock"];
      modules-right = ["battery" "network" "pulseaudio"];

      cpu.format = "CPU {usage}%";
      memory.format = "RAM {used:0.1f}/{total:0.1f} GiB";
      disk.format = "Disk {free}";
      clock.format = "{:%a %d/%m %H:%M}";
      battery.format = "BAT {capacity}%";
      network = {
        format-wifi = "Wi-Fi {signalStrength}%";
        format-ethernet = "Ethernet";
        format-disconnected = "Offline";
      };
      pulseaudio = {
        format = "VOL {volume}%";
        format-muted = "Muted";
        on-click = "${pkgs.pavucontrol}/bin/pavucontrol";
      };
    };
  };
}
