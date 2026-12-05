{ config, lib, ... }:
let
  pi-config-root = (
    lib.removePrefix config.home.homeDirectory config.programs.pi-coding-agent.configDir
  );
in

{
  data.persistence.directories = [
    ".local/share/opencode" # OpenCode Sessions & Data
    pi-config-root
  ];
}
