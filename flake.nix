{
    inputs = {
        nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
        
        disko.url = "github:nix-community/disko/latest";
        disko.inputs.nixpkgs.follows = "nixpkgs";

        hyprland.url = "github:hyprwm/Hyprland";
        nix-flatpak.url = "github:gmodena/nix-flatpak";
        hjem.url = "github:feel-co/hjem";
        spicetify-nix.url = "github:Gerg-L/spicetify-nix";
        matugen.url = "github:InioX/Matugen";

    };

    outputs = { self, nixpkgs, ... }@inputs: let 
        sharedModules = [
            inputs.disko.nixosModules.disko
            inputs.hjem.nixosModules.default
            inputs.nix-flatpak.nixosModules.nix-flatpak
        ];

        desktopModules = sharedModules ++ [
            inputs.spicetify-nix.nixosModules.spicetify
        ];

        serverModules = sharedModules;
    in {
        nixosConfigurations.lobster = nixpkgs.lib.nixosSystem {
            specialArgs = { inherit inputs; };
            modules = desktopModules ++ [ ./hosts/lobster/configuration.nix ];
        };

        nixosConfigurations.prawn = nixpkgs.lib.nixosSystem {
            specialArgs = { inherit inputs; };
            modules = desktopModules ++ [ ./hosts/prawn/configuration.nix ];
        };

        nixosConfigurations.mazarine = nixpkgs.lib.nixosSystem {
            specialArgs = { inherit inputs; };
            modules = serverModules ++ [ ./hosts/mazarine/configuration.nix ];
        };
    };
}
