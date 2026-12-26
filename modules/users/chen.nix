{
  inputs, 
  ...
}: 

let
  configs = {
    umbriel = "umbriel";
    foot = "foot";
    fish = "fish";
    noctalia = "noctalia";
    "starship.toml" = "starship.toml";
  };
in

{ 
  flake.nixosModules.chen = {...}: { 
    imports = [ 
      inputs.hjem.nixosModules.default;
    ];

    users.users.chen = { 
      isNormalUser = true; 
      extraGroups = [
        "networkmanager"
        "wheel"
        "video"
        "libvirtd"
        "docker"
      ];
    };

    hjem.users.chen = {
      user = "chen";
      directory = "/home/chen";
      xdg.config.files = builtins.mapAttrs (name: subpath: {
        source = "../../dots/${subpath}";
        clobber = true;
      }) configs;
    };
  };
}