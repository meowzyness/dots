{ inputs, pkgs, ... }:
{
	home.packages = with pkgs;
	[
		# GUI
		ayugram-desktop
		# yandex-music
		godot
		obsidian
		amnezia-vpn
		clash-verge-rev
	];

	programs.mpv = {
		enable = true;
		scripts = [ pkgs.mpvScripts.mpris ];
	};

	programs.vscode.enable = true;

	imports = [ inputs.nixcord.homeModules.nixcord ];

	programs.nixcord = {
		enable = true;
		discord.vencord.enable = true;
		config.plugins.hideMedia.enable = true;
	};
}
