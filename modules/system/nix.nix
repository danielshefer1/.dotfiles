{ inputs, ... }:

{
  # Nix & Package Management Settings
  nixpkgs.config.allowUnfree = true;
  # gtk2 is marked broken ahead of removal before NixOS 27.05; lutris and onlyoffice-desktopeditors still need it
  nixpkgs.config.problems.handlers."gtk+".broken = "warn";
  nixpkgs.overlays = [
    inputs.nix-vscode-extensions.overlays.default
    # Exposes pkgs.nur.repos.<owner>.<pkg>
    inputs.nur.overlays.default
  ];
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # Authenticated GitHub API for flake updates (5000/hr instead of 60/hr per IP).
  # Reuses the noctalia nixos-updates token so the secret never enters the Nix store; a missing file is ignored.
  nix.extraOptions = "!include /etc/nix/access-tokens.conf";
  system.activationScripts.nixGithubToken.text = ''
    tok=/home/daniels/.config/noctalia-nixos-updates/github-token
    if [ -r "$tok" ]; then
      # wheel-readable so `nix flake update` run as the user picks it up too
      install -m640 -g wheel /dev/stdin /etc/nix/access-tokens.conf <<< "access-tokens = github.com=$(tr -d '[:space:]' < "$tok")"
    fi
  '';
}
