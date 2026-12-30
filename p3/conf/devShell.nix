{ pkgs, ... }: {
  packages = with pkgs; [
    curl
    git
    openssh
    kubectl
    vagrant
    libvirt
    qemu
    pkg-config
  ];
}
