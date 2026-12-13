#!/usr/bin/env bash
set -euo pipefail

repo_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
target_dir=${HOME:?HOME must be set}

command -v stow >/dev/null || {
    echo "GNU Stow is required. Install it with your distribution's package manager." >&2
    exit 1
}

# These packages contain /etc paths and must be deployed explicitly to /.
system_packages=(keyd ly)
skip_packages=(myshorts "${system_packages[@]}")

is_skipped() {
    local package=$1 skipped
    for skipped in "${skip_packages[@]}"; do
        [[ $package == "$skipped" ]] && return 0
    done
    return 1
}

echo "Deploying user configurations to $target_dir via GNU Stow..."
cd "$repo_dir"
for dir in */; do
    package=${dir%/}
    is_skipped "$package" && {
        echo "- Skipped: $package"
        continue
    }

    stow --target "$target_dir" --restow "$package"
    echo "✓ Linked package: $package"
done

printf '\nSystem packages were not deployed (they target /etc): keyd, ly.\n'
printf 'Deploy them explicitly after reviewing the changes:\n'
printf '  sudo stow --dir %q --target / --restow keyd ly\n' "$repo_dir"
printf 'If they were linked manually before, unlink those two /etc files first.\n'
