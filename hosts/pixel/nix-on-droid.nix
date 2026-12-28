{ config, lib, pkgs, ... }:

{
	environment.packages = with pkgs; [
		micro

	];

	environment.etcBackupExtension = ".bak";

	system.stateVersion = "24.05";

	nix.extraOptions = ''
		experimental-features = nix-command flakes
	'';

	# stylix = {
		# enable = true;
	# };

	time.timeZone = "Europe/Moscow";

	# home-manager.useGlobalPkgs = true;
	home-manager.config = {
		# home.username = "mono";
		# home.homeDirectory = "/data/data/com.termux.nix/files/home";
		home.stateVersion = "24.11";
		# home.sessionPath = [ "$HOME/config/scripts" ];

		imports = [
			# ../../modules/home/mono.nix
			../../modules/home/cli.nix
			# ../../modules/home/nix-tools.nix
			../../modules/home/fish.nix
			../../modules/home/micro.nix
			# ../../modules/home/stylix.nix
		];
	};
}
