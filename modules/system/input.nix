{
  flake.nixosModules.input = {
    hardware.keyboard.qmk = {
      enable = true;
	    keychronSupport = true;
	  };
  };
}
