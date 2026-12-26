{ 
  ... 
}:
{
  flake.nixosModules.applications = { pkgs, ... }: {
    programs.brave.enable = true; 
    programs.xwayland.enable = true; 
    environment.systemPackages = with pkgs; [
      discord
      libreoffice
      qalculate-gtk
    ];
  };
}