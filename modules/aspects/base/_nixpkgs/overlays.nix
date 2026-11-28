{ inputs, ... }: [
  inputs.nix-vscode-extensions.overlays.default
  inputs.noctalia.overlays.default

  (final: prev: {
    nur = import inputs.nur {
      nurpkgs = prev;
      pkgs = prev;
    };
    noCuda = import inputs.nixpkgs {
      localSystem = "x86_64-linux";
      config = {
        cudaSupport = false;
      };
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
    niri = prev.niri.overrideAttrs (old: {
      # TODO: Niri new release
      patches = (old.patches or [ ]) ++ [
        ./niri-shm-fallback.patch
      ];
      postPatch = (old.postPatch or "") + ''
        substituteInPlace resources/niri-session \
          --replace-fail 'systemctl --user import-environment' \
          'systemctl --user import-environment DISPLAY WAYLAND_DISPLAY XDG_SESSION_TYPE XDG_CURRENT_DESKTOP NIRI_SOCKET DBUS_SESSION_BUS_ADDRESS PATH'
      '';
    });
  })

]
