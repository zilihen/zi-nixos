{ 
  ...
}: 
{ 
  flake.nixosModules.zilihen-config = {pkgs, ...}: { 
    imports = [ 
      # Hardware configuration, unique to each system
      /etc/nixos/hardware-configuration.nix
    ];

    # In case I am on my laptop. 
    services.logind.settings.Login = {
      HandleLidSwitch = "suspend";
      HandleLidSwitchExternalPower = "lock";
      HandleLidSwitchDocked = "ignore";
      HandlePowerKey = "suspend";
      HandlePowerKeyLongPress = "poweroff";
    };

    # enables flakes and nix-command
    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];

    # host-specific packages
    environment.systemPackages = with pkgs; [ 
      luciole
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
    
    programs.vscode.enable = true;
    services.flatpak.enable = true;
    services.openssh.enable = true;
    services.netbird.enable = true; 

    nixpkgs.config.allowUnfree = true;
  };
}
