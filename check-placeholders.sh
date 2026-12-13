#!/usr/bin/env bash
# Lists every unfilled {{PLACEHOLDER}} in the site.
# Usage: ./check-placeholders.sh [directory]
# Exit code 0 = nothing left to fill, 1 = placeholders remain.

set -uo pipefail

dir="${1:-$(cd "$(dirname "$0")" && pwd)}"

files=$(find "$dir" -type f \( -name '*.html' -o -name '*.xml' -o -name '*.txt' -o -name '*.css' -o -name '*.md' \) ! -name 'check-placeholders.sh')

hits=$(grep -Hno '{{[A-Z_]*}}' $files 2>/dev/null | sort -t: -k1,1 -k2,2n)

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
echo "By placeholder:"
echo "$hits" | sed 's/.*:\({{.*}}\)/\1/' | sort | uniq -c | sort -rn | sed 's/^/  /'
echo
echo "Replace them all at once, for example:"
echo "  grep -rl 'Alex Alexander' \"$dir\" | xargs sed -i 's|Alex Alexander|Your Name|g'"
exit 1
