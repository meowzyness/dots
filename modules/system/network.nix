{ pkgs, ... }:
{
	services.tailscale.enable = true;
	networking.networkmanager.enable = true;
	systemd.network.wait-online.enable = false;
	# networking.enableIPv6 = true;
	# networking.networkmanager.dns = "none";
	services.resolved.enable = true;
	# networking.resolvconf.enable = true;
	boot.kernelModules = [ "tun" ];

	networking.firewall = {
		enable = true;
		allowedTCPPorts = [ 22 80 443 3000 ];
		trustedInterfaces = [ "tailscale0" "Mihomo" ];

		checkReversePath = false;
		extraReversePathFilterRules = ''
			iifname { "Mihomo" } accept comment "trusted interface"
		'';
	};

	nixpkgs.overlays = [
		(final: prev: {
			amnezia-vpn = prev.amnezia-vpn.overrideAttrs (oldAttrs: {
				preConfigure =
				(oldAttrs.preConfigure or "")
				+ ''
					export PROD_AGW_PUBLIC_KEY="$(printf '%s' "$PROD_AGW_PUBLIC_KEY" | sed 's/[\]n$//')"
					export DEV_AGW_PUBLIC_KEY="$(printf '%s' "$DEV_AGW_PUBLIC_KEY" | sed 's/[\]n$//')"
				'';
			});
		})
	];

    # networking.wg-quick.interfaces.amnezia = {
	# 	configFile = "/etc/wireguard/DE.conf";
	# 	type = "amneziawg";
    # };

    # systemd.services.amneziawg = {
    #     description = "AmneziaWG VPN";
    #     wantedBy = [ "multi-user.target" ];
    #     wants = [ "network-online.target" ];
    #     after = [ "network-online.target" ];

    #     # awg-quick needs amneziawg-go available for its userspace fallback.
    #     path = with pkgs; [
    #         amneziawg-go
    #         amneziawg-tools
    #         iproute2
    #         iptables
    #         openresolv
    #     ];

    #     serviceConfig = {
    #         Type = "oneshot";
    #         RemainAfterExit = true;
    #         ExecStart = "${pkgs.amneziawg-tools}/bin/awg-quick up /etc/wireguard/DE.conf";
    #         ExecStop = "${pkgs.amneziawg-tools}/bin/awg-quick down /etc/wireguard/DE.conf";
    #     };
    # };
}
