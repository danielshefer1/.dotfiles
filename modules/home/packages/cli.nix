{ pkgs, ... }:

{
  home.packages = with pkgs; [
    ripgrep
    btop
    unzip
    gzip
    zip
    jq
    fd
    fzf
    fastfetch
    nixos-facter
    graphify
    iw
    pciutils
    ethtool
    gtk4
    ntfs3g
  ];
}
