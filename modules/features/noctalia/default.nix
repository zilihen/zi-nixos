{ 
  inputs,
  ...
}: 
{ 
  flake.nixosModules.noctalia = {pkgs, ...} : { 
    # imports = [ inputs.luciole.nixosModules.default ];
    # programs.luciole.enable = true;
    programs.umbriel.enable = true; 
    services.gvfs.enable = true;
    programs.noctalia = { 
      enable = true; 
      recommendedServices.enable = true;
    };
  };
}