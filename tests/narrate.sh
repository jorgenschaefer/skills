#!/usr/bin/env bash
#
# The test that learn-from-sessions/narrate.py shows what subagents did.
#
#   tests/narrate.sh
#
# A subagent's log is a file of its own, under <session>/subagents/, and every
# line in it is marked isSidechain. The main session holds only the start of
# the subagent's report. If narrate.py misses those files, it does not fail:
# it prints less, and nobody notices that the reviews and tries are gone.

set -uo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "$HERE/.." && pwd)"

# shellcheck source=lib.sh
. "$HERE/lib.sh"

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
mkdir -p "$work/s/subagents"

cat >"$work/s.jsonl" <<'EOF'
{"type":"user","message":{"content":"please review"}}
{"type":"assistant","message":{"content":[{"type":"tool_use","id":"t1","name":"Agent","input":{"prompt":"review it"}}]}}
{"type":"user","message":{"content":[{"type":"tool_result","tool_use_id":"t1","content":"short report"}]},"toolUseResult":{"agentId":"a1"}}
{"type":"assistant","message":{"content":[{"type":"text","text":"main goes on"}]}}
EOF
cat >"$work/s/subagents/agent-a1.jsonl" <<'EOF'
{"type":"user","isSidechain":true,"message":{"content":"review it"}}
{"type":"assistant","isSidechain":true,"message":{"content":[{"type":"text","text":"found a bug"}]}}
EOF
printf '{"agentType":"general-purpose"}\n' >"$work/s/subagents/agent-a1.meta.json"
cat >"$work/s/subagents/agent-a2.jsonl" <<'EOF'
{"type":"assistant","isSidechain":true,"message":{"content":[{"type":"text","text":"nobody linked me"}]}}
EOF

out="$(python3 "$ROOT/learn-from-sessions/narrate.py" "$work/s.jsonl" 2>&1)"

if printf '%s\n' "$out" | grep -q '^    ASSISTANT: found a bug$'; then
  ok "a subagent's turns are printed, indented"
else bad "a subagent's turns are printed, indented" "$out"; fi

expected="  RESULT: short report
  SUBAGENT a1 general-purpose
    ASSISTANT: found a bug
ASSISTANT: main goes on
  SUBAGENT a2
    ASSISTANT: nobody linked me"
if [ "$(printf '%s\n' "$out" | grep -E 'RESULT|SUBAGENT a|ASSISTANT' | grep -v 'END SUBAGENT')" = "$expected" ]; then
  ok "a subagent is printed after its result, an unlinked one at the end"
else bad "a subagent is printed after its result, an unlinked one at the end" "$out"; fi

if python3 "$ROOT/learn-from-sessions/narrate.py" "$work/s/subagents/agent-a1.jsonl" | grep -q '^ASSISTANT: found a bug$'; then
  ok "a subagent log given on its own is printed"
else bad "a subagent log given on its own is printed"; fi

finish
