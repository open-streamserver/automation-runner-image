# automation-runner-image

[Deutsch](../de/README.md)

Container image for CI workflows that run Ansible. It is published at `ghcr.io/open-streamserver/automation-runner-image` and can be pulled without signing in.

| Page | Content |
|---|---|
| [Usage](usage.md) | Workflows, tags, collections, verifying the image |
| [Build](build.md) | Update process, adding collections, local build |
| [Licenses](licenses.md) | Licenses, source code, trademarks |

## Content

| Component | Source |
|---|---|
| Base system | `ubuntu:latest` (newest Ubuntu LTS release) |
| `ansible`, `ansible-core`, `ansible-lint` | Ubuntu packages |
| `git`, `openssh-client`, `curl`, `jq`, `ca-certificates` | Ubuntu packages |
| `nodejs`, `npm` | Ubuntu packages, required by JavaScript actions such as `actions/checkout` |
| `ansible.posix`, `community.general` | Newest stable release from GitHub that supports the included ansible-core |
| Other collections | Part of the Ubuntu package `ansible` |

The image is built for `linux/amd64`. Commands run as `root`.
