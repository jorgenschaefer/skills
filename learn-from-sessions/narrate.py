"""Print a Claude Code session log as a readable conversation.

Usage: python3 narrate.py ~/.claude/projects/<project>/<session>.jsonl

User and assistant text is printed in full. Tool calls and tool results are
shortened to one line each. What a subagent did is printed where the session
got its result, indented. A subagent's log is in <session>/subagents/; logs no
tool result points to are printed at the end.
"""

import json
import os
import sys


def one_line(text, limit):
    return str(text)[:limit].replace("\n", " | ")


def subagent_logs(path):
    directory = os.path.join(path[: -len(".jsonl")], "subagents")
    if not os.path.isdir(directory):
        return {}
    return {
        name[len("agent-") : -len(".jsonl")]: os.path.join(directory, name)
        for name in sorted(os.listdir(directory))
        if name.startswith("agent-") and name.endswith(".jsonl")
    }


def agent_type(log):
    try:
        with open(log[: -len(".jsonl")] + ".meta.json") as meta:
            return json.load(meta).get("agentType", "")
    except (OSError, json.JSONDecodeError):
        return ""


def narrate(path, logs, printed, indent):
    def say(*parts):
        print(indent + " ".join(str(part) for part in parts).replace("\n", "\n" + indent))

    with open(path) as log:
        for line in log:
            try:
                entry = json.loads(line)
            except json.JSONDecodeError:
                continue
            kind = entry.get("type")
            content = (entry.get("message") or {}).get("content")
            if kind == "user":
                if isinstance(content, str):
                    say("USER:", content)
                    continue
                for block in content or []:
                    if block.get("type") == "text":
                        say("USER:", block["text"])
                    elif block.get("type") == "tool_result":
                        result = block.get("content")
                        if isinstance(result, list):
                            result = " ".join(
                                part.get("text", "")
                                for part in result
                                if isinstance(part, dict)
                            )
                        say("  RESULT:", one_line(result, 300))
                agent = entry.get("toolUseResult")
                agent = agent.get("agentId") if isinstance(agent, dict) else None
                if agent in logs and agent not in printed:
                    subagent(agent, logs, printed, indent)
            elif kind == "assistant":
                for block in content or []:
                    if block.get("type") == "text":
                        say("ASSISTANT:", block["text"])
                    elif block.get("type") == "tool_use":
                        say("  TOOL", block["name"], one_line(json.dumps(block["input"]), 400))


def subagent(agent, logs, printed, indent):
    printed.add(agent)
    print(f"{indent}  SUBAGENT {agent} {agent_type(logs[agent])}".rstrip())
    narrate(logs[agent], logs, printed, indent + "    ")
    print(f"{indent}  END SUBAGENT {agent}")


def main(path):
    logs = subagent_logs(path)
    printed = set()
    narrate(path, logs, printed, "")
    for agent in logs:
        if agent not in printed:
            subagent(agent, logs, printed, "")


if __name__ == "__main__":
    main(sys.argv[1])
