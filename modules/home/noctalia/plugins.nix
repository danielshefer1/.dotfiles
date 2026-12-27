{ ... }:

{
  programs.noctalia.settings = {
    plugins.enabled = [
      "oldirtty/color_picker"
      "noctalia/mpvpaper"
      "luochen1990/niri-ribbon"
      "samuelskovbakke/calculator-plus"
      "radimous/prismlauncher-instances"
      "dmopp/nixos-updates"
      "0rgl/localsend-plus"
      "noctalia/bitwarden"
      "noctalia/screen_recorder"
      "noctalia/translator"
    ];

    plugin_settings."dmopp/nixos-updates" = {
      flake_dir = "/home/daniels/.dotfiles";
      update_command = "nix flake update --flake /home/daniels/.dotfiles/ && nix-git-rebuild";
      check_flatpak = false;
      # Path only: the token is a secret and must stay out of the Nix store (create it per the plugin README)
      github_token_file = "~/.config/noctalia-nixos-updates/github-token";
    };
  };
}
