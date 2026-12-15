{
	description = "DS&SW system v.2.21";

	inputs = {
		nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
		nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";

		disko.url = "github:nix-community/disko";
		disko.inputs.nixpkgs.follows = "nixpkgs";

		zapret= {
		  url = "github:kartavkun/zapret-discord-youtube";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		nix-gaming.url = "github:fufexan/nix-gaming";
		fjordlauncher.url = "github:hero-persson/FjordLauncherUnlocked";

		home-manager = {
			url = "github:nix-community/home-manager/release-26.11";
			inputs.nixpkgs.follows = "nixpkgs";
		};
	};

	outputs = { nixpkgs, nix-cachyos-kernel, home-manager, disko, nix-gaming, fjordlauncher, zapret, ... }@inputs:

	let
		system = "x86_64-linux";

		hostName = "nixos";
		userName = "denver";
	in
	{
		nixosConfigurations.${hostName} = nixpkgs.lib.nixosSystem {
				inherit system;
				specialArgs = { inherit inputs; };
				modules = [
  				(
  				  { pkgs, ...}:
  					{
  					  nixpkgs.overlays = [ nix-cachyos-kernel.overlays.pinned ];
  						environment.systemPackages = [ fjordlauncher.packages.${pkgs.system}.fjordlauncher ];
  					}
  				)
          nix-cachyos-kernel.nixosModules.cachyos-eac
          nix-cachyos-kernel.nixosModules.epic-eac
					disko.nixosModules.disko
					./disko.nix
					./sys/defaultCore.nix
					zapret.nixosModules.withTestTools
				];
			};

		homeConfigurations.${userName} = home-manager.lib.homeManagerConfiguration {
			pkgs = nixpkgs.legacyPackages.${system};

			modules = [ ./home/hmCore.nix ];
		};
	};
}
