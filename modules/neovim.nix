{
  flake.nixosModules.neovim = { pkgs, ... }: {
    environment.systemPackages = [ pkgs.wget pkgs.git ];
    
    programs.neovim = {
      enable = true;
      defaultEditor = true;
    };

    programs.nvf = {
      enable = true;
      settings = {
        vim = {
          viAlias = true;
          vimAlias = true;
          lsp.enable = true;
          languages = {
            nix.enable = true;
            markdown.enable = true;
            bash.enable = true;
            rust = {
              enable = true;
              extensions.crates-nvim.enable = true;
            };
            python.enable = true;
            go.enable = true;
            typescript.enable = true;
            lua.enable = true;
            java.enable = true;
            clang.enable = true;
            cmake.enable = true;
            make.enable = true;
          };
          statusline.lualine.enable = true;
          telescope.enable = true;
          autocomplete.nvim-cmp.enable = true;
        };
      };
    };
  };
}
