{
  inputs, 
  self, 
  ...
}: 
{ 
  flake.nixosConfigurations.zilihen = inputs.nixpkgs.lib.nixosSystem {
      system = "x86_64-linux"; 

      modules = with self.nixosModules; [
        core
        zilihen-config
        noctalia
        chen
        gaming
        # development
        docker
        shell
        applications
      ];
    };
}