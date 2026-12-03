{
  description = "writing-hygiene-declarative-statements: Agent skill — write every artifact as state: a snapshot says what is true, a delta says what became true (before → after), and neither narrates the steps";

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
      skillName = "writing-hygiene-declarative-statements";
      src = ./.;
    };
}
