{ inputs, lib, ... }:
{
  # fix nix version here
  system.stateVersion = "26.11";

  # enable ssh
  services.openssh.enable = true;
  # dont symlink fstab to nix store
  environment.etc.fstab.mode = "0644";
  # some hack fix see https://github.com/nixos-contrib/nixos-boxes/blob/main/configuration.nix
  # its still an open issue with openssh 10
  # this is related to how bash sets the title of the window its running in,
  # when usually using bash in a terminal gui, but for some reason vagrant uses login bash as well
  # so it takes the last output by bash that was meant for the window manager. 
  # and parses as part of ssh keys to generate new secure pairs.
  # I HATE ANYONE WHO DOESNT USE HEADLESS WHEN IT COMES TO USING SOFTWARE UNDER THE HOOD
  # HASHIMOTO: LEMME AUTOMATE STUFF THAT PRESSES BUTTONS FOR YOU, instead of fking using headless backends
  # PACKER WAS A MISTAKE AS WELL
  programs.bash.logout = lib.mkDefault "";
  
  # create vagrant user and add to wheel group
  users.users."vagrant" = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    openssh.authorizedKeys.keyFiles = [
      "${inputs.vagrant-keys}/keys/vagrant.pub"
    ];
  };
  # docs say user vagrant should be in wheel and be password
  security.sudo.wheelNeedsPassword = false;
}
