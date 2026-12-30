# Build

[Übersicht](README.md) · [English](../en/build.md)

## Dateien

| Datei | Zweck |
|---|---|
| `Dockerfile` | Inhalt des Images |
| `collections.txt` | Collections, die von GitHub installiert werden |
| `scripts/resolve-collections.sh` | Ermittelt die passenden Versionen der Collections |
| `scripts/test-image.sh` | Testet das fertige Image |
| `.github/workflows/build.yml` | Prüft auf Aktualisierungen, baut, testet, veröffentlicht |
| `.github/dependabot.yml` | Schlägt Aktualisierungen der im Workflow verwendeten Actions vor |

## Ablauf

Der Workflow **Build image** läuft täglich, bei Änderungen an den Build-Dateien im Branch `main`, bei Pull Requests, die diese Dateien ändern, und bei manuellem Start.

1. Er liest den Digest von `ubuntu:latest`, die Paketversionen aus dem Ubuntu-Archiv und die Versionen der Collections von GitHub.
2. Er vergleicht diese Werte mit den Labels des veröffentlichten Images. Hat sich nichts geändert, endet der Lauf hier. Der Digest von `latest` bleibt gleich.
3. Er baut das Image.
4. Er testet das Image ohne Netzwerkzugriff: Collections, `ansible-galaxy`, ein Playbook, `ansible-lint`, die enthaltenen Werkzeuge und die Lizenzangaben.
5. Er veröffentlicht das Image mit den Tags `latest` und `JJJJMMTT` und erstellt eine signierte Attestierung.

Schlägt der Build oder der Test fehl, wird nichts veröffentlicht und `latest` bleibt unverändert. Pull Requests werden immer gebaut und getestet, aber nie veröffentlicht.

Der Workflow meldet sich mit dem automatisch bereitgestellten `GITHUB_TOKEN` an. Weitere Secrets sind nicht nötig.

GitHub deaktiviert zeitgesteuerte Workflows in öffentlichen Repositorys nach 60 Tagen ohne Aktivität im Repository. Im Reiter **Actions** lassen sie sich wieder aktivieren.

## Auswahl der Collection-Versionen

`scripts/resolve-collections.sh` liest die Tags jedes Repositorys aus `collections.txt`. Es zählen nur Tags der Form `X.Y.Z`, Vorabversionen werden ignoriert. Für jede Hauptversion, beginnend mit der höchsten, prüft das Skript die neueste Version: `requires_ansible` in `meta/runtime.yml` muss die ansible-core-Version des Images zulassen. Der erste Treffer wird verwendet.

## Collection ergänzen

1. Das GitHub-Repository als Zeile in `collections.txt` eintragen, zum Beispiel `containers/ansible-podman-collections`.
2. Hängt die Collection von anderen ab, die nicht im Image sind, diese ebenfalls eintragen. Der Test nennt fehlende Abhängigkeiten.
3. Prüfen, ob die Lizenz der Collection eine Weitergabe erlaubt.

## Labels

| Label | Inhalt |
|---|---|
| `org.opencontainers.image.base.digest` | Digest des Basis-Images |
| `org.opencontainers.image.revision` | Commit, aus dem das Image gebaut wurde |
| `org.opencontainers.image.created` | Zeitpunkt des Builds |
| `org.opencontainers.image.version` | Datum des Builds, entspricht dem Tag `JJJJMMTT` |
| `io.github.open-streamserver.ansible.version` | Version des Pakets `ansible` |
| `io.github.open-streamserver.ansible-core.version` | Version des Pakets `ansible-core` |
| `io.github.open-streamserver.ansible-lint.version` | Version des Pakets `ansible-lint` |
| `io.github.open-streamserver.nodejs.version` | Version des Pakets `nodejs` |
| `io.github.open-streamserver.collections` | Von GitHub installierte Collections mit Versionen |
| `io.github.open-streamserver.recipe.sha256` | Prüfsumme von `Dockerfile`, `LICENSE` und `NOTICE` |

```bash
docker pull ghcr.io/open-streamserver/automation-runner-image:latest
docker inspect --format '{{json .Config.Labels}}' \
  ghcr.io/open-streamserver/automation-runner-image:latest | jq
```

## Lokaler Build

Nötig sind `git`, `curl` und Docker. Das Argument des Skripts ist die ansible-core-Version aus dem Ubuntu-Archiv:

```bash
COLLECTIONS=$(scripts/resolve-collections.sh 2.20.1)
docker build --pull --build-arg COLLECTIONS="$COLLECTIONS" -t automation-runner-image .
docker run --rm -i --network none -e COLLECTIONS="$COLLECTIONS" \
  automation-runner-image bash -s < scripts/test-image.sh
```
