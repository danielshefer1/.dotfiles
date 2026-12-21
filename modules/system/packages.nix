{ pkgs, inputs, ... }:

{
  # Core System Packages
  environment.systemPackages = with pkgs; [
    neovim
    wget
    git
    direnv
    # System-wide so polkit picks up its policy (allow_gui keeps DISPLAY under pkexec)
    gparted
    # System-wide so gparted, which runs as root, finds ntfsresize
    ntfs3g
    impression
    mpvpaper
    mpv
    # mpvpaper plugin extracts the video's frame for the lock screen/greeter with it
    ffmpeg
    socat
    hyprpicker
    nix-search-tv
  ];
}
