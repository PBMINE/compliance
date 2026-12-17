{
  rojo,
  zstd,
}:
rojo.overrideAttrs (old: {
  buildInputs = (old.buildInputs or [ ]) ++ [ zstd ];
})
