# nixpkgs user config: ~/.config/nixpkgs/config.nix
#
# Flake installables (nixpkgs#foo) evaluate purely and ignore this file
# unless the command runs with --impure, e.g.:
#   nix profile add --impure nixpkgs#docker-sbx
#   nix profile upgrade --impure --all
let
  # Unfree packages allowed by name; everything else unfree stays refused.
  allowedUnfree = [
    "docker-sbx"
  ];

  nameOf = pkg: pkg.pname or (builtins.parseDrvName pkg.name).name;
in
{
  allowUnfreePredicate = pkg: builtins.elem (nameOf pkg) allowedUnfree;
}
