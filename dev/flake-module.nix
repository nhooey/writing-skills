{
  inputs,
  ...
}:
{
  imports = [
    inputs.agent-skills-nix.flakeModules.skillChecks
    inputs.devshell.flakeModule
    inputs.treefmt-nix.flakeModule
  ];

  perSystem =
    { pkgs, system, ... }:
    {
      devshells.default = {
        name = "writing-skills";
        motd = ''
          {bold}{14}🚀 Entering writing-skills dev shell{reset}
          Run {bold}menu{reset} to list available commands.
        '';
        commands = [
          # ci
          {
            category = "ci";
            name = "check";
            help = "Run all flake checks";
            command = "nix flake check";
          }

          # dev
          {
            category = "dev";
            name = "fmt";
            help = "Format all files with treefmt";
            command = "nix fmt";
          }

          # maintenance
          {
            category = "maintenance";
            name = "update-flake";
            help = "Update flake.lock inputs";
            command = "nix flake update";
          }
        ];
      };

      # `nix fmt` runs nixfmt over `.nix`, yamlfmt over `.yaml` / `.yml`,
      # and `markdown-sentence-per-line` plus `rumdl` over `.md`; the
      # module also surfaces a `checks.${system}.treefmt` so `nix flake
      # check` fails on any unformatted or invalid file.
      treefmt = {
        projectRootFile = "flake.nix";
        programs = {
          nixfmt.enable = true;
          yamlfmt.enable = true;
        };
        settings.formatter.markdown-sentence-per-line = {
          command = pkgs.lib.getExe inputs.document-skills.packages.${system}.markdown-sentence-per-line;
          includes = [ "*.md" ];
        };
        settings.formatter.rumdl = {
          command = pkgs.lib.getExe pkgs.rumdl;
          options = [
            "check"
            "--no-cache"
            "--config"
            "${inputs.document-skills}/skills/markdown-hygiene/.rumdl.toml"
          ];
          includes = [ "*.md" ];
        };
      };
    };
}
