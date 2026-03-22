# Agent Memory Bootstrap

**Version:** 1.0.0  
**Created:** 2026-03-22  
**Purpose:** Extract and inject file organization knowledge into AI agents

---

## What Is This?

A system to give new AI agents the file structure knowledge that senior agents learn over time through experience.

### The Problem

When you create a new AI agent:
- They don't know WHERE to save information
- They create random files: `notes.md`, `temp-info.md`, `github-stuff.md`
- They duplicate information across multiple files
- They can't find things later

This happens because file organization is learned behavior, not innate knowledge.

### The Solution

Extract the mental model from experienced agents → Package as injectable knowledge → Bootstrap new agents instantly.

**Result:** New agents start with weeks of organizational experience on day 1.

---

## Quick Start

```bash
# Clone this repository
git clone https://github.com/Diomede81/agent-memory-bootstrap.git
cd agent-memory-bootstrap

# Bootstrap a new agent
./scripts/bootstrap-agent.sh <agent-name>

# Example:
./scripts/bootstrap-agent.sh sophia
```

This creates a complete memory structure in the agent's workspace with:
- Decision trees for categorizing information
- File type templates (README, tools, config, etc.)
- Worked examples of good vs bad patterns
- Quick reference guides

---

## What Gets Injected

### 1. Mental Model (`knowledge/memory-structure-knowledge.md`)
- **Decision tree:** Where to save each type of information
- **File type mapping:** README vs tools vs config vs infrastructure
- **Pattern recognition:** 15 real-world examples
- **Anti-patterns:** What NOT to do
- **Checklist:** Steps before saving anything

### 2. Templates (`templates/`)
- Example project structure
- Infrastructure service template
- Daily log template
- Quick reference guide

### 3. Scripts (`scripts/`)
- `bootstrap-agent.sh` - One-command setup
- Verification and testing scripts

---

## Directory Structure

```
agent-memory-bootstrap/
├── README.md                          ← This file
├── knowledge/
│   ├── memory-structure-knowledge.md  ← Core mental model (8.4KB)
│   └── injection-guide.md             ← How to use this system
├── templates/
│   ├── project/                       ← Example project structure
│   │   ├── README.md
│   │   ├── tools.md
│   │   ├── config.md
│   │   ├── infrastructure.md
│   │   └── changelog.md
│   ├── infrastructure.md              ← Service template
│   ├── daily-log.md                   ← Daily log template
│   └── INDEX.md                       ← Master lookup template
├── scripts/
│   ├── bootstrap-agent.sh             ← Main bootstrap script
│   └── verify-structure.sh            ← Test agent workspace
└── CHANGELOG.md                       ← Version history
```

---

## Usage Examples

### Bootstrap New Agent

```bash
# Create complete memory structure for agent "sophia"
./scripts/bootstrap-agent.sh sophia

# Creates:
# ~/.openclaw/workspace-sophia/memory/
# ├── INDEX.md
# ├── _HOW-TO-SAVE-INFORMATION.md
# ├── reference/
# │   └── memory-structure-knowledge.md
# ├── projects/
# │   └── _EXAMPLE-PROJECT/
# ├── infrastructure/
# └── 2026-03-22.md
```

### Add to Existing Agent

```bash
# If agent workspace already exists, just copy knowledge files
cp knowledge/memory-structure-knowledge.md ~/.openclaw/workspace-existing-agent/memory/reference/
cp templates/INDEX.md ~/.openclaw/workspace-existing-agent/memory/
```

### Verify Installation

```bash
# Check if structure was created correctly
./scripts/verify-structure.sh sophia
```

---

## Core Principles

### 1. Canonical Locations
> Every fact has ONE canonical home. Everything else is a pointer.

**Anti-Pattern:**
```
❌ memory/2026-03-22.md: "GitHub token is ghp_xxxx"
❌ memory/projects/app/README.md: "GitHub token is ghp_xxxx"
```

**Correct:**
```
✅ memory/infrastructure/github.md: "Token: ghp_xxxx" (CANONICAL)
✅ memory/2026-03-22.md: "Updated GitHub token → see infrastructure/github.md" (POINTER)
```

### 2. Decision Tree

