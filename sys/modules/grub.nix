{ pkgs, ... }:

{
  boot.loader.grub.extraInstallCommands = ''
    ${pkgs.python3}/bin/python3 <<'PY'
    import re
    from pathlib import Path

    cfg = Path("/boot/grub/grub.cfg")
    content = cfg.read_text()

    def rename(match):
        generation = match.group(1)
        profile = Path(
            f"/nix/var/nix/profiles/system-{generation}-link"
        )

        modules = profile / "kernel-modules/lib/modules"

        if not modules.is_dir():
            return match.group(0)

        kernels = sorted(p.name for p in modules.iterdir()
                         if p.is_dir())

        if not kernels:
            return match.group(0)

        return f'"NixOS {generation} {kernels[0]}"'

    content = re.sub(
        r'"NixOS - Configuration (\d+) \([^"\n]*\)"',
        rename,
        content
    )

    cfg.write_text(content)
    PY
  '';
}
