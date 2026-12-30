{
  description = "Devenv shell and nixos box building dependency";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    box.url = "path:./nixos";
  };

  outputs =
    {
      nixpkgs,
      box,
      ...
    }:
    let
      systems = nixpkgs.lib.genAttrs [
        "aarch64-darwin"
        "x86_64-linux"
      ];
    in
    {
      # build box file
      packages = systems (system: {
        buildBox = box.packages.${system}.default;
      });
      # launch devshell with devenv and work from there
      devShells = systems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          default = pkgs.mkShell {
            packages = [ pkgs.devenv ];
          };
        }
      );
    };
}
