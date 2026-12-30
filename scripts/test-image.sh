#!/usr/bin/env bash
# Tests the finished image from the inside, without network access:
#   docker run --rm -i --network none -e COLLECTIONS="..." IMAGE bash -s < scripts/test-image.sh
set -euo pipefail

base=/usr/share/ansible/collections/ansible_collections
doc=/usr/share/doc/automation-runner-image
work=$(mktemp -d)
cd "$work"

installed=$(ansible-galaxy collection list --format json 2>/dev/null)

echo "== Collections"
{ echo "---"; echo "collections:"; } > requirements.yml
count=0
for manifest in "$base"/*/*/MANIFEST.json; do
  name=$(jq -r '.collection_info | "\(.namespace).\(.name)"' "$manifest")
  version=$(jq -r .collection_info.version "$manifest")
  echo "$name $version"
  printf '  - name: %s\n    version: ">=%s"\n' "$name" "$version" >> requirements.yml
  count=$((count + 1))

  copies=$(jq --arg n "$name" '[.[] | select(has($n))] | length' <<<"$installed")
  [ "$copies" -eq 1 ] || { echo "$name exists $copies times in the image" >&2; exit 1; }

  for dep in $(jq -r '.collection_info.dependencies // {} | keys[]' "$manifest"); do
    jq -e --arg n "$dep" 'any(.[]; has($n))' <<<"$installed" >/dev/null ||
      { echo "$name needs $dep, add it to collections.txt" >&2; exit 1; }
  done
done
# shellcheck disable=SC2086
set -- $COLLECTIONS
[ "$count" -eq "$#" ] || { echo "$count collections in the image, expected $#" >&2; exit 1; }

echo "== ansible-galaxy does not download anything"
ansible-galaxy collection install -r requirements.yml

echo "== Playbook"
cat > playbook.yml <<'EOF'
---
- name: Test
  hosts: localhost
  connection: local
  gather_facts: false
  tasks:
    - name: Write ini file
      community.general.ini_file:
        path: /tmp/test.ini
        section: test
        option: key
        value: value
        mode: "0644"

    - name: Set authorized key
      ansible.posix.authorized_key:
        user: root
        key: ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA test
EOF
ansible-playbook playbook.yml

echo "== ansible-lint"
ansible-lint playbook.yml

echo "== Tools"
node --version
npm --version
git --version
curl --version | sed -n 1p
ssh -V

echo "== License information"
for file in LICENSE NOTICE; do
  [ -s "$doc/$file" ] || { echo "$file is missing" >&2; exit 1; }
done
lines=$(($(wc -l < "$doc/sources.tsv") - 1))
packages=$(dpkg-query -W -f '.\n' | wc -l)
echo "sources.tsv: $lines components"
[ "$lines" -eq $((packages + count)) ] || { echo "sources.tsv is incomplete" >&2; exit 1; }
for package in $(dpkg-query -W -f '${Package}\n'); do
  [ -e "/usr/share/doc/$package/copyright" ] ||
    echo "::warning::Package $package has no copyright file in the image"
done
