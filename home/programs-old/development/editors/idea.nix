{ pkgs, ... }:
{
  home.packages = with pkgs; [
    intellij-idea
  ];
  data.local.directories = [
    ".local/share/JetBrains"
    ".config/JetBrains"
  ];

}
