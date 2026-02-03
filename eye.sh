#!/usr/bin/env bash
# eye.sh — quick launcher for the flake

set -euo pipefail

COMMAND="${1:-help}"

case "$COMMAND" in
  start|up)
    nix run .#eye-start
    ;;

  stop|down|kill)
    nix run .#eye-stop
    ;;

  shell|dev)
    nix develop --command bash
    ;;

  status)
    echo "gammastep:   $(pgrep -x gammastep-indicator && echo running || echo not running)"
    echo "safeeyes:    $(pgrep -x safeeyes           && echo running || echo not running)"
    ;;

  brightness)
    shift
    brightnessctl "$@"
    ;;

  help|-h|--help|""|*)
    cat <<'EOF'
Usage: ./eye.sh <command>

Commands:
  start / up       Start gammastep + safeeyes in background
  stop / down / kill  Stop both tools
  shell / dev      Enter nix develop shell with tools available
  status           Show if tools are running
  brightness ...   Control screen brightness (examples below)
  help             Show this help

Brightness examples:
  ./eye.sh brightness set 50%
  ./eye.sh brightness set 30%+   # increase
  ./eye.sh brightness get
EOF
    ;;
esac
