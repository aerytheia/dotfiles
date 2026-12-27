{ pkgs, lib, ... }: {
    imports = [
        ./hardware-configuration.nix
        ./disko.nix
        ../../imports/locale.nix
        ../../imports/system.nix
    ];

    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;

    networking = {
        hostName = "mazarine";
        useDHCP = false;

        bridges.br0.interfaces = [ "eno2" ];
        interfaces."br0".ipv4.addresses = [{
            address = "192.168.0.4";
            prefixLength = 24;
        }];

        defaultGateway = {
            address = "192.168.0.1";
            interface = "br0";
        };

        nameservers = [ 
            "192.168.0.1" 
            "8.8.8.8" 
        ];
    };

    services.openssh = {
        enable = true;
        settings.PasswordAuthentication = true;
    };    

    environment.systemPackages = with pkgs; [ git ];

    users.users.ethan = {
        isNormalUser = true;
        extraGroups = [
            "networkmanager"
            "wheel"
        ];
    };

    system.stateVersion = "27.05";
}