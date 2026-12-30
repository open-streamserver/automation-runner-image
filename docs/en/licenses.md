# Licenses

[Overview](README.md) · [Deutsch](../de/licenses.md)

## Files of this repository

The Dockerfile, scripts, workflows and documentation are licensed under the [MIT License](../../LICENSE).

## Programs in the image

The image is a collection of independent programs. Each program keeps its own license, the MIT License of this repository does not apply to them. The most important ones:

| Component | License |
|---|---|
| ansible, ansible-core | GPL-3.0-or-later, individual parts under other licenses such as BSD-2-Clause |
| ansible-lint | MIT and GPL-3.0 |
| ansible.posix | GPL-3.0-or-later, individual parts PSF-2.0 |
| community.general | GPL-3.0-or-later, individual parts BSD-2-Clause and MIT |
| git | GPL-2.0, individual parts under other licenses |
| Node.js | MIT, bundled libraries under other licenses |
| npm | Artistic-2.0, bundled packages under other licenses |
| jq | MIT, documentation CC-BY-3.0 |
| curl | curl License |
| OpenSSH | BSD and similar licenses |
| ca-certificates | GPL-2.0-or-later and MPL-2.0 |
| Ubuntu base system | Mostly GPL, LGPL, BSD and MIT |

This table is an overview. The license texts in the image are authoritative:

| Path in the image | Content |
|---|---|
| `/usr/share/doc/<package>/copyright` | Copyright and license of every Ubuntu package |
| `/usr/share/common-licenses/` | Full texts of common licenses |
| `/usr/share/ansible/collections/ansible_collections/<namespace>/<name>/` | License files of the collections installed from GitHub |
| `/usr/share/doc/automation-runner-image/` | `LICENSE`, `NOTICE` and `sources.tsv` of this image |

```bash
docker run --rm ghcr.io/open-streamserver/automation-runner-image:latest \
  cat /usr/share/doc/git/copyright
```

## Source code

Every image contains a list of all packages and collections with their exact version and the address of the corresponding source code:

```bash
docker run --rm ghcr.io/open-streamserver/automation-runner-image:latest \
  cat /usr/share/doc/automation-runner-image/sources.tsv
```

The source code of the Ubuntu packages is available on Launchpad, that of the collections on GitHub. The commands that assemble the image are in the [Dockerfile](../../Dockerfile). If a source is not available at the given address, please open an [issue](https://github.com/open-streamserver/automation-runner-image/issues).

## Changes to packaged files

Packages and collections are installed unmodified, with two exceptions:

- Collections installed from GitHub replace the copies of the same collections from the Ubuntu package `ansible`. The replaced copies are removed.
- The JSON schemas of `ansible-lint` are updated to the versions published by the [ansible-lint](https://github.com/ansible/ansible-lint), [ansible-navigator](https://github.com/ansible/ansible-navigator) and [ansible-rulebook](https://github.com/ansible/ansible-rulebook) projects.

## Redistribution

Anyone who redistributes the image or an image based on it must comply with the licenses of the included programs. For programs under the GPL this includes providing the corresponding source code.

## Trademarks

Ansible and Red Hat are trademarks or registered trademarks of Red Hat, LLC or its subsidiaries in the United States and other countries. Ubuntu and Canonical are registered trademarks of Canonical Ltd. Node.js is a trademark of the OpenJS Foundation. Docker is a trademark of Docker, Inc. All other trademarks belong to their respective owners.

The names are used only to describe the content of the image. This is an independent community project. It is not affiliated with, endorsed by or sponsored by any of these companies. The image is not an official Ubuntu image and has not been approved or certified by Canonical Ltd.

## Disclaimer

The image is provided without warranty of any kind, as described in the [MIT License](../../LICENSE) and the licenses of the included programs.
