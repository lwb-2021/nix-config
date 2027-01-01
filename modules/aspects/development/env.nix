{ ... }: {
  flake-file.inputs.direnv-instant.url = "github:Mic92/direnv-instant";
  flake.aspects.development = {
    nixos = { };
    hm = { inputs, ... }: {
      imports = [ inputs.direnv-instant.homeModules.direnv-instant ];

      programs.direnv-instant.enable = true;
      programs.direnv = {
        nix-direnv.enable = true;
      };

    };
  };
}
