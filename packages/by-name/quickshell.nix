{
  inputs,
  stdenv,
  kdePackages,
}: let
  system = stdenv.hostPlatform.system;
  baseQuickshell = inputs.quickshell.packages.${system}.default;
  qmlNiri = inputs.qml-niri.packages.${system}.default;
in
  baseQuickshell.withModules (
    [qmlNiri]
    ++ (with kdePackages; [
      qt5compat
      qtmultimedia
      qtimageformats
      qtsvg
    ])
  )
