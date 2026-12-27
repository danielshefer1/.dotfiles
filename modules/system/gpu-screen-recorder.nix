{ ... }:
{
  # Used by the noctalia/screen_recorder plugin; the setcap wrapper lets it record without a password prompt
  programs.gpu-screen-recorder.enable = true;
}
