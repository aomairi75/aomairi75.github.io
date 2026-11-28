#!/usr/bin/env bash
# Build checks for the site. Run from the repo root: bash scripts/check.sh
set -u
fail=0
expect() { [ -f "$1" ] && grep -qF -- "$2" "$1" || { echo "FAIL: $1 missing: $2"; fail=1; }; }
reject() { [ -f "$1" ] && ! grep -qF -- "$2" "$1" || { echo "FAIL: $1 has (or is missing): $2"; fail=1; }; }
count() { n=$(grep -oF -- "$2" "$1" 2>/dev/null | wc -l); [ "$n" -eq "$3" ] || { echo "FAIL: $1 has $n x '$2', want $3"; fail=1; }; }

bundle exec jekyll build -q -d _site || exit 1
bundle exec jekyll build -q --unpublished -d _site-unpub || exit 1

# Task 1
expect _site/index.html "Ahmed"

[ $fail = 0 ] && echo "All checks passed"
exit $fail
