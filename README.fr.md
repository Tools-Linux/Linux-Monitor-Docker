# Linux-Monitor Docker

> 🇬🇧 **English**: [Read the English documentation (README.md)](README.md)

Module officiel **Tools-Linux** pour superviser et piloter vos conteneurs **Docker** directement depuis **[Linux-Monitor](https://github.com/Tools-Linux/Linux-Monitor-Dashboard)**.

## Fonctionnalités

- **Détection automatique** de Docker et de sa version.
- **Vue temps réel des conteneurs** : état (`running`, `exited`, `restarting`), image, ports exposés, consommation **CPU %** et **RAM** (`docker stats --no-stream`).
- **Actions sécurisées en 1 clic** : Démarrer, Arrêter, Redémarrer un conteneur (toutes les actions sont enregistrées dans le **Journal d'audit**).
- **Consultation des logs en direct** : lecteur intégré (`docker logs --tail 150`).
- **Installation 1 clic** depuis l'onglet **Modules** (ou l'assistant de premier démarrage) de **Linux-Monitor**.

## Installation manuelle (CLI)

```bash
git clone https://github.com/Tools-Linux/Linux-Monitor-Docker.git
cd Linux-Monitor-Docker
sudo bash install.sh --install
```

## Sécurité

- Validation stricte des identifiants/noms de conteneurs (`^[a-zA-Z0-9][a-zA-Z0-9_.-]{0,127}$`).
- Aucune interpolation shell (`ProcessStartInfo.ArgumentList`).
- Bloqué automatiquement en mode Node **Lecture seule strict**.

## Contribuer

Les contributions sont les bienvenues ! Consultez [CONTRIBUTING.md](CONTRIBUTING.md), [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) et [SECURITY.md](SECURITY.md).
---

## Licence

Copyright © 2026 **Tools-Linux**. Distribué sous licence [MIT](LICENSE).
