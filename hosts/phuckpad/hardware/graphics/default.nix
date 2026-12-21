{ pkgs, ... }: {
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      mesa.opencl
    ];
  };

  # Enable early loaded GPU driver
  hardware.amdgpu.initrd.enable = true;
}
