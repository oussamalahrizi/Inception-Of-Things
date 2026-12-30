{ pkgs, config, ... }:
{
  packages = with pkgs; [
    curl
    git
    openssh
    kubectl
    vagrant
    qemu
  ];

  # very important for qemu files to evaluate on aarch64 machines
  env = {
    QEMU_DIR = "${pkgs.qemu}/share/qemu";
    VAGRANT_HOME = "${config.env.DEVENV_STATE}/.vagrant.d";
  };

}
