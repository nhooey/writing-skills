{
  description = "writing-hygiene: Agent skill — structure, shape, hierarchy, progressive disclosure, concrete context, declarative state, and canonical labels for technical writing";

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
      skillName = "writing-hygiene";
      description = "Structure, shape, hierarchy, progressive disclosure, concrete context, declarative state, and canonical labels for technical writing";
      src = ./.;
      extraDirs = [
        "harness"
        "model-tiers"
      ];
    };
}
