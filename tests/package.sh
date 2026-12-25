#!/usr/bin/env bash
## Builds `Plainsong.zip`, installs it as a user does, and tests the result. The release publishes the same file.
set -euo pipefail
cd "$(dirname "$0")/.."

python3 -m zipfile -c Plainsong.zip src/Plainsong

user=$(mktemp -d)
cp Plainsong.zip "$user"
cat > "$user/.vale.ini" <<'INI'
StylesPath = styles
MinAlertLevel = suggestion
Packages = Plainsong.zip

[*.md]
BasedOnStyles = Plainsong
INI
printf '# Boats\n\nOne boat leaves. Two stay. The rain comes in. Nobody minds that much. We wait.\n' > "$user/long.md"
printf '# Boats\n\nOne boat leaves.\n' > "$user/clean.md"

fail() {
  printf '%s\nFAIL %s\n' "$2" "$1"
  exit 1
}

## `--no-global` ignores the styles and the settings that this computer already has.
lint() (cd "$user" && vale --no-global --output=line "$@" 2>&1)

output=$(lint sync && diff -r src/Plainsong "$user/styles/Plainsong" 2>&1) || fail package_installs_every_file "$output"
echo "pass package_installs_every_file"

## Vale fails here when the rule is an error, and the finding is what matters.
output=$(lint long.md) || true
[[ $output == *Plainsong.Fermata* ]] || fail package_flags_a_long_paragraph "$output"
echo "pass package_flags_a_long_paragraph"

output=$(lint clean.md) && [[ -z $output ]] || fail package_passes_clean_text "$output"
echo "pass package_passes_clean_text"
