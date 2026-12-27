{ 
  pkgs,
  ...
}: 
{ 
  programs.tack.enable = true;
  
  environment.systemPackages = with pkgs; [
    adwaita-icon-theme
    adw-gtk3
    just
    openssl
    wget
    zip
    unzip
    btop
    xdg-utils
  ];
}