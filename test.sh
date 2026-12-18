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

plugin() { "$kaos" plugin "$@"; }
for name in route-lab cell-studio incident-desk invoice-review work-requests shift-report; do
    plugin check "$name/manifest.scm"
    plugin install "$name/manifest.scm"
done
for spec in 'route-lab solve' 'cell-studio grow' 'incident-desk on-health'; do
    name=${spec% *}
    hook=${spec#* }
    while read -r first second; do
        plugin run "$name" "$hook" "$first" "$second"
    done < "$name/input.txt" > "$project/output"
    diff -u "$name/expected.txt" "$project/output"
done
test "$(plugin run incident-desk status api)" = clear
test "$(plugin actions incident-desk | wc -l)" -eq 2
read -r ref cents <invoice-review/input.txt
id=$(plugin run invoice-review submit "$ref" "$cents")
test "$id" = "$(plugin run invoice-review submit "$ref" "$cents")"
test "$id" = "$(plugin run invoice-review lookup "$ref")"
plugin run work-requests draft "$(cat work-requests/input.txt)" >/dev/null
plugin set shift-report team Dispatch
while IFS= read -r job; do
    plugin emit on-complete "$job" >/dev/null
done <shift-report/input.txt
plugin tick >/dev/null
plugin tick >/dev/null
for name in invoice-review work-requests shift-report; do
    plugin actions "$name" > "$project/actions"
    test "$(wc -l < "$project/actions")" -eq 1
    grep -F '"status":"pending"' "$project/actions" >/dev/null
    grep -F -f "$name/expected.txt" "$project/actions" >/dev/null
done
for name in change-impact test-shards case-reducer commit-check; do
    plugin check "$name/manifest.scm"
    plugin install "$name/manifest.scm"
done
plugin run change-impact trace core "$(cat change-impact/input.txt)" | diff -u change-impact/expected.txt -
plugin run test-shards plan 2 "$(cat test-shards/input.txt)" | diff -u test-shards/expected.txt -
plugin set commit-check prefix APP-
plugin set commit-check limit 20
plugin pipe commit-check check <commit-check/input.txt | diff -u commit-check/expected.txt -
step=$(plugin run case-reducer start "$(cat case-reducer/input.txt)")
trials=0
while [ "$step" != done ]; do
    trials=$((trials + 1))
    test "$trials" -le 50
    case "$(plugin run case-reducer candidate)" in
        *OPEN*CLOSE*) verdict=fail ;;
        *) verdict=pass ;;
    esac
    step=$(plugin run case-reducer verdict "$step" "$verdict")
done
test "$(plugin run case-reducer best)" = "$(cat case-reducer/expected.txt)"
echo "Catalog checks passed"
