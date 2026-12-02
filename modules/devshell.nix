{
  # `nix develop` (or direnv via ./.envrc) for working on this flake.
  # Nix tooling lives here instead of in the system profile; neovim picks up
  # nixd/nixfmt from PATH when started inside the shell.
  perSystem =
    { pkgs, ... }:
    {
      devShells.default = pkgs.mkShell {
        packages = with pkgs; [
          nixd # LSP
          nixfmt # formatter (RFC 166 style)
        ];
      };

      formatter = pkgs.nixfmt-tree;
    };
}
