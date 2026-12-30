{
  lib,
  rustPlatform,
  fetchFromGitHub,
  applyPatches,
  robloxSupport ? true,
  pkg-config,
  openssl,
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "selene";
  version = "0.33.0";

  src = applyPatches {
    src = fetchFromGitHub {
      owner = "kampfkarren";
      repo = "selene";
      tag = finalAttrs.version;
      hash = "sha256-4HNlLs/ZwYRt4sicFguVEIJHENfMgH/EMiAT4GJtJck=";
    };
    patches = [ ./selene-fullmoon-3.2.patch ];
  };

  cargoHash = "sha256-3uY31zvg81h8ep/5U0xT6fIwNn3AaJwx1l9jJBH8hy4=";

  nativeBuildInputs = lib.optionals robloxSupport [
    pkg-config
  ];

  buildInputs = lib.optionals robloxSupport [
    openssl
  ];

  buildNoDefaultFeatures = !robloxSupport;

  meta = {
    description = "Blazing-fast modern Lua linter written in Rust";
    mainProgram = "selene";
    homepage = "https://github.com/kampfkarren/selene";
    changelog = "https://github.com/kampfkarren/selene/blob/${finalAttrs.version}/CHANGELOG.md";
    license = lib.licenses.mpl20;
    maintainers = with lib.maintainers; [ liberodark ];
  };
})
