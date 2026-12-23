let
  keys = import ./modules/keys.nix;
  carsons = builtins.attrValues keys.age.carson;
  all = carsons ++ [keys.age.host.hub];
in {
  "secrets/blog.env.age".publicKeys = all;
  "secrets/hetzner.env.age".publicKeys = all;
  "secrets/ntfy.env.age".publicKeys = all;
  "secrets/ntfy-server-token.env.age".publicKeys = all;
  "secrets/miniflux.env.age".publicKeys = all;
  "secrets/anki-password.age".publicKeys = all;

  # Only developers need ip to deploy.
  "secrets/ip.age".publicKeys = carsons;
}
