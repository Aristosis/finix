{
  pkgs,
  localPkgs,
  modules,
  ...
}:
{
  imports = with modules; [
    mango
  ];
  programs.mango.enable = true;

  environment.systemPackages =
    with pkgs;
    with localPkgs;
    [
      banana-cursor
      cliphist
      fuzzel
      fuzzel-character-picker
      kitty
      mako
      swaybg
      waybar
      wl-clipboard
      grim
      slurp
      satty
    ];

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
