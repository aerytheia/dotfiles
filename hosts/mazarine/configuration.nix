{ pkgs, lib, ... }: {
    imports = [
        ./hardware-configuration.nix
        ./disko.nix
        ../../imports/locale.nix
        ../../imports/networking.nix
        ../../imports/system.nix
    ];

    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;

    networking = {
        bridges.br0.interfaces = [ "eno2" ]; # Adjust interface accordingly
        
        # Get bridge-ip with DHCP
        useDHCP = false;
        interfaces."br0".useDHCP = true;

        # Set bridge-ip static
        interfaces."br0".ipv4.addresses = [{
            address = "192.168.0.4";
            prefixLength = 24;
        }];
        defaultGateway = "192.168.0.1";
        nameservers = [ "192.168.0.1" "8.8.8.8" ];
    };


    containers.caddy = {
        privateNetwork = true;
        hostBridge = "br0";
        localAddress = "192.168.0.49/24";
        config = { config, pkgs, ... }: {
            services.caddy = {
                enable = true;
                virtualHosts."localhost".extraConfig = ''
                    tls internal
                    respond "Hello, world!"
                '';           
            };


            networking.defaultGateway = "192.168.0.1";
            networking.nameservers = [ "192.168.0.1" ];

            system.stateVersion = "27.05";            
        };
    };

    environment.systemPackages = with pkgs; [ git ];

    users.users.ethan = {
        isNormalUser = true;
        extraGroups = [
            "networkmanager"
            "wheel"
        ];
        initialPassword = "changeME";
    };

    networking.hostName = "mazarine";
    system.stateVersion = "27.05";
}