{
  description = "writing-skills: Agent skills for what to say and how to structure it, for any author in any format, as a Nix flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
    systems.url = "github:nix-systems/default";
    # `agent-skills-nix` is the builder library, not a skill — it turns skill
    # directories into installable flakes and aggregates them, and exports
    # `flakeModules.skillChecks` for `skill-layout` and `skill-description`.
    agent-skills-nix = {
      url = "github:nhooey/agent-skills-nix";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        treefmt-nix.follows = "treefmt-nix";
      };
    };
    devshell = {
      url = "github:numtide/devshell";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    document-skills = {
      url = "github:nhooey/document-skills";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        treefmt-nix.follows = "treefmt-nix";
        agent-skills-nix.follows = "agent-skills-nix";
      };
    };
    # Declared explicitly even though `agent-skills-nix` already pulls in
    # `treefmt-nix` transitively: this flake owns its formatter toolchain
    # rather than borrowing a dependency's. The consumers above `follows` this
    # input so the whole tree resolves to one version.
    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      flake-parts,
      agent-skills-nix,
      ...
    }@inputs:
    let
      # The skills this repo outputs: every skill under ./skills built into
      # per-skill packages plus the base install/preview apps.
      base = agent-skills-nix.lib.mkAllSkillsFlake {
        inherit nixpkgs;
        source = import ./source.nix;
        skillsDir = ./skills;
        packagePrefix = "agent-skill-";
        extraDirs = [
          "harness"
          "model-tiers"
        ];
        # Ship the reference pages a SKILL.md links beside it (examples.md,
        # commands.md, ...); by default only SKILL.md, references/ and
        # scripts/ are installed. Lower-case names only, so a skill's
        # README.md stays in the repo for people instead of being installed.
        extraFiles = [ "[a-z]*.md" ];
        # Name the aggregate by owner+topic (agent-skills-nhooey-writing-all)
        # rather than the owner-wide `agent-skills-nhooey-all`. The owner-wide
        # key would collide across all repos this owner publishes under
        # agent-skills-nixpkgs / nur-packages' last-write-wins `//` merge; the
        # owner+topic name is resolvable and unique, mirroring git-skills's
        # `agent-skills-nhooey-git-all`. The aggregate carries the home-manager
        # `isFlakeSkillsEnv` passthru itself, so `default` is directly
        # installable.
        name = "agent-skills-nhooey-writing-all";
      };
    in
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = import inputs.systems;
      imports = [
        inputs.agent-skills-nix.flakeModules.skillChecks
        inputs.devshell.flakeModule
        inputs.treefmt-nix.flakeModule
      ];

      perSystem =
        { pkgs, system, ... }:
        {
          packages = base.packages.${system};

          apps = base.apps.${system};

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

          # `nix fmt` runs nixfmt over `.nix`, prettier over `.md` / `.yaml`,
          # and `markdown-sentence-per-line` plus `rumdl` over `.md`; the
          # module also surfaces a `checks.${system}.treefmt` so `nix flake
          # check` fails on any unformatted or invalid file. prettier's
          # includes are pinned to markdown and YAML so it leaves JSON, such as
          # a skill's `evals.json`, alone. Add formatters here as other tracked
          # file types arrive.
          treefmt = {
            projectRootFile = "flake.nix";
            programs.nixfmt.enable = true;
            programs.prettier.enable = true;
            settings.formatter.prettier.includes = [
              "*.md"
              "*.yaml"
              "*.yml"
            ];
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
    };
}
