{ config, pkgs, ... }:

let
  bootPath =
    if config.boot.loader.systemd-boot.xbootldrMountPoint != null
    then config.boot.loader.systemd-boot.xbootldrMountPoint
    else config.boot.loader.efi.efiSysMountPoint;
in
{
  boot.loader.systemd-boot.extraInstallCommands = ''
    ${pkgs.python3}/bin/python3 <<'PY'
    import re
    from pathlib import Path

    entries = Path("${bootPath}/loader/entries")

    for entry in entries.glob("nixos*.conf"):
        content = entry.read_text()

        generation = re.search(
            r"^version\s+Generation\s+(\d+)",
            content, re.M
        )

        init = re.search(
            r"\binit=(/nix/store/\S+)/init\b",
            content
        )

        if not generation or not init:
            continue

        modules = Path(init.group(1)) / "kernel-modules/lib/modules"

        if not modules.is_dir():
            continue

        kernels = sorted(p.name for p in modules.iterdir()
                         if p.is_dir())

        if not kernels:
            continue

        title = f"title NixOS {generation.group(1)} {kernels[0]}"

        content = re.sub(
            r"^title\s+.*$",
            title,
            content,
            flags=re.M
        )

        entry.write_text(content)
    PY
  '';
}
