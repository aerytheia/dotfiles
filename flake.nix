{
    inputs = {
        nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

        hyprland.url = "github:hyprwm/Hyprland";
        nix-flatpak.url = "github:gmodena/nix-flatpak";
        hjem.url = "github:feel-co/hjem";
        spicetify-nix.url = "github:Gerg-L/spicetify-nix";
        matugen.url = "github:InioX/Matugen";
    };

    outputs = { self, nixpkgs, ... }@inputs: let 
        sharedModules = [
            inputs.hjem.nixosModules.default
            inputs.nix-flatpak.nixosModules.nix-flatpak
            inputs.spicetify-nix.nixosModules.spicetify
        ];
    in {
        nixosConfigurations.lobster = nixpkgs.lib.nixosSystem {
            specialArgs = { inherit inputs; };
            modules = sharedModules ++ [ ./hosts/lobster/configuration.nix ];
        };

        nixosConfigurations.prawn = nixpkgs.lib.nixosSystem {
            specialArgs = { inherit inputs; };
            modules = sharedModules ++ [ ./hosts/prawn/configuration.nix ];
        };
    };
}
