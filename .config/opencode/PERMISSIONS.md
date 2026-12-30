# Permission System Documentation

## Overview

The permission system uses a hierarchical structure with global defaults and agent-specific overrides.

## Global Permissions (`opencode.json`)

The top-level `permission` block in `opencode.json` currently contains only:

- `task.archer: deny` and `task.rigormortis: deny` — no agent may delegate to the manual-only reviewers.

Everything else is governed by OpenCode built-in defaults plus per-agent `permission` blocks in `~/.config/opencode/agents/`.

### Built-In Defaults (OpenCode)

Unless overridden per agent, OpenCode's built-in defaults apply. Common defaults (verify against the installed version):

| Tool | Default | Description |
|------|---------|-------------|
| `read` | `allow` | Read file contents |
| `glob` | `allow` | Search for files by pattern |
| `grep` | `allow` | Search file contents |
| `list` | `allow` | List directory contents |
| `edit` | `ask` | Edit existing files |
| `bash` | `ask` | Execute shell commands |
| `task` | `ask` | Create subtasks |
| `skill` | `ask` | Use skills |
| `webfetch` | `ask` | Fetch web content |
| `websearch` | `ask` | Web search |
| `question` | `allow` | Ask user questions |
| `todowrite` | `allow` | Update todo lists |
| `external_directory` | `deny` | Access outside project |
| `doom_loop` | `deny` | Prevent infinite loops |

### Sensitive File Patterns (Per-Agent)

Sensitive-file deny patterns are defined **per agent** (in `yolo.md`, `archer.md`, `rigormortis.md`), not globally. They apply to the tools that agent uses (e.g., `read`, `edit`) and are **guardrails, not a security boundary** — they do not cover shell commands or other tools.

Patterns used:
- Environment files: `.env`, `.env.*`
- Keys/Certs: `*.pem`, `*.key`
- SSH: `**/.ssh/**`
- Secrets: `**/secrets/**`, `**/*credentials*`, `**/*password*`, `**/*secret*`
- Configs: `.git-credentials`, `.npmrc`

## Agent-Specific Permissions

Agent-specific permissions are defined in markdown files under `~/.config/opencode/agents/`.

### Yolo Agent (`yolo.md`)
- **Mode**: Primary (default agent)
- **Permissions**: Read/edit files, run build/test commands, delegate to explorer and researcher
- **Use Case**: Plans and builds in one pass
- **Restrictions**: Cannot delegate to archer, rigormortis, or any agent other than explorer/researcher; sensitive files denied
- **Subagents**: Can invoke @explorer (codebase) and @researcher (web search) only
- **Bash caveat**: Bash is auto-allowed with a short deny list (`rm -rf`, `rm -r`, `git reset --hard`, `git clean`, force push, `sudo`). These are **guardrails, not a security boundary** — they are trivially bypassable via command chaining (`echo x; rm -rf /`), flag reordering (`rm -fr`), or alternative tools (`find / -delete`). Do not rely on them to stop a malicious or injected command.

### Explorer Agent (`explorer.md`)
- **Mode**: Subagent (hidden)
- **Permissions**: Read-only (glob, grep, list)
- **Use Case**: Codebase exploration, information gathering
- **Restrictions**: Cannot modify or execute

### Researcher Agent (`researcher.md`)
- **Mode**: Subagent (hidden)
- **Permissions**: Web tools only (searxng_web_search, webfetch, ytt)
- **Use Case**: Web research, documentation lookup
- **Restrictions**: Cannot modify files or execute commands

### Archer Agent (`archer.md`)
- **Mode**: Subagent (hidden)
- **Permissions**: Read-only file access
- **Use Case**: Plan review, architectural validation, feasibility analysis
- **Restrictions**: Cannot edit, write, execute, or create subtasks
- **Invocation**: Manual only — invoked when a user explicitly requests @archer; no other agent calls it automatically

### Rigormortis Agent (`rigormortis.md`)
- **Mode**: Subagent (hidden)
- **Permissions**: Read-only file access
- **Use Case**: Build review, code quality, security validation
- **Restrictions**: Cannot edit, write, execute, or create subtasks
- **Invocation**: Manual only — invoked when a user explicitly requests @rigormortis; no other agent calls it automatically

## How to Enable Agents

1. The default agent is `yolo` (set via `default_agent` in `opencode.json`).
2. Hidden subagents (`explorer`, `researcher`, `archer`, `rigormortis`) are invoked by explicit `@name` reference.

## Permission Inheritance

### How Overrides Work
- Agent-specific permissions **override** global permissions for that agent only
- `deny` in agent overrides `allow` or `ask` in global
- `allow` in agent overrides `ask` in global  
- `ask` in agent overrides `allow` in global
- Permissions not specified in agent file inherit from global defaults

### Mode Classification
- `primary`: Main agents that can be invoked directly by users
- `subagent`: Helper agents spawned by primary agents (inherit global defaults)
- `all`: Agents that can function as either primary or subagent

## How to Override Permissions

### Option 1: Agent Markdown File (Recommended)
Add a `permission` block to the agent's markdown file:
```yaml
---
permission:
  edit: allow
  write: allow
  bash: ask
---
```
Only specify permissions that differ from global defaults.

### Option 2: Session-Level (UNIMPLEMENTED)
Session-level permission overrides are planned for future release. Do not attempt to use currently.

## Troubleshooting

### Permission Denied Errors
1. Check if the file matches a deny pattern (see Sensitive File Patterns above)
2. Verify the agent has the required permission in its markdown file
3. Look for `permission.asked` events in logs
4. Check if global default is `ask` and you need to override in agent file

### Permission Denied Errors
When a permission is denied, you'll see an error like:
```
Error: Permission denied for tool 'edit' on file 'path/to/file'
Agent cannot proceed with this action. Consider alternative approaches.
```

### Permission Asked Prompt
When permission is set to `ask`, you'll be prompted:
```
Permission requested for tool 'bash':
Command: git status
Options: [allow] [always] [reject]
```

### Debugging Permission Issues
- Run with verbose logging to see permission decision details
- Check pattern matching: patterns use glob syntax, case-sensitive
- Verify path matching: patterns match against relative paths from project root

### Pattern Matching Semantics
- **Syntax**: Glob patterns (e.g., `**/*.env`, `**/.ssh/**`)
- **Case sensitivity**: Case-sensitive on Linux/macOS, case-insensitive on Windows
- **Path matching**: Matches relative paths from project workspace root
- **`**`**: Matches zero or more directories
- **`*`**: Matches zero or more characters (not directory separators)

### Adding New Tools
1. Add to global permissions in `opencode.json`
2. Set appropriate default (`allow`, `ask`, or `deny`)
3. Override in agent files if needed

## Security Considerations

- Sensitive files are denied at the pattern level across all tools
- Execution tools (bash, task, skill) require explicit approval by default
- External directory access is globally denied (system protection)
- Subagents use global defaults (do not inherit parent agent permissions)
- Pattern matching is case-sensitive (be explicit with case variations if needed)

## Error Handling

### When Permission is Denied
- Tool execution is blocked immediately
- Error message indicates which permission was denied
- Agent can continue with alternative approaches (if possible)

### When Permission is Asked
- User must respond before tool executes
- Options: `allow` (once), `always` (for session), `reject`
- Timeout: If no response, permission is denied

## Roadmap

Planned enhancements (not yet implemented):
- [ ] MCP server-specific permission profiles
- [ ] Command allowlists for bash execution
- [ ] Time-based permission restrictions
- [ ] Permission audit logging with history
- [ ] Session-level permission overrides
- [ ] Permission validation CLI tool
