{
  description = "writing-hygiene-concrete-context: Agent skill — open with what the project does and which part the text concerns, then name every file, command, flag and value instead of pointing at it, with an example for each behaviour";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    agent-skill-flake.url = "github:nhooey/agent-skill-flake";
    agent-skill-flake.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    { nixpkgs, agent-skill-flake, ... }:
    agent-skill-flake.lib.mkSkillFlake {
      inherit nixpkgs;
      source = import ../../source.nix;
      skillName = "writing-hygiene-concrete-context";
      src = ./.;
    };
}
