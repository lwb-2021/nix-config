{ ... }: {
  flake-file.inputs = {
    flyline.url = "github:HalFrgrd/flyline";
  };
  flake.aspects.shell = {
    nixos = { pkgs, inputs, ... }: {
      imports = [
        inputs.flyline.nixosModules.default
      ];

      programs.flyline = {
        enable = true;
        package = pkgs.flyline;
      };
    };
  };
}
