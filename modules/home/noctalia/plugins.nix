{ ... }:

{
  programs.noctalia.settings = {
    plugins.enabled = [
      "avivbintangaringga/nix-monitor"
      "oldirtty/color_picker"
      "noctalia/mpvpaper"
      "luochen1990/niri-ribbon"
      "samuelskovbakke/calculator-plus"
      "radimous/prismlauncher-instances"
      "dmopp/nixos-updates"
      "0rgl/localsend-plus"
      "noctalia/bitwarden"
    ];

    plugin_settings."avivbintangaringga/nix-monitor".update_command =
      "nix flake update --flake /home/daniels/.dotfiles/ && nix-git-rebuild";

    plugin_settings."dmopp/nixos-updates" = {
      flake_dir = "/home/daniels/.dotfiles";
      update_command = "nix flake update --flake /home/daniels/.dotfiles/ && nix-git-rebuild";
      check_flatpak = false;
    };
  };
}
