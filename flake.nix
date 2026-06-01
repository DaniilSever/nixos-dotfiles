{
	description = "DS&SW system v.2";

	inputs = {
		nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
		disko.url = "github:nix-community/disko";
		disko.inputs.nixpkgs.follows = "nixpkgs";

		home-manager = {
			url = "github:nix-community/home-manager/release-26.05";
			inputs.nixpkgs.follows = "nixpkgs";	
		};
	};

	outputs = { nixpkgs, home-manager, disko, ... }@inputs:

	let
		system = "x86_64-linux";

		hostName = "nixos";
		userName = "denver";
	in
	{
		nixosConfigurations.${hostName} = nixpkgs.lib.nixosSystem {
				inherit system;

				modules = [ 
					disko.nixosModules.disko
					./disko.nix
					./sys/defaultCore.nix
				];
			};

		homeConfigurations.${userName} = home-manager.lib.homeManagerConfiguration {
			pkgs = nixpkgs.legacyPackages.${system};

			modules = [ ./home/hmCore.nix ];	
		};
	};
}
