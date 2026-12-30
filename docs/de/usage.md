# Verwendung

[Übersicht](README.md) · [English](../en/usage.md)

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

## Gitea Actions und Forgejo Actions

Mit Gitea Actions und Forgejo Actions funktioniert dieselbe Syntax. Der Wert von `runs-on` muss einem Label des Runners entsprechen. Das Image ist öffentlich, `container.credentials` ist daher nicht nötig.

## Lokale Verwendung

```bash
docker run --rm -it -v "$PWD:/work" -w /work \
  ghcr.io/open-streamserver/automation-runner-image:latest \
  ansible-playbook -i inventory.yml site.yml
```

## Tags

| Tag | Bedeutung |
|---|---|
| `latest` | Aktuelles Image. Ändert sich nur, wenn sich ein Bestandteil ändert. |
| `JJJJMMTT` | An diesem Tag (UTC) gebautes Image. Bei mehreren Builds am selben Tag zeigt das Tag auf den letzten. |

Ein Digest bezeichnet immer genau dasselbe Image:

```yaml
container: ghcr.io/open-streamserver/automation-runner-image@sha256:<digest>
```

## Enthaltene Versionen anzeigen

```bash
docker run --rm ghcr.io/open-streamserver/automation-runner-image:latest \
  ansible-galaxy collection list
```

Die wichtigsten Versionen stehen auch in den [Labels](build.md#labels).

## Collections und requirements.yml

`ansible-galaxy collection install -r requirements.yml` lädt nichts herunter, wenn das Image bereits alle Anforderungen erfüllt:

```yaml
collections:
  - name: ansible.posix
    version: ">=2.2.0"
  - name: community.general
    version: ">=9.0.0"
```

Eine exakte Version (`version: 2.2.0`) wird heruntergeladen, wenn das Image eine andere enthält. Ebenso lädt der Befehl Collections herunter, die im Image fehlen.

## ansible-lint

Das Image enthält die JSON-Schemas von ansible-lint. Die Variable `ANSIBLE_LINT_SKIP_SCHEMA_UPDATE=1` verhindert, dass ansible-lint sie erneut herunterlädt. Der Wert `0` schaltet den Download wieder ein.

## Herkunft prüfen

Jedes veröffentlichte Image hat eine signierte Attestierung. Sie belegt, aus welchem Workflow und welchem Commit das Image stammt. Prüfen lässt sie sich mit der [GitHub CLI](https://cli.github.com/):

```bash
gh attestation verify \
  oci://ghcr.io/open-streamserver/automation-runner-image:latest \
  --repo open-streamserver/automation-runner-image
```
