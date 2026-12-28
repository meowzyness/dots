{ pkgs, ... }:
{
	home.packages = with pkgs;
	[
		# UTILITY
		wl-clipboard
		wf-recorder
		hyprpicker
		wvkbd
	];
}
