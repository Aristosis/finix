{
  satty,
  niri,
  wl-clipboard,
  libnotify,
  writeShellApplication,
  getExe'
}:
writeShellApplication {
  name = "niri-ss-with-markup";
  runtimeInputs = [
    satty
    niri
    wl-clipboard
    libnotify
  ];
  text =
  let
    niriExe = getExe' niri "niri" ;
    sattyExe = getExe' satty "satty" ;
    copyExe = getExe' wl-clipboard "wl-copy";
    pasteExe = getExe' wl-clipboard "wl-paste";
  in
  # sob theres no way to disable copying screenshots to clipboard in niri
  ''
    case "''${1:-}" in
      region)
        ${niriExe} msg action screenshot
        ${pasteExe} | ${sattyExe} --filename='-' --output-filename='-' --copy-command='${copyExe}'
        ;;
      screen)
        ${niriExe} msg action screenshot-screen
        ${pasteExe} | ${sattyExe} --filename='-' --output-filename='-' --copy-command='${copyExe}'
        ;;
      *)
        echo "usage: niri-ss-with-markup {region|screen}" >&2
        exit 1
        ;;
    esac
  '';
}
