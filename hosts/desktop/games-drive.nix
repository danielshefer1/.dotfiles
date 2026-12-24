{ ... }:

{
  # Samsung SSD's games partition. Kept at the path udisks gave it, which ViceLauncher has
  # saved; nofail so boot goes on without it.
  fileSystems."/run/media/daniels/6268d6d0-a5a8-4b32-8a9e-1fa750b0b9d4" = {
    device = "/dev/disk/by-uuid/6268d6d0-a5a8-4b32-8a9e-1fa750b0b9d4";
    fsType = "btrfs";
    options = [
      "nofail"
      "nosuid"
      "nodev"
    ];
  };
}
