{
  description = "Neolux macOS and user environment";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin.url = "github:nix-darwin/nix-darwin/master";
    # 两个模块共用 flake.lock 中的 nixpkgs，避免各自引入不同版本。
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
      # Home Manager 独立激活。只改 home/ 时执行 make home 即可。
      homeConfigurations.airm4 = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        extraSpecialArgs = { inherit username; };
        modules = [ ./hosts/airm4/home.nix ];
      };
      # 应用从 packages/darwin/apps/ 自动注册，新增软件无需在这里逐个列出。
      packages.${system} = (import ./packages/darwin pkgs) // {
        inherit (home-manager.packages.${system}) home-manager;
      };
      devShells.${system} = import ./shells pkgs;
      formatter.${system} = pkgs.nixfmt;
      checks.${system} = {
        darwin = self.darwinConfigurations.airm4.system;
        home = self.homeConfigurations.airm4.activationPackage;
      };
    };
}
