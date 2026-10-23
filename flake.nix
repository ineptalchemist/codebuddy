{
  description = "codebuddy -- the coding buddy rig for the sunflake agent system";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    rigup.url = "github:YPares/rigup.nix";

    buddybox = {
      url = "github:ineptalchemist/buddybox";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.rigup.follows = "rigup";
    };
  };

  outputs =
    inputs:
    let
      rig = inputs.rigup {
        inherit inputs;
        projectUri = "ineptalchemist/codebuddy";
      };
    in
    rig;
}
