{ 
  inputs,
  ...
}: 
{ 
  flake.nixosModules.noctalia = {pkgs, ...} : { 
    imports = [ inputs.luciole.nixosModules.default ];
    programs.noctalia = { 
      enable = true; 
      recommendedServices.enable = true;
    };
    programs.umbriel.enable = true; 
    programs.luciole.enable = true;
    services.gvfs.enable = true;
  };
}