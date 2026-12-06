{ pkgs, ... }:

{
  # VIA keyboard configurator (Yunzii AL80)
  environment.systemPackages = [ pkgs.via ];

  # uaccess = only the logged-in seat user gets hidraw access (pkgs.via's own rule is world-writable 0666).
  # Must sort before 73-seat-late.rules, so not services.udev.extraRules (99-local.rules).
  services.udev.packages = [
    (pkgs.writeTextDir "lib/udev/rules.d/70-via.rules" ''
      KERNEL=="hidraw*", SUBSYSTEM=="hidraw", TAG+="uaccess"
    '')
  ];
}
