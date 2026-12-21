{ pkgs, ... }:

{
  programs.appimage = {
    enable = true;
    binfmt = true; # run .AppImage files directly
    package = pkgs.appimage-run.override {
      buildFHSEnv =
        args:
        pkgs.buildFHSEnv (
          args
          // {
            # Proton's wine needs the 32-bit loader (ViceLauncher ports), but not 32-bit builds of every library
            multiArch = true;
            targetPkgs = p: args.targetPkgs p ++ args.multiPkgs p;
            multiPkgs = _: [ ];
            # The global prefix from modules/home/wine.nix would be taken over by an app's own Proton
            profile = (args.profile or "") + ''
              unset WINEPREFIX WINEARCH
            '';
          }
        );
    };
  };
}
