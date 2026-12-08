{ pkgs, inputs, ... }:
{

  # Enable the X11 windowing system.
  services.xserver.enable = true;

  # xwayland
  programs.xwayland.enable = true;

  # # Enable Hyprland
  # programs.hyprland = {
  #   enable = true;
  #   xwayland.enable = true;
  #   withUWSM = true;
  # };
  #
  # programs.hyprlock.enable = true;
  #

  # niri wm
  programs.niri.enable = true;
  programs.dux-shell = {
    enable = true;
    systemd = {
      enable = false;
    };
  };

  services.dunst = {
    enable = true;
    enableWayland = true;
    # Optional: configFile, enableWayland, enableX11, iconTheme, settings
  };

  environment.systemPackages = with pkgs; [
    #hyprland and window management tools
    # hyprshot # screenshot tool
    # xdg-desktop-portal-hyprland # xwayland support hyprland

    xwayland-satellite # niri needs it
    noctalia
    inputs.luciole.packages.${pkg.stdenv.hostPlatform.system}.default # file manager

    # ui elements and other tools
    # swaynotificationcenter # a notification control center
    tofi # demu alternative
    cava # Audia visualizer
    wl-clipboard # clipboard for wayland
    fuzzel
  ];
}
