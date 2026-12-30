# automation-runner-image
[![Build image](https://github.com/open-streamserver/automation-runner-image/actions/workflows/build.yml/badge.svg)](https://github.com/open-streamserver/automation-runner-image/actions/workflows/build.yml)

**English** – A container image for CI workflows that run Ansible®. It contains Ansible, ansible-lint and a set of collections in current versions, so jobs do not have to download them on every run.
→ [Documentation in English](docs/en/README.md)

**Deutsch** – Ein Container-Image für CI-Workflows, die Ansible® ausführen. Es enthält Ansible, ansible-lint und eine Auswahl an Collections in aktuellen Versionen. Jobs müssen sie dadurch nicht bei jedem Lauf herunterladen.
→ [Dokumentation auf Deutsch](docs/de/README.md)

```yaml
jobs:
  deploy:
    runs-on: ubuntu-latest
    container: ghcr.io/open-streamserver/automation-runner-image:latest
```

## License / Lizenz

The files of this repository are licensed under the [MIT License](LICENSE). The programs in the image keep their own licenses, see [Licenses](docs/en/licenses.md).

Die Dateien dieses Repositorys stehen unter der [MIT-Lizenz](LICENSE). Die Programme im Image behalten ihre eigenen Lizenzen, siehe [Lizenzen](docs/de/licenses.md).

Ansible and Red Hat are trademarks or registered trademarks of Red Hat, LLC or its subsidiaries in the United States and other countries. This is an independent community project, not affiliated with, endorsed by or sponsored by Red Hat, LLC or Canonical Ltd.
