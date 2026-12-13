# writing-skills

Agent skills for what to say and how to structure it, for any author in any format, packaged as a Nix flake built by [agent-skills-nix](https://github.com/nhooey/agent-skills-nix).
Each skill is a directory under `skills/` with a `SKILL.md` and its own `flake.nix`.

## Build and test

- `nix develop`: enter the dev shell; run `menu` to list its commands.
- Project AI skills are declared in `.agents/skills.yaml` and reconciled with `nix run github:nhooey/agent-skills-nix#reconcile`.
- `fmt`: format the repository, nixfmt over `*.nix` and prettier over `*.md` and `*.yaml`.
- `check`: run `nix flake check`, which checks that every file is formatted and runs agent-skills-nix's `skillChecks` module.
- Skill structure is held by agent-skills-nix's `skill-layout` and `skill-description` checks: SKILL.md frontmatter is a strict-YAML mapping, its `name` matches the skill's directory, its `description` is within 1,024 characters, the skill's `flake.nix` builds the same `skillName`, and relative links resolve.
  They read their settings from `skill-checks.toml`, which turns on the `skill-flake` rule.
- agent-skills-nix's `skill-description` check holds each skill listed under `trigger-first` in `skill-checks.toml` to a description that opens on `Load ` and stays within 500 characters.
- To run those checks from a checkout of agent-skills-nix rather than the version `flake.lock` pins:

  ```bash
  nix flake check --override-input agent-skills-nix path:<agent-skills-nix checkout> --no-write-lock-file
  ```
