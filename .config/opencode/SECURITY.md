# Security Documentation

## Overview

This document describes the security measures implemented in the OpenCode configuration, including file access permissions, SSRF protection, input validation, and secure plugin architecture.

## File Access Permissions

### Overview

Sensitive-file deny patterns are defined **per agent** in the agent markdown files (`yolo.md`, `archer.md`, `rigormortis.md`), not in `opencode.json`. They apply to the `read` and `edit` tools for those agents. They are **guardrails, not a security boundary** — they do not cover shell commands, `grep`, or other tools.

### Pattern Syntax

- `**/` - Matches any directory depth
- `*` - Matches any characters within a filename
- `?` - Matches a single character

### Protected File Categories

| Category | Patterns | Purpose |
|----------|----------|---------|
| Environment files | `**/.env*`, `**/*.env` | Prevent exposure of environment variables and secrets |
| Certificate/Key files | `**/*.pem`, `**/*.key`, `**/*.p12`, `**/*.pfx`, `**/*.crt`, `**/*.cer` | Protect private keys and certificates |
| SSH directory | `**/.ssh/**` | Protect SSH keys and configuration |
| Secrets directory | `**/secrets/**` | Protect dedicated secrets storage |
| Auth tokens | `**/.git-credentials`, `**/.npmrc`, `**/.docker/config.json`, `**/auth.json` | Protect authentication credentials |
| Sensitive filenames | `**/*credentials*`, `**/*password*`, `**/*secret*` | Catch files with sensitive names |

### Configuration Example

```yaml
# In an agent markdown frontmatter (e.g., agents/yolo.md)
permission:
  read:
    "*": allow
    "**/.env": deny
    "**/*.pem": deny
    "**/.ssh/**": deny
    "**/auth.json": deny
```

Because these are per-agent and tool-specific, an agent with `bash: allow` can still read sensitive files via shell commands. Treat these patterns as a convenience guardrail, not a security control.

## SSRF Protection

### Threat Model

The plugin system protects against Server-Side Request Forgery (SSRF) attacks where an attacker might attempt to:

1. Access internal services (e.g., `http://localhost:8080`, `http://127.0.0.1:3000`)
2. Access cloud provider metadata services (e.g., `http://169.254.169.254`)
3. Access private network resources (e.g., `http://10.0.0.1`, `http://192.168.1.1`)

### Protection Mechanisms

Both plugins (`ytt.mjs` and `searxng.mjs`) implement comprehensive SSRF protection:

1. **IP Address Validation**: All IP addresses are checked against known dangerous ranges:
   - RFC1918 private ranges: `10.0.0.0/8`, `172.16.0.0/12`, `192.168.0.0/16`
   - Loopback: `127.0.0.0/8`
   - Link-local: `169.254.0.0/16`
   - Note: `0.0.0.0/8` is excluded by design as it is reserved for "this network"

2. **IPv6 Private Ranges**:
   - Unique Local Addresses: `fc00::/7`
   - Note: Link-Local (`fe80::/10`) and Site-Local (`fec0::/10`) ranges are not currently enforced by the implementation
   - IPv6 Loopback: `::1/128`
   - Note: IPv4-mapped IPv6 (`::ffff:0:0/96`) is not currently enforced by the implementation

3. **DNS Resolution Checks**: Hostnames are resolved to IP addresses and validated

4. **Fail-Closed on DNS Errors**: If DNS resolution fails, the request is blocked (returns `false`)

5. **Explicit Localhost Allowance**: `localhost` and `127.0.0.1` are explicitly allowed for local services

### Protected Endpoints

| Plugin | Endpoint | Protected | Reason |
|--------|----------|-----------|--------|
| `ytt` | `https://yewtu.be` | Yes | Uses `isInternalIP()` for SSRF protection |
| `searxng` | `http://localhost:49217` | Yes | Explicit localhost check with SSRF validation |

## Input Validation

### URL Validation

- Maximum length: 512 characters
- Only `https` scheme allowed
- Must be from valid YouTube domains: `youtube.com`, `www.youtube.com`, `youtu.be`, `yewtu.be`, `www.yewtu.be`
- Video ID: Must be exactly 11 alphanumeric characters

### Language Code Validation

- Must be 2-letter lowercase ISO 639-1 code
- Optional region code: hyphen followed by 2+ uppercase letters (e.g., `pt-BR`)
- Valid codes: Checked against `VALID_LANG_CODES` whitelist

### Search Query Validation

- Maximum length: 1000 characters
- Must be non-empty string

## Agent Architecture

### Agent Roles and Separation

The system uses a minimal agent architecture:

| Agent | Role | Permissions | Delegation |
|-------|------|-------------|------------|
| @yolo | Plan + build (default) | Read/edit, build/test commands | explorer, researcher only |
| @explorer | Code exploration | Read-only | None |
| @researcher | Web research | Web tools only | None |
| @archer | Plan review (manual only) | Read-only | None |
| @rigormortis | Build review (manual only) | Read-only | None |

### Delegation Policy

- `yolo` may automatically delegate only to `explorer` and `researcher`.
- `archer` and `rigormortis` are hidden, read-only reviewers invoked only when a user explicitly requests them (e.g., `@archer`, `@rigormortis`). No agent calls them automatically; the global `permission.task` block denies delegation to both.

### Plugin Loading

Plugins are loaded through `plugins/index.mjs` which:

1. Imports all plugin factories
2. Invokes each factory to get hooks objects
3. Validates hooks shape (must have `tool?: object`)
4. Detects and rejects duplicate tool names
5. Aggregates tools into a single hooks object

### Duplicate Tool Detection

If two plugins export tools with the same name, an error is thrown with a clear message indicating which plugin registered the tool first.

### Hook Validation

Each plugin must return an object with the following shape:
```javascript
{
  tool: {
    toolName: toolDefinition
  }
}
```

The `tool` property is optional. If present, it must be an object.

## Error Handling

### SSRF Violations

- Error message: `"Invalid YouTube URL - must be from youtube.com or youtu.be"` (or similar for searxng)
- HTTP status: N/A (plugin error)
- Action: Request rejected

### Input Validation Failures

- Error message: Descriptive validation error
- HTTP status: N/A (plugin error)
- Action: Request rejected

### DNS Resolution Failures

- Error message: `"Invalid YouTube URL - must be from youtube.com or youtu.be"`
- Action: Request rejected (fail-closed)

## Known Limitations

1. **DNS Rebinding**: The current implementation does not mitigate DNS rebinding attacks. Users should ensure their DNS resolver is secure.

2. **Rate Limiting**: No rate limiting is implemented. Plugins do not track request frequency.

3. **Logging**: Minimal logging is performed. SSRF detection events are not explicitly logged.

4. **Timeouts**: 
   - yt-dlp version check: 5 seconds
   - yt-dlp subtitle download: 30 seconds
   - No explicit timeout on fetch requests (relies on `context.abort`)

## Security Contact

For security concerns or vulnerability disclosures, please contact the project maintainers.

## Version History

| Version | Date | Changes |
|---------|------|---------|
| 1.0.0 | 2026-02-24 | Initial release with SSRF protection, input validation, and duplicate tool detection |
