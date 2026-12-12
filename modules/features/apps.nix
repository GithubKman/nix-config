{
  # Desktop applications and CLI tools that don't need any configuration
  flake.nixosModules.apps =
    { config, pkgs, ... }:
    {
      services.ratbagd.enable = true;

      home-manager.users.${config.my.username} = {
        home.packages = with pkgs; [
          _1password-cli
          _1password-gui
          audacity
          calibre
          chromium
          claude-code
          dig
          discord
          fd
          feh
          ffmpeg
          flatpak
          fzf
          gcc
          gh
          gimp
          git-filter-repo
          gnumake
          herdr
          jellyfin-desktop
          keepassxc
          libnotify
          musescore
          nerd-fonts.jetbrains-mono
          ngrok
          nix-search-tv
          opencode
          piper
          qalculate-qt
          qbittorrent
          ripgrep
          swaybg
          thunderbird
          thunar
          timg
          tree
          tree-sitter
          usbutils
          unzip
          vesktop
          vlc
          wiremix
          xdg-utils
          xeyes
        ];

        programs.fuzzel.enable = true;
        stylix.targets.fuzzel.enable = true;
        programs.keepassxc = {
          enable = true;
          settings = {
            FdoSecrets.Enabled = true;
          };
        };
      };
    };
}
