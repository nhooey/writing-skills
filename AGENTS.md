# writing-skills

Agent skills for what to say and how to structure it, for any author in any format, packaged as a Nix flake built by [agent-skills-nix](https://github.com/nhooey/agent-skills-nix).
Each skill is a directory under `skills/` with a `SKILL.md`.

## Build and test

- `nix flake check`: build every skill package, verify formatting, validate `.agents/skills.yaml`, and run `agent-skills-nix` mechanical checks (`skill-shipped-links`, `skill-budget`, `skill-scripts`, `skill-public-leak`) plus `skill-layout`, `skill-description`, and `skill-lint`.
- `nix fmt`: format `*.nix` with `nixfmt`.
- `nix flake update`: update flake inputs and rewrite `flake.lock`.
- `nix develop`: enter the dev shell (`nixfmt` on `PATH`).
- Project AI skills are declared in `.agents/skills.yaml` and reconciled with `nix run github:nhooey/agent-skills-nix#reconcile`.
- Skill structure is held by `agent-skills-nix`'s `skill-layout`, `skill-description`, and `skill-lint` checks: `SKILL.md` frontmatter is a strict-YAML mapping, its `name` matches the skill's directory, its `description` is within 1,024 characters, and relative links resolve.
  They read their settings from `skill-checks.toml`.
- `agent-skills-nix`'s `skill-description` check holds each skill listed under `trigger-first` in `skill-checks.toml` to a description that opens on `Load ` and stays within 500 characters.
- To run those checks from a checkout of `agent-skills-nix` rather than the version `flake.lock` pins:

  ```bash
  nix flake check --override-input agent-skills-nix path:<agent-skills-nix checkout> --no-write-lock-file
  ```
