{ ... }:

{
  programs.appimage = {
    enable = true;
    binfmt = true; # run .AppImage files directly
  };
}
