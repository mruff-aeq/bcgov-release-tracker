#!/usr/bin/env bash
#
# report-freshness-check — guard against stale GitHub run-listing responses.
#
# Usage: report-freshness-check.sh PREVIOUS_REPORT NEW_REPORT
#
# The reports' first table per repo section lists CD runs as "#NNN  env ...".
# Run numbers only ever increase, so if a section's newest run number in the
# NEW report is LOWER than in the PREVIOUS one, GitHub's eventually-consistent
# runs API returned an incomplete list (seen 2026-08-11: runs #711-#715 missing
# dropped the test boundary back two weeks and inflated the pending-PR list).
# Exit 1 in that case so CI keeps the previous good report instead.
#
# Sections are keyed by their "<!-- ... -->" marker comment; sections missing
# from either file (config changes, no-runs warnings) are skipped.
#
# Only test/prod rows count: they set the release boundary. Sandbox/dev runs
# are irrelevant, and upstream repos do delete them (2026-11-29: lear
# business-pay-cd sandbox run #70 was deleted, wedging both reports).
#
# Escape hatch: if the previous report is older than FRESHNESS_MAX_AGE_HOURS
# (default 12), skip the check. A flaky listing clears within a run or two; a
# regression that persists that long means runs were deleted upstream, and
# blocking forever would freeze the report.

set -euo pipefail

prev="$1"
new="$2"

max_runs() {
  awk '
    /^<!-- .* -->$/ { sec = $0 }
    sec != "" && /^#[0-9]+ / && ($2 == "test" || $2 == "prod") {
      n = substr($1, 2) + 0
      if (n > max[sec]) max[sec] = n
    }
    END { for (s in max) printf "%s\t%d\n", s, max[s] }
  ' "$1"
}

max_age_h="${FRESHNESS_MAX_AGE_HOURS:-12}"
# "<p>Generated: Sunday, November 29, 2026 at 4:31 AM MST</p>"
gen=$(sed -n 's|^<p>Generated: [A-Za-z]*, \(.*\)</p>$|\1|p' "$prev" | head -1 | sed 's/ at / /')
if [ -n "$gen" ]; then
  gen_ts=$(date -d "$gen" +%s 2>/dev/null \
    || date -j -f "%B %d, %Y %I:%M %p" "${gen% *}" +%s 2>/dev/null || true)
  if [ -n "$gen_ts" ] && [ $(( $(date +%s) - gen_ts )) -gt $(( max_age_h * 3600 )) ]; then
    echo "freshness check skipped: previous report ($gen) older than ${max_age_h}h" >&2
    exit 0
  fi
fi

prev_maxes=$(max_runs "$prev")
status=0

while IFS=$'\t' read -r sec newmax; do
  [ -z "$sec" ] && continue
  prevmax=$(printf '%s\n' "$prev_maxes" | awk -F'\t' -v s="$sec" '$1 == s { print $2 }')
  [ -z "$prevmax" ] && continue
  if [ "$newmax" -lt "$prevmax" ]; then
    echo "stale run listing: $sec newest run #$newmax < previous report's #$prevmax" >&2
    status=1
  fi
done <<< "$(max_runs "$new")"

exit $status
