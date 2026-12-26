{ pkgs, ... }:
{
  programs.fish.enable = true;
  programs.firefox = {
    enable = true;
    package = pkgs.firefox-bin;
  };
  programs.kdeconnect.enable = true;
  programs.dconf.enable = true;
  programs.mtr.enable = true;
  programs.git.enable = true;
  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };

  programs.nix-index-database.comma.enable = true;
  programs.gpu-screen-recorder.enable = true;
  programs.command-not-found.enable = false;
  # programs.coolercontrol.enable = true;

  # services.openssh.enable = true;
  services.openssh = {
    enable = true;
    openFirewall = true; # Opens port 22 by default
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
      AllowUsers = [ "chethan" ];
    };
  };

  # Flatpak
  services.flatpak.enable = true;

  # virtualisation.virtualbox.host.enable = true;
  virtualisation.waydroid.enable = true;

  environment.systemPackages = with pkgs; [

    # alt vcs
    jujutsu

    # C / C++
    gcc
    gnumake

    #editors
    vim # vim editors
    # emacs # emacs editor
    delta # diff pager

    #terminals
    ghostty # terminal emulator
    kitty # terminal emulator fallback

    # terminal plexar
    zellij
    tmux

    # man pages
    man-pages
    man-pages-posix

    # nvim and wez
    lua51Packages.lua # lua language interpreter
    luajitPackages.luarocks-nix # luarocks : package manager for lua
    luajitPackages.jsregexp # lua package to create and parse JSON
    luajitPackages.magick # lua package for libmagick ( images )

    #other tools
    tesseract # ocr tool
    wget # similar to curl, fetch(get) things from web
    socat # networking tool
    bc # calculator

    direnv
    nix-direnv

    # virtualisation
    qemu_full
  ];
}
