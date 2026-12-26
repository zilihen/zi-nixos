{ 
  ... 
}:

{
  flake.nixosModules.gaming = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      prismlauncher
      heroic
      protonplus
    ];

    programs.steam = {
      enable = true;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = false;
      gamescopeSession.enable = true;

      extraPackages = with pkgs; [
        adwaita-icon-theme
      ];

      extraCompatPackages = with pkgs; [
        proton-ge-bin
        dwproton-bin
      ];
    };
  };
}