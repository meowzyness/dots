{ pkgs, lib, ... }:
{
	programs.vscode = {
		enable = true;
		profiles.default.userSettings = {
			"asm-code-lens.assembler" = "nasm (x86)";

			"files.associations" = {
				"*.{asm,inc,s,nasm,yasm,-----------------------------------------}" = "asm-x86-nasm";
			};

			"workbench.editorAssociations" = {
				"{hexdiff}:/**/*.*" = "hexEditor.hexedit";
				"{git,gitlens,chat-editing-snapshot-text-model,copilot,git-graph,git-graph-3}:/**/*.qrc" = "default";
				"*.qrc" = "qt-core.qrcEditor";
			};

			"keyboard.dispatch" = "keyCode";
			"workbench.startupEditor" = "none";
			"workbench.browser.showInTitleBar" = false;
			"chat.tips.enabled" = false;
			"chat.titleBar.openInAgentsWindow.enabled" = false;
			"chat.titleBar.signIn.enabled" = false;
			"chat.agentHost.codexAgent.enabled" = true;
			"chat.editor.codex.preferAgentHost" = true;
			"workbench.navigationControl.enabled" = false;
			"workbench.sideBar.location" = "right";
			"telemetry.feedback.enabled" = false;
			"telemetry.telemetryLevel" = "off";
			"telemetry.editStats.enabled" = false;
			"update.mode" = "none";
			"update.showPostInstallInfo" = true;
			"editor.minimap.enabled" = false;
			"editor.insertSpaces" = false;
			"editor.detectIndentation" = false;
			"editor.renderWhitespace" = "trailing";
			"workbench.layoutControl.enabled" = false;


			"terminal.integrated.fontSize" = lib.mkForce 14;

			"[nix]" = {
				"editor.tabSize" = 4;
					"editor.insertSpaces" = false;
			};
			"nix.enableLanguageServer" = true;
			"nix.serverPath" = "${pkgs.nixd}/bin/nixd";
#			"nix.serverSettings" = {
#				nixd = {
#					formatting.command = [ "nixfmt" ];
#
#					options.nixos.expr =
#						''(builtins.getFlake "/path/to/your/flake").nixosConfigurations.HOST.options'';
#				};
#			};
		};
	};
}
