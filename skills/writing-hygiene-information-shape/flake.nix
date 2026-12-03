{
  description = "writing-hygiene-information-shape: Agent skill — pick the right shape (prose, list, table, Mermaid diagram, or callout) and structure lists and comparison tables for scanning";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    agent-skills-nix = {
      url = "github:nhooey/agent-skills-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { nixpkgs, agent-skills-nix, ... }:
    agent-skills-nix.lib.mkSkillFlake {
      inherit nixpkgs;
      source = import ../../source.nix;
      skillName = "writing-hygiene-information-shape";
      src = ./.;
    };
}
