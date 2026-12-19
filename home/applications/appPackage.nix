{ config, pkgs, ... }:

{
	nixpkgs.config.allowUnfree = true;

	home.packages = with pkgs; [
		dbeaver-bin
		obsidian
		vscode
		zed-editor
		vlc
		telegram-desktop
		vesktop
		discord
		spotify
		qbittorrent
		distrobox
	];

	imports = [
		./lib/git.nix
	];
}
