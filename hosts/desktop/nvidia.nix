{ config, pkgs, ... }:

let
  driver = config.boot.kernelPackages.nvidiaPackages.stable;
  # Stops a full system freeze when VRAM fills up (NixOS/nixpkgs#602703). Drop it once the
  # driver includes the fix: the patch then stops applying and the build fails.
  dmaMappingFix = pkgs.fetchpatch {
    url = "https://github.com/NVIDIA/open-gpu-kernel-modules/commit/4e49e2a954817b8a76e1a9cc866f260ea0f93351.patch";
    hash = "sha256-5HeFfKCfeKMgEkTRVLTlBgV8tRmqcCgykJDeeyIU3xg=";
  };
in
{
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    modesetting.enable = true;
    open = true;
    package = driver // {
      open = driver.open.overrideAttrs (old: {
        patches = old.patches ++ [ dmaMappingFix ];
      });
    };
  };
}
