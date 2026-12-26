{
  description = "Neolux Darwin flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin.url = "github:nix-darwin/nix-darwin/master";
    # Optional: omit this to use nix-darwin's tested Nixpkgs pin.
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    inputs@{
      self,
      nix-darwin,
      nixpkgs,
    }:
    let
      system = "aarch64-darwin";
      
      configuration = { pkgs, ... }: {
        nixpkgs.hostPlatform = system;

        nix.settings = {
            experimental-features = [
              "nix-command"
              "flakes"
            ];
            substituters = [
              "https://mirrors.sjtug.sjtu.edu.cn/nix-channels/store"
              "https://cache.nixos.org"
            ];
          };

        # List packages installed in system profile. To search by name, run:
        # $ nix-env -qaP | grep wget
        environment.systemPackages = with pkgs; [
          vim
          git
          cmake
          ninja
          pkg-config
          uv
          eza
        ];


        homebrew = {
          enable = true;
          casks = [
            "visual-studio-code" 
            "google-chrome@dev"
            "miniforge" # conda
            "loop" # 分屏
            "hammerspoon" # 系统快捷键
            "qspace-pro" # 文件管理
            "iterm2" # 终端
            "anydrag" # 窗口拖放
            "puremac" # Mac 清理软件
            
          ];
        };

        # Enable alternative shell support in nix-darwin.
        programs.zsh.enable = true;

        # Set Git commit hash for darwin-version.
        system.configurationRevision = self.rev or self.dirtyRev or null;

        # Used for backwards compatibility, please read the changelog before changing.
        # $ darwin-rebuild changelog
        system.stateVersion = 6;
        system.primaryUser = "neolux";
      };
    in
    {
      # Build darwin flake using:
      # $ darwin-rebuild build --flake .#simple
      darwinConfigurations."airm4" = nix-darwin.lib.darwinSystem {
        modules = [ configuration ];
      };

      devShells.${system} =
        let
          pkgs = import nixpkgs {
            inherit system;
            config.allowUnfree = true;
          };
        in {
          tex = pkgs.mkShell {
            
          };
        };

    };
}
