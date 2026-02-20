{
  pkgs,
  lib,
  ...
}:

let
  sharedKeyPath = "/home/gusjengis/.config/secrets/ssh/shared_ed25519.pub";
in
{
  # Define a user account. Don't forget to set a password with ‘passwd’.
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
    # openssh.authorizedKeys.keys = lib.optionals (builtins.pathExists sharedKeyPath) [
    #   (lib.strings.removeSuffix "\n" (builtins.readFile sharedKeyPath))
    # ];
  };
}
