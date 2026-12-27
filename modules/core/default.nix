{  
  ...
}: 
{ 
  flake.nixosModules.core = {...}: { 
    imports = [
      # If importing hardware-configuration.nix directly from this repo. Copy content to a file named _hardware-configuration.nix, then uncomment below
      # ./system/_hardware-configuration.nix
      
      # All system imports
      ./system/_audio.nix
      ./system/_boot.nix
      ./system/_desktop.nix
      ./system/_env.nix
      ./system/_font.nix
      ./system/_hardware.nix
      ./system/_locale.nix
      ./system/_networking.nix
      ./system/_nh.nix
      ./system/_packages.nix
      ./system/_printing.nix 
      ./system/_security.nix
    ];
  };
}
