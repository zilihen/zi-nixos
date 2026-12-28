{
  ... 
}:
{
  flake.nixosModules.shell = { pkgs, ... }: {
    programs.fish.enable = true;
    programs.foot.enable = true;
    programs.starship.enable = true;
  };
}
