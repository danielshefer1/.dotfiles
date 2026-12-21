{ pkgs, ... }:

{
  home.packages = with pkgs; [
    steam-run
    lutris
    protontricks
    # GTA VI PC ports run by ViceLauncher call these from their own Linux scripts
    umu-launcher
    winetricks
    cabextract
    prismlauncher
  ];
}
