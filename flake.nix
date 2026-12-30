{
  description = "Five Nights at Freddy's: Sister Location (Mature Audiences) (2016), on today's Linux";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" ];
      forAll = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      packages = forAll (pkgs: rec {
        five-nights-at-freddys-sister-location-mature-audiences = pkgs.callPackage ./package.nix { };
        default = five-nights-at-freddys-sister-location-mature-audiences;
      });

      overlays.default = final: _prev: {
        five-nights-at-freddys-sister-location-mature-audiences = final.callPackage ./package.nix { };
      };

      # programs.five-nights-at-freddys-sister-location-mature-audiences.enable = true;
      nixosModules.default = import ./nix/module.nix [ "environment" "systemPackages" ];
      homeManagerModules.default = import ./nix/module.nix [ "home" "packages" ];

      checks = forAll (pkgs: {
        build = self.packages.${pkgs.stdenv.hostPlatform.system}.default;
        shellcheck = pkgs.runCommand "shellcheck" { } ''
          ${pkgs.shellcheck}/bin/shellcheck ${./five-nights-at-freddys-sister-location-mature-audiences} ${./make-zip}
          touch $out
        '';
      });
    };
}
