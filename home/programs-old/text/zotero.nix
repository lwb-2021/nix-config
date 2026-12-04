{ pkgs, ... }:
{
  # TODO
  home.packages = with pkgs; [
    # zotero
  ];

  # TODO: wait for module
  data.local.directories = [
    ".local/share/Zotero"
  ];
}
