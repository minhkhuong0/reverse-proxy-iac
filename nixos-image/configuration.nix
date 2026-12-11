{ ... }: {
  system.stateVersion = "26.11";

  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      PermitRootLogin = "no";
    };
  };

  services.cloud-init.enable = true;

  networking = {
    hostName = "nixos";
  };

  users.users.nixos = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGQjagqJws0x7rwOF+LaLLdaFbLS6xvTx5r86u152HdG khuong laptop"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHXL3qwxZvMpfJyt/ojv3fyLsynCkjm4BNu+l907LrT0 khuong desktop"
    ];
  };
}
