{
  # Enable PAM for swaylock to work (Will be removed soon)
  security.pam.services.swaylock = { };

  # For keyring
  security.pam.services.sddm-autologin.enableGnomeKeyring = true;

  # Use TPM 2.0
  security.tpm2 = {
    enable = true;
    pkcs11.enable = true;
    tctiEnvironment.enable = true;
  };
}
