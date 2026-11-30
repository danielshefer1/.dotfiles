# The LocalSend Plus plugin's helper, built from the sources it ships instead of its `cargo install` script.
pkgs:

pkgs.rustPlatform.buildRustPackage {
  pname = "localsend-controller";
  # shortcut: pinned to the plugin's 1.5.0 commit; the plugin rejects a controller older than its bundled
  # Cargo.toml, so bump rev, version and both hashes when the panel says the controller is outdated.
  version = "2.5.0";

  src = pkgs.fetchFromGitHub {
    owner = "noctalia-dev";
    repo = "community-plugins";
    rev = "3411d6a2ec4a84852d4a40e20089d1e9aa315940";
    hash = "sha256-CE59N8y/D7htB+uZM5P9iCzftc0QaILuru2b72CzCmc=";
  };
  sourceRoot = "source/localsend-plus/controller";

  cargoHash = "sha256-okxl42B2JcBX1LRAcqRKdD5NYucs3ls4ap8rRqVKSNM=";
  # The tests start LocalSend daemons on the network, which the sandbox has none of
  doCheck = false;
}
