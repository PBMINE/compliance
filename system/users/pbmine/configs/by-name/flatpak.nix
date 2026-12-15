{
  services.flatpak = {
    uninstallUnmanaged = true;
    update.onActivation = true;
    packages = [
      "com.github.tchx84.Flatseal"
      "com.usebottles.bottles"
    ];
  };
}
