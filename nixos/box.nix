{
  stdenv,
  qemu-utils,
  psmisc,
  image,
  createBox,
}:

stdenv.mkDerivation {
  name = "nixos-vagrant-box";
  nativeBuildInputs = [
    qemu-utils
    psmisc
  ];
  # we dont have other phases such as configure or unpack
  phases = [ "installPhase" ];

  installPhase = ''
    mkdir -p "$out"
    cp "${image}/${image.passthru.filePath}" disk.qcow2
    bash "${createBox}" disk.qcow2 "$out/nixos.box"
  '';
}