```
Is it about a SPECIFIC PROJECT?
├─ YES → memory/projects/{project}/
│   ├─ Overview/status → README.md
│   ├─ Commands/scripts → tools.md
│   ├─ Credentials/ports → config.md
│   ├─ Servers/databases → infrastructure.md
│   └─ Changes/updates → changelog.md
│
└─ NO → Is it INFRASTRUCTURE (cross-cutting)?
    ├─ YES → memory/infrastructure/{service}.md
    └─ NO → Is it DAILY EVENT?
        └─ YES → memory/YYYY-MM-DD.md (with pointers!)
```

### 3. File Type Mapping

| Information Type | File |
|-----------------|------|
| Overview, status, what is it | README.md |
| Commands, scripts, deployment | tools.md |
| Credentials, API keys, ports | config.md |
| Servers, databases, architecture | infrastructure.md |
| Changes, updates, timeline | changelog.md |
| Team, contacts | team.md |

---

## What This Solves

✅ New agents know WHERE to save information  
✅ Consistent file structure across all agents  
✅ Canonical locations vs pointers enforced  
✅ Reduced "where do I put this?" questions  
✅ Agents start with weeks of organizational experience  

---

## What This Doesn't Solve

❌ Can't automate judgment (is this worth saving?)  
❌ Can't force discipline (actually following rules)  
❌ Can't replace practice (pattern recognition improves over time)  

**Mitigation:** Feedback loop systems + senior agent mentoring

---

## Integration

### With MEMORY.md

Add to agent's MEMORY.md:

```markdown
## Memory Structure

**CRITICAL:** Before saving ANY information, check the decision tree.

1. Quick guide: `memory/_HOW-TO-SAVE-INFORMATION.md`
2. Full details: `memory/reference/memory-structure-knowledge.md`
3. Examples: `memory/projects/_EXAMPLE-PROJECT/`

**Rule:** Every fact has ONE canonical home. Daily logs are pointers.
```

### With AGENTS.md

Add to checklist:

```markdown
### Before Saving New Information
- [ ] Check memory/reference/memory-structure-knowledge.md
- [ ] Search if info already exists (grep)
- [ ] Determine canonical location
- [ ] Save to canonical location
- [ ] Create pointer in daily log
- [ ] Update INDEX.md if new project
```

---

## Versioning

**v1.0.0 (2026-03-22)** - Initial release
- Core mental model extracted
- Bootstrap script created
- Templates and examples
- Documentation

See [CHANGELOG.md](CHANGELOG.md) for version history.

---

## Contributing

To improve this system:

1. Fork the repository
2. Add new patterns to `knowledge/memory-structure-knowledge.md`
3. Create new templates in `templates/`
4. Submit pull request

### Adding New Patterns

When you discover a new organizational pattern:

```markdown
## Example: {New Pattern Name}

**Information:** "{What info was saved}"

**Decision Process:**
1. {Step 1}
2. {Step 2}
3. Save to: `memory/{location}`

**Action:**
```bash
{Commands used}
```
```

---

## Testing

Run bootstrap on a test agent:

```bash
./scripts/bootstrap-agent.sh test-agent
ls -la ~/.openclaw/workspace-test-agent/memory/
grep "decision tree" ~/.openclaw/workspace-test-agent/memory/reference/memory-structure-knowledge.md
```

---

## License

MIT License - See LICENSE file

---

## Credits

Extracted from operational experience with Max agent (2 months, January-March 2026).

**Maintainer:** Luca Licata  
**GitHub:** https://github.com/Diomede81/agent-memory-bootstrap

## Session Context Capture

To enable 90%+ continuity between sessions (instead of 70%), use **session context capture** at the end of each significant work session.

### Quick Guide

At end of session, add to `memory/YYYY-MM-DD.md`:

```markdown
## Session Context - YYYY-MM-DD

**Main Focus:** [What we worked on - 1 sentence]

**How We Got Here:**
1. Started with X
2. Led to Y
3. You pushed back on Z
4. Final approach

**Key Decisions & Reasoning:**
- **Decision:** Why we chose this

**What's Ready:** ✅ [completed items]
**What's Designed:** [planned items]
**What Might Matter Tomorrow:** [options - your call]

**Session Stats:** Duration, GitHub activity, files
**Tomorrow's Pickup:** [expected continuity level]
```

**Cost:** 2-3 minutes  
**Benefit:** Saves 10+ minutes next session + better continuity

**Full guide:** [docs/session-context-guide.md](docs/session-context-guide.md)

