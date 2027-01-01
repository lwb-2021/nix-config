{ inputs, ... }: [
  inputs.nix-vscode-extensions.overlays.default
  inputs.noctalia.overlays.default

  (final: prev: {
    nur = import inputs.nur {
      nurpkgs = prev;
      pkgs = prev;
    };
  })

  (final: prev: {
    thunar-archive-plugin = prev.thunar-archive-plugin.overrideAttrs (_: {
      postInstall = ''
        cp ${prev.xarchiver}/libexec/thunar-archive-plugin/* $out/libexec/thunar-archive-plugin/
      '';
    });

  })

  (final: prev: {
    inherit (prev.lixPackageSets.lix_2_96)
      nixpkgs-review
      # nix-direnv # No need to add this and this also causes error
      nix-eval-jobs
      nix-fast-build
      colmena
      ;
  })

  (final: prev: {
    # TODO: https://github.com/NixOS/nixpkgs/pull/607469
    waypaper = prev.callPackage (import (
      builtins.fetchurl {
        url = "https://github.com/AshamedConsequence/nixpkgs/raw/18ac34dabaca783e041a4e3b43872967d48af1cd/pkgs/by-name/wa/waypaper/package.nix";
        sha256 = "sha256:0jr6vlwb61ci0h6z6zd7hm355arzqpijcavnzrbx5ydrc6yv0myq";
      }
    )) { };
  })

]
