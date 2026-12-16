{ pkgs, ... }:
{
  imports = [
    ../../modules/vr.nix
    ../../profiles/user/ponfertato
  ];

  boot.supportedFilesystems = [
    "ntfs"
    "exfat"
  ];

  boot.kernelParams = [
    "amd_pstate=active"
    "mem_sleep_default=deep"
    "loglevel=3"
    "nowatchdog"
    "quiet"
    "splash"
  ];

  boot.kernel.sysctl = {
    "vm.swappiness" = 10;
  };

  environment.sessionVariables = {
    ELECTRON_OZONE_PLATFORM_HINT = "wayland";
    GDK_BACKEND = "wayland,x11";
    LANG = "ru_RU.UTF-8";
    LC_TIME = "ru_RU.UTF-8";
    LIBVA_DRIVER_NAME = "radeonsi";
    MOZ_ENABLE_WAYLAND = "1";
    NIXOS_OZONE_WL = "1";
    QT_QPA_PLATFORM = "wayland";
    SDL_VIDEODRIVER = "wayland";
    VDPAU_DRIVER = "radeonsi";
    XDG_CURRENT_DESKTOP = "KDE";
    XDG_SESSION_TYPE = "wayland";
  };

  hardware.bluetooth = {
    disabledPlugins = [ "sap" ];
    enable = true;
    powerOnBoot = true;
    settings.General.ControllerMode = "dual";
  };

  networking.hostName = "potatoLaptop";

  services = {
    avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
    };
    desktopManager.plasma6.enable = true;
    displayManager.plasma-login-manager.enable = true;
    fprintd.enable = true;
    openssh = {
      enable = true;
      openFirewall = true;
    };
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };
    printing.enable = true;
    xserver = {
      enable = true;
      xkb.layout = "us,ru";
    };
  };

  hardware.cpu.amd.updateMicrocode = true;
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      libvdpau-va-gl
      mesa
    ];
  };

  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [ kdePackages.xdg-desktop-portal-kde ];
    config.common.default = "*";
  };

  programs.steam = {
    enable = true;
    dedicatedServer.openFirewall = true;
    remotePlay.openFirewall = true;
    extraCompatPackages = with pkgs; [
      unstable.proton-ge-bin
    ];
    extraPackages = with pkgs; [
      unstable.steamvr-linux-fixes
    ];
  };

  environment.systemPackages = with pkgs; [
    unstable.heroic
    unstable.prismlauncher
    unstable.sunvox
  ];
}
