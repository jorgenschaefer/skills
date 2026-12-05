#!/usr/bin/env bash
#
# Find files in different modules that keep changing in the same commits.
#
#   co-change.sh [max-files] [depth]
#
# max-files: a commit that touches more files than this is left out, as a
#            rename or a sweep touches everything and says nothing (default 15).
# depth:     how many path parts name a module, such as src/einheiten for 2
#            (default 2).
#
# Prints the module pairs first, then the file pairs, each with the number of
# commits they share. Only files that still exist, only pairs seen twice or
# more. Docs, change files, Markdown and lock files are left out.

set -euo pipefail

MAX="${1:-15}"
DEPTH="${2:-2}"

git log --no-merges --name-only --format='@%h' -- . \
  ':(exclude)docs' ':(exclude)changes' ':(exclude)*.md' \
  ':(exclude)package-lock.json' ':(exclude)*.lock' |
  while IFS= read -r line; do
    if [[ "$line" == @* || -z "$line" || -e "$line" ]]; then
      printf '%s\n' "$line"
    fi
  done |
  awk -v max="$MAX" -v depth="$DEPTH" '
    function module(f,   n, p, i, m) {
      n = split(f, p, "/")
      if (n - 1 < depth) depth_here = n - 1; else depth_here = depth
      if (depth_here < 1) return "."
      m = p[1]
      for (i = 2; i <= depth_here; i++) m = m "/" p[i]
      return m
    }
    function flush(   i, j, a, b, t, ma, mb, seen) {
      if (nf >= 2 && nf <= max) {
        for (i = 1; i <= nf; i++) for (j = i + 1; j <= nf; j++) {
          a = files[i]; b = files[j]
          ma = module(a); mb = module(b)
          if (ma == mb) continue
          if (a > b) { t = a; a = b; b = t }
          pair[a "  " b]++
          if (ma > mb) { t = ma; ma = mb; mb = t }
          if (!((ma "  " mb) in seen)) { seen[ma "  " mb] = 1; mpair[ma "  " mb]++ }
        }
      }
      nf = 0
    }
    /^@/ { flush(); next }
    NF { files[++nf] = $0 }
    END {
      flush()
      print "== module pairs (commits) =="
      for (p in mpair) if (mpair[p] >= 2) print mpair[p] "  " p | "sort -rn"
      close("sort -rn")
      print ""
      print "== file pairs (commits) =="
      for (p in pair) if (pair[p] >= 2) print pair[p] "  " p | "sort -rn"
      close("sort -rn")
    }'
