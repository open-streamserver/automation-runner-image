FROM ubuntu:latest

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        jq ansible ansible-lint ca-certificates openssh-client \
        nodejs npm git curl \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Collections are installed from GitHub for all users of the image.
# COLLECTIONS is the output of scripts/resolve-collections.sh:
#   "owner/repository@version owner/repository@version ..."
# The Ubuntu package "ansible" contains older copies of the same collections.
# They are removed, because ansible-lint would evaluate the old copy.
ARG COLLECTIONS
RUN set -eu; \
    if [ -z "${COLLECTIONS:-}" ]; then \
        echo "Build argument COLLECTIONS is missing, see docs/en/build.md" >&2; \
        exit 1; \
    fi; \
    for c in $COLLECTIONS; do \
        ansible-galaxy collection install --no-deps \
            -p /usr/share/ansible/collections \
            "git+https://github.com/${c%@*}.git,${c#*@}"; \
    done; \
    cd /usr/share/ansible/collections/ansible_collections; \
    for d in */*/; do \
        rm -rf "/usr/lib/python3/dist-packages/ansible_collections/$d"; \
    done; \
    rm -rf /root/.ansible

# ansible-lint downloads its JSON schemas in every fresh container by default.
# They are fetched once here (exit code 1 means "updated"), then never again.
RUN python3 -m ansiblelint.schemas --force || true
ENV ANSIBLE_LINT_SKIP_SCHEMA_UPDATE=1

# License information and the source code address of every component
COPY LICENSE NOTICE /usr/share/doc/automation-runner-image/
RUN set -eu; \
    { \
        printf 'component\tversion\tsource\n'; \
        dpkg-query -W -f '${binary:Package}\t${Version}\thttps://launchpad.net/ubuntu/+source/${source:Package}/${source:Version}\n'; \
        for c in $COLLECTIONS; do \
            printf '%s\t%s\thttps://github.com/%s/tree/%s\n' "${c%@*}" "${c#*@}" "${c%@*}" "${c#*@}"; \
        done; \
    } > /usr/share/doc/automation-runner-image/sources.tsv

# The licenses label is left out on purpose: the image contains many programs
# with different licenses, see NOTICE.
LABEL org.opencontainers.image.title="automation-runner-image" \
      org.opencontainers.image.description="Job container for CI workflows with Ansible, ansible-lint and preinstalled collections" \
      org.opencontainers.image.ref.name="automation-runner-image" \
      org.opencontainers.image.source="https://github.com/open-streamserver/automation-runner-image" \
      org.opencontainers.image.url="https://github.com/open-streamserver/automation-runner-image" \
      org.opencontainers.image.documentation="https://github.com/open-streamserver/automation-runner-image/blob/main/docs/en/README.md"

CMD ["/bin/bash"]
