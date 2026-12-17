{
  description = "writing-skills: Agent skills for what to say and how to structure it, for any author in any format, as a Nix flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    agent-skills-nix = {
      url = "github:nhooey/agent-skills-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      agent-skills-nix,
    }:
    agent-skills-nix.lib.mkSkillRepoFlake {
      inherit self nixpkgs;
      owner = "nhooey";
      name = "agent-skills-nhooey-writing-all";
      checks.skillChecks.enable = true;
    };
}
