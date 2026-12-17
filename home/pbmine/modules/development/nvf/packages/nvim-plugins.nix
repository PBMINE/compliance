{
  vimUtils,
  fetchFromGitHub,
}:
{
  matugen-nvim = vimUtils.buildVimPlugin {
    pname = "matugen.nvim";
    version = "main";
    src = fetchFromGitHub {
      owner = "PBMINE";
      repo = "matugen.nvim";
      rev = "main";
      hash = "sha256-fmjZbQvGTLYVHQioitBTFXY7uugwyrbXdKWYgnOObHY=";
    };
  };

  rojo-nvim = vimUtils.buildVimPlugin {
    pname = "rojo.nvim";
    version = "main";
    src = fetchFromGitHub {
      owner = "ShouxTech";
      repo = "rojo.nvim";
      rev = "main";
      hash = "sha256-gg/i2pTkSgK9B6lqSu3iumKF6ETRfJLS1rF9IkSSndI=";
    };
  };
}
