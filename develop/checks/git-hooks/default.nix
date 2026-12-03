{ inputs, system, ... }:
inputs.git-hooks.lib.${system}.run {
  src = ../../..;

  hooks = {
    nixfmt.enable = true;
    deadnix.enable = true;
    statix.enable = true;

    # biome.enable = true;
    # denofmt.enable = true;
    # denolint.enable = true;
    # eslint.enable = true;
    # prettier.enable = true;
  };
}
