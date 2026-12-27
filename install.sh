#!/usr/bin/env bash
set -euo pipefail

# ==============================================================================
# Linux-Monitor Docker — Script d'installation & suppression du module
# Organisation : https://github.com/Tools-Linux
# ==============================================================================

INSTALL_DIR="/opt/linux-monitor-docker"
CLI_PATH="/usr/local/bin/linux-monitor-docker"
ACTION="${1:---install}"

case "$ACTION" in
  --install|install|--update|update)
    mkdir -p "$INSTALL_DIR"
    SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    cp -f "$SCRIPT_DIR/manifest.json" "$INSTALL_DIR/manifest.json"
    cp -f "$SCRIPT_DIR/version.txt" "$INSTALL_DIR/version.txt"
    cp -f "$SCRIPT_DIR/docker-monitor.sh" "$INSTALL_DIR/docker-monitor.sh"
    chmod +x "$INSTALL_DIR/docker-monitor.sh"
    ln -sf "$INSTALL_DIR/docker-monitor.sh" "$CLI_PATH"
    echo "[OK] Module Linux-Monitor Docker installé ($(cat "$INSTALL_DIR/version.txt"))"
    ;;
  --remove|remove|--uninstall|uninstall)
    rm -f "$CLI_PATH"
    rm -rf "$INSTALL_DIR"
    echo "[OK] Module Linux-Monitor Docker supprimé."
    ;;
  *)
    echo "Usage: sudo bash install.sh [--install|--update|--remove]"
    exit 1
    ;;
esac
