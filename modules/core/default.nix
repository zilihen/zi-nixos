{  
  ...
}: 
{ 
  flake.nixosModules.core = {...}: { 
    imports = [
      # All system imports
      ./system/_audio.nix
      ./system/_boot.nix
      ./system/_desktop.nix
      ./system/_env.nix
      ./system/_font.nix
      ./system/_hardware.nix
      ./system/_locale.nix
      ./system/_networking.nix
      ./system/_nix.nix
      ./system/_packages.nix
      ./system/_printing.nix 
      ./system/_security.nix
    ];
  };
}