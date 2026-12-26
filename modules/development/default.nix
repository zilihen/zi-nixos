{  
  ...
}: 
{ 
  flake.nixosModules.development = {pkgs, ...}: { 
    environment.systemPackages = with pkgs; [
      nixfmt
      jdk25
      python3
      gcc
      gdb
      devenv
    ];

    programs.nix-ld = {
      enable = true;

      libraries = with pkgs; [
        gcc
        gdb
      ];  
    };

    programs.vscode.enable = true;
  };
}