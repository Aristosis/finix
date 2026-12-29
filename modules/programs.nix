{ pkgs, localPkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    localPkgs.fzf-wrapped
    ripgrep
    fd
    zoxide
    btop
    direnv
    nix-direnv
    p7zip
    gnutar
    curl

    # nix cli
    nix-diff
    nix-tree

    obs-studio
    firefox
    obsidian
    mpv
    vesktop
    heroic
    prismlauncher
  ];
}
