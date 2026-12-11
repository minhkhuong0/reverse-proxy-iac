{
  modulesPath,
  lib,
  pkgs,
  config,
  ...
}:
{
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
    (modulesPath + "/profiles/qemu-guest.nix")
    ./disk-config.nix
  ];
  boot.loader.grub = {
    # no need to set devices, disko will add all devices that have a EF02 partition to the list already
    # devices = [ ];
    efiSupport = true;
    efiInstallAsRemovable = true;
  };
  services.openssh.enable = true;

  networking = {
    hostName = "reverse-proxy";

    firewall.allowedUDPPorts = [ 53 ];
    firewall.allowedTCPPorts = [ 80 443 ];
  };

  environment.systemPackages = with pkgs; map lib.lowPrio [
    curl
    git
    wget
    dig
    vim
  ];

  programs = {
    fish.enable = true;
    ssh.startAgent = true;
  };

  users.users = {
    root.openssh.authorizedKeys.keys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGQjagqJws0x7rwOF+LaLLdaFbLS6xvTx5r86u152HdG khuong laptop"
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHXL3qwxZvMpfJyt/ojv3fyLsynCkjm4BNu+l907LrT0 khuong desktop"
      ];
    "nixos" = {
      openssh.authorizedKeys.keys = [
          "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGQjagqJws0x7rwOF+LaLLdaFbLS6xvTx5r86u152HdG khuong laptop"
          "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHXL3qwxZvMpfJyt/ojv3fyLsynCkjm4BNu+l907LrT0 khuong desktop"
        ];
      isNormalUser = true;
      description = "Deploy terraform and ansible to cluster";
      extraGroups = [ "wheel" ];
      shell = pkgs.fish;
      packages = with pkgs; [
        github-cli
      ];
    };
  };

  system.stateVersion = "26.11";
}
