#!/usr/bin/env bash
# Finds the newest stable release of every collection in collections.txt that
# supports the given ansible-core version. Only GitHub is queried.
#
# Usage:  scripts/resolve-collections.sh 2.20.1
# Output: ansible-collections/ansible.posix@2.2.2 ansible-collections/...@...
set -euo pipefail

core=${1:?Usage: $0 <ansible-core version>}
core=${core#*:}          # strip the Debian epoch
core=${core%%[-+~]*}     # strip the package revision (2.20.1-1 -> 2.20.1)
list="$(dirname "$0")/../collections.txt"

# lowest A B -> the lower of the two versions
lowest() { printf '%s\n%s\n' "$1" "$2" | sort -V | sed -n 1p; }

# supported ">=2.19.0,<2.23" -> success if $core meets all conditions
supported() {
  local cond want
  for cond in ${1//,/ }; do
    want=${cond#"${cond%%[0-9]*}"}
    case $cond in
      '>='*) [ "$(lowest "$core" "$want")" = "$want" ] ;;
      '<='*) [ "$(lowest "$core" "$want")" = "$core" ] ;;
      '!='*) [ "$core" != "$want" ] ;;
      '=='*) [ "$core" = "$want" ] ;;
      '>'*)  [ "$core" != "$want" ] && [ "$(lowest "$core" "$want")" = "$want" ] ;;
      '<'*)  [ "$core" != "$want" ] && [ "$(lowest "$core" "$want")" = "$core" ] ;;
      *)     echo "Unknown condition: $cond" >&2; false ;;
    esac || return 1
  done
}

result=()
while read -r repo _; do
  case $repo in ''|'#'*) continue ;; esac

  tags=$(git ls-remote --tags --refs "https://github.com/$repo.git" |
    sed 's#.*refs/tags/##' | grep -E '^[0-9]+\.[0-9]+\.[0-9]+$') ||
    { echo "$repo: no releases found on GitHub" >&2; exit 1; }

  # The newest release of every major version, highest first
  mapfile -t candidates < <(sort -V <<<"$tags" |
    awk -F. '{ newest[$1] = $0 } END { for (m in newest) print newest[m] }' | sort -rV)

  found=
  for tag in "${candidates[@]}"; do
    runtime=$(curl -fsSL --retry 3 "https://raw.githubusercontent.com/$repo/$tag/meta/runtime.yml")
    requires=$(sed -n 's/^requires_ansible:[[:space:]]*//p' <<<"$runtime" | sed 's/#.*//' | tr -d "\"' \r")
    if supported "$requires"; then
      found=$tag
      break
    fi
    echo "$repo $tag requires ansible-core $requires, the image has $core" >&2
  done
  [ -n "$found" ] || { echo "$repo: no release supports ansible-core $core" >&2; exit 1; }
  result+=("$repo@$found")
done < "$list"

[ "${#result[@]}" -gt 0 ] || { echo "collections.txt contains no collections" >&2; exit 1; }
echo "${result[*]}"
