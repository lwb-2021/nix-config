{ ... }: {
  flake.aspects.shell = {
    nixos = { };
    hm =
      {
        inputs,
        ...
      }:
      {
        imports = [
          inputs.nix-index-database.homeModules.default
        ];

        programs.fzf = {
          enable = true;
          historyWidget.command = ""; # Disable history widget
        };
        programs.nix-index-database = {
          comma.enable = true;
        };

        data.persistence.files = [
          ".local/state/comma/choices"
        ];
      };
  };
}
