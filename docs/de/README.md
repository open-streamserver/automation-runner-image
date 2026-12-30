# automation-runner-image

[English](../en/README.md)

Container-Image für CI-Workflows, die Ansible ausführen. Es liegt unter `ghcr.io/open-streamserver/automation-runner-image` und lässt sich ohne Anmeldung herunterladen.

| Seite | Inhalt |
|---|---|
| [Verwendung](usage.md) | Workflows, Tags, Collections, Herkunft prüfen |
| [Build](build.md) | Aktualisierung, Collections ergänzen, lokaler Build |
| [Lizenzen](licenses.md) | Lizenzen, Quellcode, Marken |

## Inhalt

| Bestandteil | Quelle |
|---|---|
| Basissystem | `ubuntu:latest` (neueste LTS-Version von Ubuntu) |
| `ansible`, `ansible-core`, `ansible-lint` | Ubuntu-Pakete |
| `git`, `openssh-client`, `curl`, `jq`, `ca-certificates` | Ubuntu-Pakete |
| `nodejs`, `npm` | Ubuntu-Pakete, nötig für JavaScript-Actions wie `actions/checkout` |
| `ansible.posix`, `community.general` | Neueste stabile Version von GitHub, die das enthaltene ansible-core unterstützt |
| Weitere Collections | Teil des Ubuntu-Pakets `ansible` |

Das Image wird für `linux/amd64` gebaut. Befehle laufen als `root`.
