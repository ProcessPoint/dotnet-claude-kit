#!/usr/bin/env bash
# SessionStart Rules Pointer — Surface the kit's rules without manual copying
#
# Claude Code plugins cannot ship always-loaded context: a CLAUDE.md at the plugin
# root is not read as project context, and plugin.json has no field for rules. The
# only plugin-native way to put something in front of Claude every session is a
# SessionStart hook that emits hookSpecificOutput.additionalContext — so that is
# what this does, replacing the "copy .claude/rules/ into your project" step the
# README used to ask for.
#
# It emits a pointer, not the rules themselves: all ten files total ~600 lines,
# which would cost 7-8k tokens in every session of every .NET project. The pointer
# carries the file list plus the handful of defaults violated most often, and
# Claude reads the specific file when the work calls for it.
#
# Stays silent outside .NET projects — the rules are C#/EF Core specific and would
# be noise in any other codebase. Any failure exits 0 without output: a broken
# pointer must never block a session from starting.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)" || exit 0
PLUGIN_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)" || exit 0
RULES_DIR="${PLUGIN_ROOT}/.claude/rules"

[[ -d "$RULES_DIR" ]] || exit 0

# Detect a .NET project. -quit stops at the first hit so this stays cheap even in
# a large tree; depth 3 covers the conventional src/<Project>/<Project>.csproj.
found=$(find . -maxdepth 3 \
  \( -name node_modules -o -name bin -o -name obj -o -name .git \) -prune -o \
  \( -name '*.csproj' -o -name '*.sln' -o -name '*.slnx' -o -name '*.fsproj' \) \
  -print -quit 2>/dev/null) || exit 0

[[ -n "$found" ]] || exit 0

read -r -d '' CONTEXT <<EOF || true
<dotnet-claude-kit-rules>
This is a .NET project with dotnet-claude-kit active. The kit ships ten rule files
that override your defaults. They are short and prescriptive — read the matching
file BEFORE the work it governs, using this path:

  ${RULES_DIR}/

  architecture.md   layer boundaries, no repository over EF Core, IEndpointGroup
  coding-style.md   C# 14 conventions, file-scoped namespaces, sealed, records
  error-handling.md Result pattern, ProblemDetails, exception boundaries
  performance.md    CancellationToken, TimeProvider, HybridCache, compiled queries
  security.md       secrets, parameterized SQL, explicit [Authorize], CORS
  testing.md        integration-first, Testcontainers, no in-memory database
  packages.md       never hardcode versions, central package management
  git-workflow.md   conventional commits, atomic commits, no force-push to main
  hooks.md          never bypass hooks with --no-verify
  agents.md         MCP tools before file reading, subagent routing, model selection

These four are violated most often — apply them without reading anything first:
TimeProvider over DateTime.Now/UtcNow; no repository pattern wrapping EF Core;
no in-memory database in tests (Testcontainers instead); never write a NuGet
version from memory.
</dotnet-claude-kit-rules>
EOF

escape_for_json() {
  local s="$1"
  s="${s//\\/\\\\}"
  s="${s//\"/\\\"}"
  s="${s//$'\n'/\\n}"
  s="${s//$'\r'/\\r}"
  s="${s//$'\t'/\\t}"
  printf '%s' "$s"
}

escaped=$(escape_for_json "$CONTEXT")

# Cursor consumes additional_context (snake_case); Claude Code consumes the nested
# hookSpecificOutput.additionalContext. Claude Code reads both without deduplicating,
# so emit exactly one of them.
if [[ -n "${CURSOR_PLUGIN_ROOT:-}" ]]; then
  printf '{\n  "additional_context": "%s"\n}\n' "$escaped"
else
  printf '{\n  "hookSpecificOutput": {\n    "hookEventName": "SessionStart",\n    "additionalContext": "%s"\n  }\n}\n' "$escaped"
fi
