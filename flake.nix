{
	description = "DS&SW system v.2.21";

	inputs = {
		nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
		nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";
		disko.url = "github:nix-community/disko";
		disko.inputs.nixpkgs.follows = "nixpkgs";

		nix-gaming.url = "github:fufexan/nix-gaming";

		home-manager = {
			url = "github:nix-community/home-manager/release-26.05";
			inputs.nixpkgs.follows = "nixpkgs";
		};
	};

	outputs = { nixpkgs, nix-cachyos-kernel, home-manager, disko, ... }@inputs:

	let
		system = "x86_64-linux";

		hostName = "nixos";
		userName = "denver";
	in
	{
		nixosConfigurations.${hostName} = nixpkgs.lib.nixosSystem {
				inherit system;
				modules = [
					({pkgs, ...}: {nixpkgs.overlays = [ nix-cachyos-kernel.overlays.pinned ];})
					disko.nixosModules.disko
					./disko.nix
					./sys/defaultCore.nix
					nix-gaming.nixosModules.pipewireLowLatency
          nix-gaming.nixosModules.platformOptimizations
				];
			};

		homeConfigurations.${userName} = home-manager.lib.homeManagerConfiguration {
			pkgs = nixpkgs.legacyPackages.${system};

			modules = [ ./home/hmCore.nix ];
		};
	};
}
