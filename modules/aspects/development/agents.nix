{ ... }: {
  flake-file.inputs = {
    llm-agents = {
      url = "github:numtide/llm-agents.nix";
      inputs = {
        nixpkgs.autoFollow = false;
        bun2nix.inputs.nixpkgs.autoFollow = false;
      };
    };
  };
  flake.aspects.development = {
    nixos = { };
    hm =
      { pkgs, inputs, ... }:
      {

        imports = [ ./_agents/module.nix ];

        programs.aichat.enable = true;
        programs.mcp = {
          enable = true;
        };

        home.file.".agents/AGENTS.md".source = ./_agents/context.md;

        home.packages =
          with inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system};
          [ dsh ]
          ++ (with pkgs; [
            pnpm
            rtk
          ]);
        data.persistence = {
          directories = [ ".dsh" ];
        };
        desktop.autostart.commands = [
          "systemd-run --user --collect --unit=dsh-web dsh web --no-open"
        ];

      };
  };
}
