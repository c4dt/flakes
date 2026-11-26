{
  description = "Flakes for C4DT tools";

  inputs = {
    # The `c4dt` branch of our abra fork; flake.lock pins the commit.
    abra.url = "git+https://git.coopcloud.tech/c4dt/abra.git?ref=c4dt";
  };

  outputs =
    { abra, ... }:
    {
      packages = builtins.mapAttrs (_system: pkgs: {
        inherit (pkgs) abra;
        default = pkgs.abra;
      }) abra.packages;
    };
}
