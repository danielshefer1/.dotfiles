{ pkgs, lib, ... }:

let
  # PyGObject + GTK 4 for apps that use system python3 (e.g. ViceLauncher AppImage).
  # The GTK paths are baked into the wrapper so it works from any shell or launcher.
  python = pkgs.python3.buildEnv.override {
    extraLibs = [ pkgs.python3Packages.pygobject3 ];
    makeWrapperArgs = [
      "--prefix" "GI_TYPELIB_PATH" ":"
      (lib.makeSearchPathOutput "out" "lib/girepository-1.0" (with pkgs; [
        gtk4 gdk-pixbuf pango graphene harfbuzz gobject-introspection glib
      ]))
      # GTK aborts when it opens a file dialog without its GSettings schemas
      "--prefix" "GSETTINGS_SCHEMA_DIR" ":" (pkgs.glib.getSchemaPath pkgs.gtk4)
    ];
  };
in
{
  home.packages = with pkgs; [
    docker-compose
    postgresql_16
    railway
    github-cli
    cloudflared
    python
    libqalculate
    nodejs_latest
    pipx
    cargo
    rustc
    rustfmt
    gcc
    uv
  ];
}
