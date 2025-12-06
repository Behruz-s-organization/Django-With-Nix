{
  description = "Django project with Nix dev environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.05";
  };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in {
      devShells.${system}.default = pkgs.mkShell {
        name = "django-shell";

        buildInputs = [
          pkgs.python312
          pkgs.python312Packages.pip
          pkgs.python312Packages.virtualenv

          pkgs.postgresql_15
          pkgs.redis
        ];

        shellHook = ''
          export DJANGO_SETTINGS_MODULE=config.settings
          echo "Django dev environment ready!"
          echo "Python version: $(python3 --version)"
          echo "PostgreSQL: $(psql --version)"
        '';
      };
    };
}
