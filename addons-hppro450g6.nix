{ config, pkgs, ... }: {

  ############################################################################
  # Enable nvidia driver (no support from nouveau ... any more)
  ############################################################################

  #hardware.nvidia.branch = "legacy_580";

  nixpkgs.config.allowUnfree = true;

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    modesetting.enable = true;
    open = false; # Required: MX130 (Maxwell) does not support NVIDIA open kernel modules
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.legacy_580;

    prime = {
      offload = {
        enable = true;
        enableOffloadCmd = true; # Adds `nvidia-offload` command
      };
      # Convert hex bus IDs from `lspci` to decimal (e.g., 02.0 -> 0@2:0)
      intelBusId = "PCI:0@0:2:0";
      nvidiaBusId = "PCI:1@0:0:0";
    };
  };

  services.ollama = {
    enable = true;
    package = pkgs.ollama-cuda;
  };

  #environment.systemPackages = with pkgs; [
  #  ollama-cuda
  #];

  ############################################################################
  # Fingerprint reader
  ############################################################################

  # Install the driver
  # services.fprintd.enable = true;
  # If simply enabling fprintd is not enough, try enabling fprintd.tod...
  # services.fprintd.tod.enable = true;
  # ...and use one of the next four drivers
  # services.fprintd.tod.driver = pkgs.libfprint-2-tod1-goodix; # Goodix driver module
  # services.fprintd.tod.driver = pkgs.libfprint-2-tod1-elan; # Elan(04f3:0c4b) driver
  # services.fprintd.tod.driver = pkgs.libfprint-2-tod1-vfs0090; # (Marked as broken as of 2025/04/23!) driver for 2016 ThinkPads
  # services.fprintd.tod.driver = pkgs.libfprint-2-tod1-goodix-550a; # Goodix 550a driver (from Lenovo)

  # however for focaltech 2808:a658, use fprintd with overidden package (without tod)
  # services.fprintd.package = pkgs.fprintd.override {
  #   libfprint = pkgs.libfprint-focaltech-2808-a658;
  # };
  # this package is deprecated as of 2026 due to copyright reasons, you may search the internet for archived caches
}
