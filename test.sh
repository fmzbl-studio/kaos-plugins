#!/bin/sh
set -eu
cd "$(dirname "$0")"
kaos=${KAOS:-kaos}
project=$(mktemp -d)
trap 'rm -rf "$project"' EXIT
export KAOS_PLEROMA="$project"
for name in log-alerts number-lines task-list credit-budget; do
    file="$name/manifest.scm"
    "$kaos" plugin check "$file"
    if [ "$name" = credit-budget ]; then
        while IFS= read -r cents; do
            "$kaos" plugin try "$file" gate-charge sample "$cents"
        done < "$name/input.txt" > "$project/output"
    else
        "$kaos" plugin remove "$name"
        "$kaos" plugin install "$file"
        "$kaos" plugin pipe "$name" run < "$name/input.txt" > "$project/output"
    fi
    diff -u "$name/expected.txt" "$project/output"
done
"$kaos" plugin emit on-build kaos passed > "$project/output"
printf 'kaos build passed\n' | diff -u - "$project/output"
