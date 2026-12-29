{
  # Enable PAM for swaylock to work (Will be removed soon)
  security.pam.services.swaylock = { };

  # Use TPM 2.0
  security.tpm2 = {
    enable = true;
    pkcs11.enable = true;
    tctiEnvironment.enable = true;
  };
}
