{ 
  pkgs,
  ...
}: 
{ 
  services.upower.enable = true;
  services.displayManager.ly.enable = true;
  xdg.portal = {
    enable = true;
    config.common.default = ["gtk"];
    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
    ];
    config.common = {
      default = [ "gtk" ];
      "org.freedesktop.impl.portal.FileChooser" = [ "luciole" "gtk" ];
    };
    configPackages = [ ];
  };
}
