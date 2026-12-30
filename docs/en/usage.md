# Usage

[Overview](README.md) · [Deutsch](../de/usage.md)

## GitHub Actions

```yaml
jobs:
  deploy:
    runs-on: ubuntu-latest
    container: ghcr.io/open-streamserver/automation-runner-image:latest
    steps:
      - uses: actions/checkout@v7
      - run: ansible-lint
      - run: ansible-playbook -i inventory.yml site.yml
```

## Gitea Actions and Forgejo Actions

The same syntax works with Gitea Actions and Forgejo Actions. The value of `runs-on` must match a label of the runner. The image is public, so `container.credentials` is not needed.

## Local use

```bash
docker run --rm -it -v "$PWD:/work" -w /work \
  ghcr.io/open-streamserver/automation-runner-image:latest \
  ansible-playbook -i inventory.yml site.yml
```

## Tags

| Tag | Meaning |
|---|---|
| `latest` | Current image. Changes only when a component changes. |
| `YYYYMMDD` | Image built on this day (UTC). If there are several builds on one day, the tag points to the last one. |

A digest always refers to exactly the same image:

```yaml
container: ghcr.io/open-streamserver/automation-runner-image@sha256:<digest>
```

## Showing the included versions

```bash
docker run --rm ghcr.io/open-streamserver/automation-runner-image:latest \
  ansible-galaxy collection list
```

The most important versions are also stored as [labels](build.md#labels).

## Collections and requirements.yml

`ansible-galaxy collection install -r requirements.yml` downloads nothing if the image already meets all requirements:

```yaml
collections:
  - name: ansible.posix
    version: ">=2.2.0"
  - name: community.general
    version: ">=9.0.0"
```

An exact version (`version: 2.2.0`) is downloaded if the image contains a different one. The command also downloads collections that are missing in the image.

## ansible-lint

The image contains the JSON schemas of ansible-lint. The variable `ANSIBLE_LINT_SKIP_SCHEMA_UPDATE=1` prevents ansible-lint from downloading them again. The value `0` turns the download back on.

## Verifying the origin

Every published image has a signed attestation. It proves which workflow and which commit the image was built from. It can be checked with the [GitHub CLI](https://cli.github.com/):

```bash
gh attestation verify \
  oci://ghcr.io/open-streamserver/automation-runner-image:latest \
  --repo open-streamserver/automation-runner-image
```
