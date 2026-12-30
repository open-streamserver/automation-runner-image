# Lizenzen

[Übersicht](README.md) · [English](../en/licenses.md)

## Dateien dieses Repositorys

Dockerfile, Skripte, Workflows und Dokumentation stehen unter der [MIT-Lizenz](../../LICENSE).

## Programme im Image

Das Image ist eine Zusammenstellung eigenständiger Programme. Jedes Programm behält seine eigene Lizenz, die MIT-Lizenz dieses Repositorys gilt für sie nicht. Die wichtigsten:

| Bestandteil | Lizenz |
|---|---|
| ansible, ansible-core | GPL-3.0-or-later, einzelne Teile unter anderen Lizenzen wie BSD-2-Clause |
| ansible-lint | MIT und GPL-3.0 |
| ansible.posix | GPL-3.0-or-later, einzelne Teile PSF-2.0 |
| community.general | GPL-3.0-or-later, einzelne Teile BSD-2-Clause und MIT |
| git | GPL-2.0, einzelne Teile unter anderen Lizenzen |
| Node.js | MIT, enthaltene Bibliotheken unter anderen Lizenzen |
| npm | Artistic-2.0, enthaltene Pakete unter anderen Lizenzen |
| jq | MIT, Dokumentation CC-BY-3.0 |
| curl | curl-Lizenz |
| OpenSSH | BSD- und ähnliche Lizenzen |
| ca-certificates | GPL-2.0-or-later und MPL-2.0 |
| Ubuntu-Basissystem | Überwiegend GPL, LGPL, BSD und MIT |

Die Tabelle ist eine Übersicht. Maßgeblich sind die Lizenztexte im Image:

| Pfad im Image | Inhalt |
|---|---|
| `/usr/share/doc/<paket>/copyright` | Urheber und Lizenz jedes Ubuntu-Pakets |
| `/usr/share/common-licenses/` | Volltexte verbreiteter Lizenzen |
| `/usr/share/ansible/collections/ansible_collections/<namespace>/<name>/` | Lizenzdateien der von GitHub installierten Collections |
| `/usr/share/doc/automation-runner-image/` | `LICENSE`, `NOTICE` und `sources.tsv` dieses Images |

```bash
docker run --rm ghcr.io/open-streamserver/automation-runner-image:latest \
  cat /usr/share/doc/git/copyright
```

## Quellcode

Jedes Image enthält eine Liste aller Pakete und Collections mit genauer Version und der Adresse des zugehörigen Quellcodes:

```bash
docker run --rm ghcr.io/open-streamserver/automation-runner-image:latest \
  cat /usr/share/doc/automation-runner-image/sources.tsv
```

Der Quellcode der Ubuntu-Pakete liegt auf Launchpad, der der Collections auf GitHub. Die Befehle, mit denen das Image zusammengestellt wird, stehen im [Dockerfile](../../Dockerfile). Ist ein Quellcode unter der angegebenen Adresse nicht verfügbar, bitte ein [Issue](https://github.com/open-streamserver/automation-runner-image/issues) eröffnen.

## Änderungen an Paketdateien

Pakete und Collections werden unverändert installiert, mit zwei Ausnahmen:

- Von GitHub installierte Collections ersetzen die Fassungen derselben Collections aus dem Ubuntu-Paket `ansible`. Die ersetzten Fassungen werden entfernt.
- Die JSON-Schemas von `ansible-lint` werden auf den Stand gebracht, den die Projekte [ansible-lint](https://github.com/ansible/ansible-lint), [ansible-navigator](https://github.com/ansible/ansible-navigator) und [ansible-rulebook](https://github.com/ansible/ansible-rulebook) veröffentlichen.

## Weitergabe

Wer das Image oder ein darauf aufbauendes Image weitergibt, muss die Lizenzen der enthaltenen Programme einhalten. Bei Programmen unter der GPL gehört dazu, den zugehörigen Quellcode bereitzustellen.

## Marken

Ansible und Red Hat sind Marken oder eingetragene Marken der Red Hat, LLC oder ihrer Tochtergesellschaften in den USA und anderen Ländern. Ubuntu und Canonical sind eingetragene Marken der Canonical Ltd. Node.js ist eine Marke der OpenJS Foundation. Docker ist eine Marke der Docker, Inc. Alle anderen Marken gehören ihren jeweiligen Inhabern.

Die Namen dienen nur dazu, den Inhalt des Images zu beschreiben. Dies ist ein unabhängiges Community-Projekt. Es ist mit keinem dieser Unternehmen verbunden und wird von keinem unterstützt oder gefördert. Das Image ist kein offizielles Ubuntu-Image und wurde nicht von Canonical Ltd. genehmigt oder zertifiziert.

## Haftungsausschluss

Das Image wird ohne jede Gewährleistung bereitgestellt, wie in der [MIT-Lizenz](../../LICENSE) und den Lizenzen der enthaltenen Programme beschrieben.
