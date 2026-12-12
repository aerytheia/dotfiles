{ pkgs, inputs, ... }: let 
    commit-mono-me = pkgs.stdenvNoCC.mkDerivation (finalAttrs: {
        pname = "commit-mono-me";
        version = "1.143";

        src = pkgs.fetchFromGitHub {
            owner = "eigilnikolajsen";
            repo = "commit-mono";
            rev = "v${finalAttrs.version}";
            hash = "sha256-FTN/kJgkCEeaPzbgKcXcR+mlUDO1/Rn7agD7oyWVeaM=";
        };

        installPhase = ''
            runHook preInstall

            mkdir -p $out/share/fonts/truetype/NerdFonts/JuliaMono
            
            mv *.ttf $out/share/fonts/truetype/NerdFonts/JuliaMono

            runHook postInstall
        '';
    });
in  {
    services.displayManager.ly.enable = true;

    # nix cache
    nix.settings = {
        substituters = ["https://hyprland.cachix.org"];
        trusted-public-keys = ["hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="];
    };

    programs.hyprland = {
        enable = true;
        package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
        portalPackage = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
    };

    services.gvfs.enable = true;
    security.polkit.enable = true;
    # maybe will get a different keyring
    services.gnome.gnome-keyring.enable = true;
    # probably need a portal too
    xdg.portal = {
        enable = true;
        extraPortals = with pkgs; [
            xdg-desktop-portal-gtk
        ];

        config.common = {
            default = [ "gtk" ];
            "org.freedesktop.impl.portal.Secret" = [
                "gnome-keyring"
            ];            
        };
    };


    # will configure in hjem later, just for now
    programs.dconf.enable = true;
    programs.dconf.profiles.user.databases = [{
        lockAll = false;
        settings = {
            "org/gnome/desktop/interface" = {
                gtk-theme = "Adwaita-dark";
                color-scheme = "prefer-dark";
            };
        };
    }];

    qt = {
        enable = true;
        style = "kvantum";
        platformTheme = "qt5ct";
    };

    environment.systemPackages = [
        pkgs.gnome-themes-extra
        pkgs.qt6Packages.qt6ct
        pkgs.qt6Packages.qtstyleplugin-kvantum

        pkgs.kdePackages.qtsvg
        pkgs.kdePackages.kio # needed since 25.11
        pkgs.kdePackages.kio-fuse #to mount remote filesystems via FUSE
        pkgs.kdePackages.kio-extras #extra protocols support (sftp, fish and more)
        
        pkgs.kdePackages.dolphin
    ];
    
    environment.etc."xdg/menus/applications.menu".source = "${pkgs.kdePackages.plasma-workspace}/etc/xdg/menus/plasma-applications.menu";    

    fonts.fontconfig.enable = true;
    fonts.packages = with pkgs; [
        nerd-fonts.symbols-only
        commit-mono
        
        inter
        noto-fonts
        noto-fonts-color-emoji
    ];

    

    # idk if i need this
    # programs.nix-ld = {
    #     enable = true;
    #     libraries = with pkgs; [
    #         alsa-lib
    #         zlib
    #         libgcc
    #     ];
    # };
}