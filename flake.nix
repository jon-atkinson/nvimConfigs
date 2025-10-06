{
  description = "My nvim config (multi-platform, configure seperately in HM)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs, ... }:
  {
    homeManagerModules.nvim = { pkgs, ... }:
    {
      programs.neovim = {
        enable = true;
        package = pkgs.neovim;
        viAlias = true;
        vimAlias = true;
        extraConfig = ''
          set runtimepath+=${self}
        '';
      };
    };
  };
}
