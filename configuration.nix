{ config, pkgs, ... }:

{
  imports = [ ./hardware-configuration.nix ];

  # Bootloader
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # NVIDIA drivers for RTX 3050
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = true;
    prime.offload.enable = false;
  };

  # Enable XFCE
  services.xserver.enable = true;
  services.xserver.desktopManager.xfce.enable = true;
  services.xserver.displayManager.lightdm.enable = true;

  # Basic system
  networking.networkmanager.enable = true;
  time.timeZone = "UTC";
  i18n.defaultLocale = "en_US.UTF-8";
  console.keyMap = "us";

  # Packages
  environment.systemPackages = with pkgs; [
    # Dev tools
    git gcc gnumake cmake meson ninja pkg-config
    python3 nodejs
    neovim alacritty
    # Graphics / game dev
    blender vulkan-tools vulkan-headers vulkan-loader
    libGL mesa
    # Utils
    htop wget curl unzip zip
  ];

  # Theming (Gruvbox dark GTK + Papirus icons + JetBrains Mono font)
  programs.xfce = {
    enable = true;
    panel.plugins.clock.format = "%Y-%m-%d %H:%M";
  };

  # Fonts
  fonts.packages = with pkgs; [
    jetbrains-mono
    dejavu_fonts
    noto-fonts
    noto-fonts-emoji
  ];

  # Enable sound
  sound.enable = true;
  hardware.pulseaudio.enable = false;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  # Allow unfree packages (for NVIDIA)
  nixpkgs.config.allowUnfree = true;

  system.stateVersion = "24.05";
}
