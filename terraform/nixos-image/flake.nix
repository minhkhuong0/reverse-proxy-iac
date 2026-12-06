{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };

  outputs = { self, nixpkgs }: {
    nixosConfigurations.oci-base = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        "${nixpkgs}/nixos/modules/virtualisation/oci-image.nix"
        ./configuration.nix
      ];
    };

    packages.x86_64-linux.default =
      self.nixosConfigurations.oci-base.config.system.build.OCIImage;
  };
}
