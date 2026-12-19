{ config, pkgs, ... }:

{
	home = {
		username = "denver";
		homeDirectory = "/home/denver";
		stateVersion = "26.11";
	};

	imports = [
		# ----- System Components -----
    # ./hyprland/hypr.nix
    # ./hyprland/waybar.nix
		# ./gnome/dconf.nix
		# ./gnome/dconfThemes.nix
    ./hyprland/shell.nix
    ./shell/wezterm.nix
		# ./hyprland/wlogout.nix
		# ./awesome/init.nix

		# ----- Applications -----
		./applications/appPackage.nix
	];
}
