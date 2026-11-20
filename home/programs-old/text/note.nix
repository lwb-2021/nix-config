{ config, pkgs, ... }:
{
  programs.obsidian = {
    enable = true;
    defaultSettings = {
    };
    vaults."${config.home.homeDirectory}/Documents/Notes" = {
      enable = false;
    };
  };

  data.sync.folders = [
    "Documents/Notes"
  ];

  xdg.autostart.entries = [
    "${pkgs.obsidian}/share/applications/md.obsidian.Obsidian.desktop"
  ];
}
