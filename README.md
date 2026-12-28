# Linux-Monitor Docker

> 🇫🇷 **Français** : [Lire la documentation en français (README.fr.md)](README.fr.md)

Official **Tools-Linux** module to monitor and manage your **Docker** containers directly from **[Linux-Monitor](https://github.com/Tools-Linux/Linux-Monitor-Dashboard)**.

## Features

- **Automatic detection** of Docker and its version.
- **Real-time container overview**: state (`running`, `exited`, `restarting`), image, exposed ports, **CPU %** and **RAM** usage (`docker stats --no-stream`).
- **One-click secure actions**: Start, Stop, Restart a container (all actions are logged in the **Audit Log**).
- **Live log viewer**: built-in container log reader (`docker logs --tail 150`).
- **One-click installation** from the **Modules** tab (or first-time setup wizard) of **Linux-Monitor**.

## Manual Installation (CLI)

```bash
git clone https://github.com/Tools-Linux/Linux-Monitor-Docker.git
cd Linux-Monitor-Docker
sudo bash install.sh --install
```

## Security

- Strict validation of container IDs/names (`^[a-zA-Z0-9][a-zA-Z0-9_.-]{0,127}$`).
- Zero shell interpolation (`ProcessStartInfo.ArgumentList`).
- Automatically blocked in strict **Read-Only** Multi-Node mode.

## Contributing

Contributions are welcome! Please read [CONTRIBUTING.md](CONTRIBUTING.md), [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md), and [SECURITY.md](SECURITY.md) before opening a Pull Request or reporting an issue.
---

## License

Copyright © 2026 **Tools-Linux**. Licensed under the [MIT License](LICENSE).
