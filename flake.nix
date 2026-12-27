{
  description = "Neolux macOS and user environment";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin.url = "github:nix-darwin/nix-darwin/master";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
    home-manager.url = "github:nix-community/home-manager/master";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
  };
  outputs =
    {
      self,
      nixpkgs,
      nix-darwin,
      home-manager,
    }:
    let
      system = "aarch64-darwin";
      pkgs = nixpkgs.legacyPackages.${system};
      username = "neolux";
    in
    {
      darwinConfigurations.airm4 = nix-darwin.lib.darwinSystem {
        modules = [
          ./hosts/airm4
          {
            nixpkgs.hostPlatform = system;
            system.primaryUser = username;
            system.configurationRevision = self.rev or self.dirtyRev or null;
          }
        ];
      };
      homeConfigurations.airm4 = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        extraSpecialArgs = { inherit username; };
        modules = [ ./hosts/airm4/home.nix ];
      };
      packages.${system} = (import ./packages/darwin pkgs) // {
        inherit (home-manager.packages.${system}) home-manager;
        spaceknife = pkgs.callPackage ./packages/darwin/spaceknife.nix { };
      };
      devShells.${system} = import ./shells pkgs;
      formatter.${system} = pkgs.nixfmt;
      checks.${system} = {
        darwin = self.darwinConfigurations.airm4.system;
        home = self.homeConfigurations.airm4.activationPackage;
      };
    };
}
