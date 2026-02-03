{
  description = "Eye protection: gammastep + safeeyes + brightnessctl";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = {
    self,
    nixpkgs,
  }: let
    system = "x86_64-linux"; # change to aarch64-linux if needed
    pkgs = nixpkgs.legacyPackages.${system};
  in {
    devShells.${system}.default = pkgs.mkShell {
      packages = with pkgs; [
        gammastep
        safeeyes
        brightnessctl
      ];

      shellHook = ''
        echo "Eye protection tools ready"
        echo "Run these to start:"
        echo "  eye-start          # start both tools in background"
        echo "  eye-stop           # kill them"
        echo "  brightnessctl set 40%   # example brightness"
      '';
    };

    apps.${system} = {
      eye-start.type = "app";
      eye-start.program = toString (pkgs.writeShellScript "eye-start" ''
        #!/usr/bin/env bash
        set -euo pipefail

        # Bengaluru coordinates
        LAT=12.97
        LON=77.59

        echo "Starting eye protection..."

        # Blue light filter (warm at night, tray icon)
        pgrep -x gammastep-indicator >/dev/null || \
          gammastep-indicator -l "$LAT:$LON" -t 5500:3000 -b 1.0:0.85 &

        # 20-20-20 break reminder
        pgrep -x safeeyes >/dev/null || safeeyes &

        echo "Done. gammastep and safeeyes should be running."
        echo "Tray icons should appear (or check with pgrep)."
      '');

      eye-stop.type = "app";
      eye-stop.program = toString (pkgs.writeShellScript "eye-stop" ''
        #!/usr/bin/env bash
        echo "Stopping eye protection tools..."
        pkill -x gammastep-indicator || true
        pkill -x gammastep          || true
        pkill -x safeeyes           || true
        echo "Done."
      '');
    };
  };
}
