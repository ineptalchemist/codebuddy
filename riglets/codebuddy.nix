# Riglet: codebuddy, the coding buddy.
#
# The containment is buddybox's `sandbox` riglet; this carries the coding
# workflow — the project's own loop, the tracked-tree trap, and the hand-off.
self:
{ lib, ... }:
{
  config.riglets.codebuddy = {
    meta = {
      description = "The coding buddy: work in a project tree, validate with its own loop, and hand the commit back";
      intent = "playbook";
      disclosure = lib.mkDefault "eager";
      status = "experimental";
      version = "0.1.0";
      keywords = [
        "codebuddy"
        "coding"
        "git"
        "tests"
      ];
      whenToUse = [
        "changing code in a project tree"
        "about to hand a commit back to the human"
      ];
    };
    docs = ./docs/codebuddy;
  };
}
