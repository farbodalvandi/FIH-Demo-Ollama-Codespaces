#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

package=FIH_Demo_29.3.27-ollama.1_Codespaces
archive="$package.zip"
expected_sha256=7b9eb8756915345b4a48c73fa683ee00ab1012fcb1832d77a06c60f3051f47ed
printf '%s  %s\n' "$expected_sha256" "$archive" | sha256sum --check --status

if [[ ! -d "$package" ]]; then
    staging=$(mktemp -d .fih-extract.XXXXXXXX)
    trap 'rm -rf -- "$staging"' EXIT
    python3 -m zipfile -e "$archive" "$staging"
    test -f "$staging/$package/.devcontainer/start.sh"
    mv -- "$staging/$package" "$package"
fi

bash "$package/.devcontainer/start.sh"
