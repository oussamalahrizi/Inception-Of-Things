{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    vagrant-keys = {
      # for getting the public key starting by this version of vagrant
      # not needed if you have a custom public key registered
      url = "github:hashicorp/vagrant/v2.4.0";
      flake = false;
    };

    vagrant-libvirt = {
      # needed for building the Linux box using create_box script
      url = "github:vagrant-libvirt/vagrant-libvirt";
      flake = false;
    };
  };

  outputs =
    { self, nixpkgs, ... }@inputs:
    let
      forLinux = nixpkgs.lib.genAttrs [
        "aarch64-linux"
        "x86_64-linux"
      ];
    in
    {
      nixosConfigurations = forLinux (
        system:
        nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [ ./config.nix ];
          specialArgs = { inherit inputs; };
        }
      );

      packages =
        forLinux (system: {
          default = nixpkgs.legacyPackages.${system}.callPackage ./box.nix {
            image = self.nixosConfigurations.${system}.config.system.build.images.qemu-efi;
            createBox = "${inputs.vagrant-libvirt}/tools/create_box.sh";
          };
        })
        // {
          # The Mac selects the ARM Linux box; its Linux builder does the build.
          # the disk output is an aarch64 linux 
          aarch64-darwin.default = self.packages.aarch64-linux.default;
        };
    };
}
