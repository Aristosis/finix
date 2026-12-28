{
  pkgs,
  localPkgs,
  modules,
  ...
}:
{
  imports = with modules; [
    niri
  ];

  programs.niri.enable = true;

  environment.systemPackages =
    with pkgs;
    [
      banana-cursor
      cliphist
      fuzzel
      localPkgs.fuzzel-character-picker
      kitty
      mako
      swaybg
      waybar
      wl-clipboard
      xwayland-satellite
      satty
      kdePackages.polkit-kde-agent-1
      localPkgs.niri-ss-with-markup
    ];

  environment.etc."xdg/xdg-desktop-portal/niri-portals.conf".text = ''
    [preferred]
    default=gnome;gtk;
    org.freedesktop.impl.portal.FileChooser=gtk;
  '';

  xdg = {
    mime.enable = true;
    icons.enable = true;
    terminal-exec.enable = true;
    portal = {
      portals = with pkgs; [
        xdg-desktop-portal-gnome
        xdg-desktop-portal-gtk
      ];
    };
  };
}
