# Riglet: rust, the Rust toolchain for the coding buddy.
#
# Cargo, rustc, the lints and rust-analyzer live here so a Rust project's own
# loop (cargo build/test/clippy) runs inside the sandbox without depending on
# the nix daemon socket or a `nix develop`. The toolchain comes from this rig's
# nixpkgs (follows sunflake's, so it is the system version).
self:
{ pkgs, lib, ... }:
{
  config.riglets.rust = {
    tools = [
      pkgs.cargo
      pkgs.rustc
      pkgs.clippy
      pkgs.rustfmt
      pkgs.rust-analyzer
    ];
    meta = {
      description = "The Rust toolchain (cargo, rustc, clippy, rustfmt, rust-analyzer) for building and checking Rust projects";
      intent = "toolbox";
      disclosure = lib.mkDefault "none";
      status = "stable";
      version = "0.1.0";
      keywords = [
        "rust"
        "cargo"
        "rustc"
        "clippy"
        "rustfmt"
        "rust-analyzer"
      ];
      whenToUse = [
        "building, testing or linting a Rust project"
      ];
    };
  };
}
