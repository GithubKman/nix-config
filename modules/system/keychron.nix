{
  flake.nixosModules.keychron = {
    hardware.keyboard.qmk = {
      enable = true;
	    keychronSupport = true;
	  };
    services.udev.extraRules = ''
      # Keychron hidraw (Needed for WebUSB access on Chromium browsers)
      KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3434", MODE="0660", GROUP="users", TAG+="uaccess"
      # Configure USB (Example)
      SUBSYSTEM=="usb",  ATTRS{idVendor}=="3434", ATTRS{idProduct}=="0161", MODE="0660", GROUP="users", TAG+="uaccess"
    '';
  };
}
