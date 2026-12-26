{ 
  pkgs,
  ...
}: 
{ 
  programs.tack.enable = true;
  
  environment.systemPackages = with pkgs; [
    adwaita-icon-theme
    adw-gtk3
    openssl
    wget
    zip
    unzip
    btop
    xdg-utils
  ];
}