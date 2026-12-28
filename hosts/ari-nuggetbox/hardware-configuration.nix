{
  config,
  pkgs,
  ...
}:
{

  providers.devices.udev.packages = [
    (pkgs.writeTextDir
    "etc/udev/rules.d/50-urx-hub.rules"
    ''
      # URX Core65 Wired
      KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="36b0", ATTRS{idProduct}=="3131", MODE:="0660", TAG+="uaccess"
    '')
  ];

  boot = {
    extraModulePackages = [ ];
    initrd = {
      kernelModules = [ "kvm-amd" ];
      availableKernelModules = [
        "xhci_pci"
        "ahci"
        "nvme"
        "usb_storage"
        "usbhid"
        "sd_mod"
        "sr_mod"
      ];
    };
  };
  programs.modprobe.blacklist = [ "amdgpu" ];

  fileSystems = {
    "/" = {
      device = "/dev/disk/by-uuid/d26f06d0-d7f6-4e10-b15d-b3cf1c4227e1";
      fsType = "xfs";
    };

    "/boot" = {
      device = "/dev/disk/by-uuid/3F8E-C92C";
      fsType = "vfat";
      options = [
        "fmask=0077"
        "dmask=0077"
      ];
    };

    "/mnt/hdd" = {
      device = "/dev/disk/by-label/HDD";
      fsType = "ext4";
      options = [
        "defaults"
        "nofail"
      ];
    };
  };

  swapDevices = [ ];

  hardware = {
    graphics.enable = true;
    graphics.enable32Bit = true;

    nvidia = {
      enable = true;
      package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
      modesetting.enable = true;
    };

    cpu.amd.updateMicrocode = true;

    firmware = with pkgs; [
      linux-firmware
      sof-firmware
    ];
  };
}
