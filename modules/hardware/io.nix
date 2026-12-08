{ pkgs, ... }:
{

  # Enable touchpad support (enabled default in most desktopManager).
  services.libinput.enable = true;
  services.libinput.touchpad = {
    middleEmulation = true;
    naturalScrolling = true;
    tapping = true;
    disableWhileTyping = false;
  };

  # Enable CUPS to print documents.
  # services.printing.enable = false;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  services.kanata = {
    enable = true;
    package = pkgs.kanata-with-cmd;
    keyboards = {
      all = {
        configFile = ../../configs/kanata.kbd;
        port = 6969;
      };
    };
  };

  systemd.services.kanata = {
    wantedBy = [ "multi-user.target" ];
    before = [
      "sddm.service"
      "display-manager.service"
    ];
  };

  environment.systemPackages = with pkgs; [

    #monitoring tools
    usbutils # tools to configure and monitor usb parts
    pciutils # tools to configure and monitor pci port in the main board
    lm_sensors # sensor tools
    acpi # battery monitoring and management tool
    acpid # acpi deamon
    ncdu # storage analysis tool
    htop # better top (task manager)

  ];
}
