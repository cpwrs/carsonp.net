let
  keys = import ./keys.nix;
in {
  users.users.carson = {
    isNormalUser = true;
    extraGroups = ["wheel"];
    openssh.authorizedKeys.keys = builtins.attrValues keys.ssh.yubikey;
  };
}
