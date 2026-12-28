{ ... }:
{
	profiles.default.programs.vscode = {
		enable = true;
		userSettings = {
			"asm-code-lens.assembler" = "nasm (x86)";

			"files.associations" = {
				"*.{asm,inc,s,nasm,yasm,-----------------------------------------}" = "asm-x86-nasm";
			};

			"workbench.editorAssociations" = {
				"{hexdiff}:/**/*.*" = "hexEditor.hexedit";
				"{git,gitlens,chat-editing-snapshot-text-model,copilot,git-graph,git-graph-3}:/**/*.qrc" = "default";
				"*.qrc" = "qt-core.qrcEditor";
			};

			"workbench.startupEditor" = "none";
			"workbench.browser.showInTitleBar" = false;
			"chat.titleBar.openInAgentsWindow.enabled" = false;
			"chat.titleBar.signIn.enabled" = false;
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
		};
	};
}
