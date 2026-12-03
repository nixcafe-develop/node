{
  inputs,
  pkgs,
  system,
  ...
}:
let
  gitHooks = inputs.self.checks.${system}.git-hooks;
  node = pkgs.nodejs;
in
pkgs.mkShell {
  packages = with pkgs; [
    node
    corepack
    ni # @antfu/ni
    bun
    deno
  ];

  shellHook = ''
    ${gitHooks.shellHook}

    if [ -d "$PWD/node_modules/.bin" ]; then
      export PATH="$PWD/node_modules/.bin:$PATH"
    fi

    export COREPACK_ENABLE_DOWNLOAD_PROMPT=0
    echo "node version: $(${node}/bin/node --version)"
  '';

  buildInputs = gitHooks.enabledPackages;
}
