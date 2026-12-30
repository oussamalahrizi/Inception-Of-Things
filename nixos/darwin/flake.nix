{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nix-darwin.url = "github:nix-darwin/nix-darwin/nix-darwin-26.11";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    { self, nix-darwin, ... }:
    {
      darwinConfigurations.builder = nix-darwin.lib.darwinSystem {
        modules = [
          ./darwin-builder.nix
          {
            nixpkgs.hostPlatform = "aarch64-darwin";
            system.stateVersion = 7;
            nix.settings.experimental-features = [
              "nix-command"
              "flakes"
            ];
          }
        ];
      };
    };
}
