{
  # Neovim, fully managed by home-manager:
  # - plugins (and their native parts / treesitter parsers) are built by Nix
  #   and put on the packpath, nothing is downloaded at runtime
  # - ./config/init.lua becomes home-manager's init.lua
  # - LSP servers and CLI tools are added to neovim's PATH only
  flake.nixosModules.neovim =
    { config, pkgs, ... }:
    {
      home-manager.users.${config.my.username} = {
        programs.neovim = {
          enable = true;
          defaultEditor = true; # EDITOR + VISUAL

          # Written to ~/.config/nvim/init.lua. Kept as a real Lua file so it
          # stays editable with lua_ls/stylua; plugin configs that other
          # modules add via `plugins.*.config` are appended after it.
          initLua = builtins.readFile ./config/init.lua;

          plugins = with pkgs.vimPlugins; [
            # UI / core UX
            guess-indent-nvim
            gitsigns-nvim
            which-key-nvim
            tokyonight-nvim
            todo-comments-nvim
            mini-nvim

            # Search & navigation
            plenary-nvim
            telescope-nvim
            telescope-ui-select-nvim
            telescope-fzf-native-nvim

            # LSP / formatting
            fidget-nvim
            nvim-lspconfig
            conform-nvim

            # Completion & snippets
            luasnip
            blink-cmp

            # Parsers are compiled here instead of by :TSInstall at runtime.
            # Use `nvim-treesitter.withAllGrammars` to get every language.
            (nvim-treesitter.withPlugins (
              p: with p; [
                bash
                c
                cpp
                diff
                html
                json
                lua
                luadoc
                markdown
                markdown_inline
                nix
                query
                rust
                toml
                vim
                vimdoc
              ]
            ))
          ];

          # Only on neovim's PATH, not the user profile
          extraPackages = with pkgs; [
            # LSPs / formatters (nixd + nixfmt come from the flake devshell)
            rust-analyzer
            clang-tools
            lua-language-server
            stylua
            # Telescope
            ripgrep
            fd
          ];
        };

        # The colorscheme is set in init.lua (tokyonight). Stylix's target would
        # append a mini.base16 setup after init.lua and override it.
        stylix.targets.neovim.enable = false;

        xdg.configFile = {
          "nvim/.stylua.toml".source = ./config/.stylua.toml;
          "nvim/lua" = {
            source = ./config/lua;
            recursive = true;
          };
        };
      };
    };
}
