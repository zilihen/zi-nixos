{ 
  ...
}: 
{ 
  flake.nixosModules.zilihen-config = {pkgs, ...}: { 
    imports = [ 
      # Hardware configuration, unique to each system
      /etc/nixos/hardware-configuration.nix
    ];

    # host-specific packages
    environment.systemPackages = with pkgs; [ 

    ];

    networking.hostName = "zilihen";
    system.stateVersion = "26.11";

    # host specifc program
    programs.git = {
      enable = true;
      config = [
        {
          user.name = "zi";
          user.email = "hidden";
        }
      ];  
    };

    services.flatpak.enable = true;
    services.openssh.enable = true;

    nixpkgs.config.allowUnfree = true;
  };
}