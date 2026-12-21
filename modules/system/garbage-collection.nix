{ ... }:

{
  # Weekly cleanup of old generations and unreferenced store paths
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };
}
