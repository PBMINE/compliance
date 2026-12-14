{
  luau-lsp,
  fetchFromGitHub,
  python3,
}:
luau-lsp.overrideAttrs (oldAttrs: {
  version = "1.70.1";
  src = fetchFromGitHub {
    owner = "JohnnyMorganz";
    repo = "luau-lsp";
    rev = "0de6a18a0259de9596264e925c1bb4e8";
    fetchSubmodules = true;
    hash = "sha256-MB4wTEtaXlKEE/vOE8zRSbPenuvuoAu1v0T5rypRuuM=";
  };

  nativeBuildInputs = (oldAttrs.nativeBuildInputs or []) ++ [python3];
})
