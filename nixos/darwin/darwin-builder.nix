{ pkgs, ... }:
{
  # Apple VZ (virtualization api) runs the ARM Linux builder VM → QEMU inside it uses /dev/kvm
  # to run a nested VM → the nested VM creates the disk image → Nix packages
  # it as nixos.box. magic right? only possible with nix-darwin (god forbid)
   nix.linux-builder = {
    enable = true;
    package = pkgs.darwin.linux-builder-vz;
    systems = [ "aarch64-linux" ];
    config.virtualisation.vz.nestedVirtualization = true;
  };
}

