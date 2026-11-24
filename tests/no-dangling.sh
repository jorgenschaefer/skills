#!/usr/bin/env bash
#
# The test that live instructions point at things that exist.
#
#   tests/no-dangling.sh
#
# A sentence that sends an agent to something that is gone does not fail. The
# agent reads nothing, carries on, and the instruction that was supposed to
# bind it silently does not. Renaming a skill, or a file beside one, leaves
# such sentences behind.
#
# Scoped to what an agent is told to do: every Markdown file in a skill's
# directory, and README.md. Four kinds of reference are checked:
#
# - `/name`: a skill. Its directory must hold a SKILL.md.
# - `FILE.md` with no directory: a file the skill reads from its own
#   directory, such as `REVIEW.md`. A skill installs alone and sees only its
#   own directory, so a file two skills need is copied into each. A name that
#   is a file in some skill's directory must be in this one too. Other names,
#   such as `CLAUDE.md`, are the developer's files.
# - `dir/file`: a path, checked only in README.md. In a skill, a path is in
#   the developer's project, such as `src/db/schema.ts`, and nothing here
#   can say whether it is right. README.md is about this repository, but it
#   also names project files when it says what a skill does. So a path there
#   must exist here, or be named by a skill.
# - `name.sh`: a script, at the root or beside the document.
#
# Sections are not checked. A section a document names belongs to a document
# the skill writes or reads; which one it means is often nowhere stated, and
# grepping for it would fire on every heading in the repository. Those are
# read by a person.

set -uo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "$HERE/.." && pwd)"

# shellcheck source=lib.sh
. "$HERE/lib.sh"

skill_docs=()
while IFS= read -r skill; do
  for f in "$(dirname "$skill")"/*.md; do skill_docs+=("$f"); done
done < <(find "$ROOT" -mindepth 2 -maxdepth 2 -name SKILL.md | sort)

# The names of the files that live beside some skill. Only these are checked
# when a document names them without a directory.
skill_files="$(for f in "${skill_docs[@]}"; do basename "$f"; done | sort -u)"

dangling="" docs=0 refs=0

named_by_a_skill() { grep -qF -- "$1" "${skill_docs[@]}"; }

for doc in "${skill_docs[@]}" "$ROOT/README.md"; do
  docs=$((docs + 1))
  from="${doc#"$ROOT"/}"
  in_skill=false
  [ -f "$(dirname "$doc")/SKILL.md" ] && in_skill=true

  # shellcheck disable=SC2016 # the backticks are Markdown's, matched literally
  while IFS= read -r ref; do
    [ -n "$ref" ] || continue
    # `changes/` and `docs/adr/NNNN-<slug>.md` are shapes, not references: a
    # trailing slash or a placeholder means the document describes a path
    # rather than sending a reader to one.
    case "$ref" in */|*NN*|*'<'*) continue ;; esac
    case "$ref" in
      /*)
        refs=$((refs + 1))
        [ -f "$ROOT$ref/SKILL.md" ] || dangling+="$from -> $ref (no such skill)"$'\n' ;;
      */*)
        $in_skill && continue
        refs=$((refs + 1))
        [ -e "$ROOT/$ref" ] || named_by_a_skill "$ref" \
          || dangling+="$from -> $ref (not here, and no skill names it)"$'\n' ;;
      *.sh)
        refs=$((refs + 1))
        [ -f "$ROOT/$ref" ] || [ -f "$(dirname "$doc")/$ref" ] \
          || dangling+="$from -> $ref (no such script)"$'\n' ;;
      *)
        $in_skill || continue
        grep -qxF -- "$ref" <<<"$skill_files" || continue
        refs=$((refs + 1))
        [ -f "$(dirname "$doc")/$ref" ] \
          || dangling+="$from -> $ref (not in this skill's directory)"$'\n' ;;
    esac
  done < <(grep -o '`/[a-z][a-z0-9-]*`\|`[A-Za-z0-9_.-]*/[A-Za-z0-9_./-]*`\|`\.\{0,1\}/\{0,1\}[a-z][a-z0-9-]*\.sh`\|`[A-Z][A-Z0-9_-]*\.md`' "$doc" \
             | tr -d '`' | sed 's|^\./||' | sort -u)
done

if [ -z "$dangling" ]; then
  ok "no live instruction points at something that is not there"
else bad "no live instruction points at something that is not there" "$dangling"; fi

# The check above is "no failures found", which is what an empty tree also
# looks like.
expect_counted "$docs" "documents"
expect_counted "$refs" "references"

finish
