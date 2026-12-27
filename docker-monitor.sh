#!/usr/bin/env bash
set -euo pipefail

VERSION="$(cat /opt/linux-monitor-docker/version.txt 2>/dev/null || echo 'v1.0.0')"

case "${1:-status}" in
  version|-v|--version)
    echo "Linux-Monitor Docker ${VERSION}"
    ;;
  status)
    if ! command -v docker >/dev/null 2>&1; then
      echo "Docker n'est pas installé sur ce serveur."
      exit 1
    fi
    docker ps -a --format "table {{.Names}}\t{{.Image}}\t{{.Status}}\t{{.Ports}}"
    ;;
  stats)
    docker stats --no-stream --format "table {{.Name}}\t{{.CPUPerc}}\t{{.MemUsage}}\t{{.MemPerc}}"
    ;;
  logs)
    shift || true
    [[ -n "${1:-}" ]] || { echo "Usage: linux-monitor-docker logs <container> [tail]"; exit 2; }
    docker logs --tail "${2:-150}" "$1"
    ;;
  *)
    echo "Linux-Monitor Docker ${VERSION} — Commandes :"
    echo "  linux-monitor-docker status              Liste les conteneurs"
    echo "  linux-monitor-docker stats               Affiche CPU/RAM des conteneurs"
    echo "  linux-monitor-docker logs <nom> [tail]   Affiche les logs d'un conteneur"
    echo "  linux-monitor-docker version             Affiche la version du module"
    ;;
esac
