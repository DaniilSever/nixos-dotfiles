{ config, pkgs, ... }:

{
	environment = {
		systemPackages = with pkgs; [
			# ------- sys_pkgs -------
			home-manager
			fastfetch
			direnv
			qt5.qtgraphicaleffects
			qt6.qtwayland
			nix-ld
			picom

			# ------- vpn_pkgs -------
			xray
			sing-box
			v2rayn

			# ------- dev_pkgs -------
			go

			python313
			python313Packages.pip

			javaPackages.compiler.temurin-bin.jre-21
			javaPackages.compiler.temurin-bin.jre-25

			android-tools


			# ------- general_pkgs -------
			git
			_7zz
			unrar
			docker
			btop
			micro
			wget
			wezterm
			# appimage-run
			bcompare
			scrcpy
			flameshot

			# ------- general_apps -------
			firefox
			chromium
			thunar
			qview
			onlyoffice-desktopeditors
			bitwarden-desktop
			llmfit
			lmstudio

			(writeShellScriptBin "honkers" ''
				export NIX_LD_LIBRARY_PATH=/run/current-system/sw/share/nix-ld/lib
				export NIX_LD=/run/current-system/sw/share/nix-ld/lib/ld.so
				exec /games/honkai-star-rail/honkers-railway-launcher "$@"
			'')
		];

		sessionVariables = {
			NIX_LD_LIBRARY_PATH = "/run/current-system/sw/share/nix-ld/lib";
			NIX_LD = "/run/current-system/sw/share/nix-ld/lib/ld.so";
			MOZ_ENABLE_WAYLAND = "1";
			NIXOS_OZONE_WL = "1";
			QT_STYLE_OVERRIDE = "Fusion";
			QT_QPA_PLATFORM = "xcb";
			XKB_DEFAULT_LAYOUT = "us, ru";
			XKB_DEFAULT_OPTIONS = "grp:win_space_toggle";
			XDG_DATA_DIRS = [
				"${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}"
				"${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}"
			];
		};
	};
}
