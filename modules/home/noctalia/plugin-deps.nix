{ pkgs, ... }:

{
  # Programs the plugins enabled in plugins.nix call
  home.packages = with pkgs; [
    bitwarden-cli # noctalia/bitwarden
    (import ./pkgs/localsend-controller.nix pkgs) # 0rgl/localsend-plus
    zenity # 0rgl/localsend-plus file pickers
    wl-clipboard # 0rgl/localsend-plus clipboard sends
    slurp # noctalia/screen_recorder region picker
  ];
}
