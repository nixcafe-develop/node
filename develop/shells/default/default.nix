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
    pnpm
    yarn-berry
    bun
    deno
    ni # @antfu/ni
  ];

  shellHook = ''
    ${gitHooks.shellHook}

    if [ -d "$PWD/node_modules/.bin" ]; then
      export PATH="$PWD/node_modules/.bin:$PATH"
    fi

    echo "node version: $(${node}/bin/node --version)"
  '';

  buildInputs = gitHooks.enabledPackages;
}
