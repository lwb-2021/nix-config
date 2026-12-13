{ ... }: {
  flake-file.inputs = {

    luciole = {
      url = "github:noctalia-dev/luciole/cachix";
      inputs.nixpkgs.autoFollow = false;
    };

  };
  flake.aspects.desktop = {
    nixos = {
      services.gvfs.enable = true; # For luciole
    };
    hm = { inputs, ... }: {
      imports = [ inputs.luciole.homeModules.default ];

      programs.luciole = {
        enable = true;
        settings = {
          browser = {
            view_mode = "grid";
            show_hidden = false;
          };
        };
      };

      desktop.default-applications.file-manager = "luciole";

      data.local.directories = [
        ".config/gtk-3.0" # For bookmarks (TODO: better persistence method)
      ];

    };
  };
}
