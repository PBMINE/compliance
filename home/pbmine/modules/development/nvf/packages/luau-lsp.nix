{
  luau-lsp,
  inputs,
  python3,
}:
luau-lsp.overrideAttrs (oldAttrs: {
  version = "1.71.0";
  src = inputs.luau-lsp-latest;

  patches = [ ./luau-linter-exported.patch ];

  nativeBuildInputs = (oldAttrs.nativeBuildInputs or [ ]) ++ [ python3 ];
})
