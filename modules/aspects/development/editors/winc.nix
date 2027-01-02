{ ... }: {
  flake.aspects.development = {
    nixos = { };
    hm =
      { pkgs, ... }:
      {

        home.packages = [
          pkgs.nur.repos.lwb-2021.winc
        ];

        # xdg.mimeApps.defaultApplications = {
        #   "text/plain" = "";
        #   "text/markdown" = "";
        # };

        data.local.directories = [ ];
      };
  };
}
