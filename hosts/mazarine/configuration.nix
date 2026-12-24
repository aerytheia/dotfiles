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

    virtualisation.incus.enable = true;

    environment.systemPackages = with pkgs; [ git ];

    users.users.ethan = {
        isNormalUser = true;
        extraGroups = [
            "networkmanager"
            "wheel"
            "incus-admin"
        ];
        initialPassword = "changeME";
    };

    networking.hostName = "mazarine";
    system.stateVersion = "27.05";
}