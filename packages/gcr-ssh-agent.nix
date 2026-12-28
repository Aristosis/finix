{
  writeShellApplication,
  gcr_4,
  openssh,
  coreutils,
}:
writeShellApplication {
  name = "gcr-ssh-agent";
  runtimeInputs = [
    openssh
    coreutils
  ];
  text = ''
    dir="''${XDG_RUNTIME_DIR:-/run/user/$(id -u)}/gcr"
    mkdir -p "$dir"
    exec ${gcr_4.out}/libexec/gcr-ssh-agent --base-dir "$dir"
  '';
}
