#!/usr/bin/env bash
# Lists every unfilled placeholder in the site: {{...}}, [ADD: ...], TODO, TBD,
# FIXME, XXX, [INSERT, [PLACEHOLDER and lorem ipsum.
# Usage: ./check-placeholders.sh [directory]
# Exit code 0 = nothing left to fill, 1 = placeholders remain.

set -uo pipefail

dir="${1:-$(cd "$(dirname "$0")" && pwd)}"

# One pattern, every marker. Markers are case-sensitive on purpose: a stray
# "todo" in prose is not a placeholder, "TODO" in a draft is. The {{...}} rule
# only matches ALL-CAPS markers such as {{NAME}} or {{SITE_URL}}, so the
# templates' own Liquid tags ({{ page.title }}, {{ a.summary }}) are not hits.
pattern='\{\{[ ]*[A-Z][A-Z0-9_ ]*[ ]*\}\}|\[ADD[: ]|\bTODO\b|\bTBD\b|\bFIXME\b|\bXXX\b|\[INSERT|\bPLACEHOLDER\b|[Ll]orem ipsum'

files=$(find "$dir" -path '*/.git' -prune -o -type f \( -name '*.html' -o -name '*.xml' -o -name '*.txt' -o -name '*.css' -o -name '*.md' -o -name '*.yml' \) ! -name 'check-placeholders.sh' -print)

hits=$(grep -Eno "$pattern" $files 2>/dev/null | sort -t: -k1,1 -k2,2n)

if [ -z "$hits" ]; then
  echo "No placeholders left in $dir"
  exit 0
fi

echo "Unfilled placeholders in $dir"
echo "----------------------------------------"
echo "$hits" | while IFS= read -r line; do
  file="${line%%:*}"; rest="${line#*:}"; num="${rest%%:*}"; ph="${rest#*:}"
  printf '%-46s line %-4s %s\n' "${file#$dir/}" "$num" "$ph"
done
echo "----------------------------------------"
total=$(echo "$hits" | wc -l | tr -d ' ')
echo "Total: $total occurrence(s)"
echo
echo "By marker:"
echo "$hits" | sed -E 's/^[^:]+:[0-9]+://' | sort | uniq -c | sort -rn | sed 's/^/  /'
echo
echo "A placeholder must be filled or the paragraph removed before this ships."
exit 1
