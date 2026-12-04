{
  email,
  fullName,
  inputs,
  pkgs,
  username,
  ...
}: {
  imports = [
    ./disko.nix
    ./hardware.nix
    ../../modules/nixos
    inputs.disko.nixosModules.disko
    inputs.home-manager.nixosModules.home-manager
  ];

  nixpkgs.config.allowUnfree = true;

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = {inherit email fullName inputs;};
    users.${username} = import ./home.nix;
  };

  users.users.${username} = {
    isNormalUser = true;
    description = fullName;
    extraGroups = [
      "networkmanager"
      "wheel"
      "kvm"
      "input"
    ];
    shell = pkgs.fish;

    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGH1UfKsEvOGtb+6KdzGNL2BJ4fGefmsHRP7BG7fvHg4 wyattgill01@outlook.com"
    ];
  };

  system.stateVersion = "24.05";
}
