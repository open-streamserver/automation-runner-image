# Build

[Overview](README.md) · [Deutsch](../de/build.md)

## Files

| File | Purpose |
|---|---|
| `Dockerfile` | Content of the image |
| `collections.txt` | Collections installed from GitHub |
| `scripts/resolve-collections.sh` | Finds the matching collection versions |
| `scripts/test-image.sh` | Tests the finished image |
| `.github/workflows/build.yml` | Checks for updates, builds, tests, publishes |
| `.github/dependabot.yml` | Suggests updates for the actions used in the workflow |

## Workflow

The workflow **Build image** runs daily, on changes to the build files in the `main` branch, on pull requests that change these files, and when started manually.

1. It reads the digest of `ubuntu:latest`, the package versions from the Ubuntu archive and the collection versions from GitHub.
2. It compares these values with the labels of the published image. If nothing has changed, the run ends here. The digest of `latest` stays the same.
3. It builds the image.
4. It tests the image without network access: collections, `ansible-galaxy`, a playbook, `ansible-lint`, the included tools and the license information.
5. It publishes the image with the tags `latest` and `YYYYMMDD` and creates a signed attestation.

If the build or the test fails, nothing is published and `latest` stays unchanged. Pull requests are always built and tested, but never published.

The workflow signs in with the automatically provided `GITHUB_TOKEN`. No other secrets are needed.

GitHub disables scheduled workflows in public repositories after 60 days without repository activity. They can be re-enabled on the **Actions** tab.

## Selecting the collection versions

`scripts/resolve-collections.sh` reads the tags of every repository in `collections.txt`. Only tags in the form `X.Y.Z` count, pre-releases are ignored. For every major version, starting with the highest, the script checks the newest release: `requires_ansible` in `meta/runtime.yml` must allow the ansible-core version of the image. The first match is used.

## Adding a collection

1. Add the GitHub repository as a line in `collections.txt`, for example `containers/ansible-podman-collections`.
2. If the collection depends on others that are not in the image, add those as well. The test names missing dependencies.
3. Check that the license of the collection permits redistribution.

## Labels

| Label | Content |
|---|---|
| `org.opencontainers.image.base.digest` | Digest of the base image |
| `org.opencontainers.image.revision` | Commit the image was built from |
| `org.opencontainers.image.created` | Build time |
| `org.opencontainers.image.version` | Build date, same as the `YYYYMMDD` tag |
| `io.github.open-streamserver.ansible.version` | Version of the package `ansible` |
| `io.github.open-streamserver.ansible-core.version` | Version of the package `ansible-core` |
| `io.github.open-streamserver.ansible-lint.version` | Version of the package `ansible-lint` |
| `io.github.open-streamserver.nodejs.version` | Version of the package `nodejs` |
| `io.github.open-streamserver.collections` | Collections installed from GitHub, with versions |
| `io.github.open-streamserver.recipe.sha256` | Checksum of `Dockerfile`, `LICENSE` and `NOTICE` |

```bash
docker pull ghcr.io/open-streamserver/automation-runner-image:latest
docker inspect --format '{{json .Config.Labels}}' \
  ghcr.io/open-streamserver/automation-runner-image:latest | jq
```

## Local build

`git`, `curl` and Docker are required. The argument of the script is the ansible-core version from the Ubuntu archive:

```bash
COLLECTIONS=$(scripts/resolve-collections.sh 2.20.1)
docker build --pull --build-arg COLLECTIONS="$COLLECTIONS" -t automation-runner-image .
docker run --rm -i --network none -e COLLECTIONS="$COLLECTIONS" \
  automation-runner-image bash -s < scripts/test-image.sh
```
