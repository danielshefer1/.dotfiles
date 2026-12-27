# The LocalSend Plus plugin's helper, built from the sources it ships instead of its `cargo install` script.
pkgs:

pkgs.rustPlatform.buildRustPackage {
  pname = "localsend-controller";
  # shortcut: pinned to the plugin's 1.5.1 commit; the plugin rejects a controller older than its bundled
  # Cargo.toml, so bump rev, version and both hashes when the panel says the controller is outdated.
  version = "2.5.1";

  src = pkgs.fetchFromGitHub {
    owner = "noctalia-dev";
    repo = "community-plugins";
    rev = "ab38e710f66bc67ff408ed5dfb52e07ee26bc397";
    hash = "sha256-wk5izqNrpsPvcmkKe0KmEIBT+p7gA7McPVLeu7eLCxg=";
  };
  sourceRoot = "source/localsend-plus/controller";

  cargoHash = "sha256-hLrfw03A13WFExJg7XS4hhg+YT8hzGh1+LlT1U8NOiA=";
  # The tests start LocalSend daemons on the network, which the sandbox has none of
  doCheck = false;
}
