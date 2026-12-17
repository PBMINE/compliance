{
  luau-lsp,
  inputs,
  python3,
}:
luau-lsp.overrideAttrs (oldAttrs: {
  version = "1.71.0";
  src = inputs.luau-lsp-latest;

  nativeBuildInputs = (oldAttrs.nativeBuildInputs or [ ]) ++ [ python3 ];
})
