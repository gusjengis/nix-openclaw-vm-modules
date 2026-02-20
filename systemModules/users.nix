{
  pkgs,
  lib,
  ...
}:

{
  # Define a user account.
  users.users.OpenClaw = {
    isNormalUser = true;
    description = "OpenClaw";
    extraGroups = [
      "networkmanager"
      "wheel"
      "dialout"
      "docker"
    ];
    packages = with pkgs; [ home-manager ];
  };
}
