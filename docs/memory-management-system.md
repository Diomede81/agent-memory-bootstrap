# Complete Memory Management System

**Version:** 1.0.0  
**Last Updated:** 2026-03-27  
**Purpose:** End-to-end guide to agent memory management, compression, and optimization

---

## Table of Contents

1. [System Overview](#system-overview)
2. [File Organization](#file-organization)
3. [Pre-Compression Canonicalization](#pre-compression-canonicalization)
4. [LCM Integration](#lcm-integration)
5. [Session Context Capture](#session-context-capture)
6. [Daily Operations](#daily-operations)
7. [Optimization Workflows](#optimization-workflows)

---

## System Overview

### The Complete Stack

```
┌─────────────────────────────────────────────┐
│ Session Start                                │
│ - Read HEARTBEAT.md                         │
│ - Read workspace context files               │
│ - Read relevant memory/*.md                  │
└─────────────────────────────────────────────┘
                    ↓
┌─────────────────────────────────────────────┐
│ Active Session                               │
│ - Working memory (conversation)              │
│ - Reference memory (files)                   │
│ - LCM compaction (automatic)                 │
└─────────────────────────────────────────────┘
                    ↓
┌─────────────────────────────────────────────┐
│ Pre-Compression Canonicalization             │
│ 1. Extract facts from conversation           │
│ 2. Categorize (project/infra/daily)          │
│ 3. Save to canonical locations               │
│ 4. Create pointers in daily log              │
└─────────────────────────────────────────────┘
                    ↓
┌─────────────────────────────────────────────┐
│ LCM Compression                              │
│ - Conversation → summaries                   │
│ - Facts already saved to files               │
│ - Summaries reference file locations         │
└─────────────────────────────────────────────┘
                    ↓
┌─────────────────────────────────────────────┐
│ Session End Context                          │
│ - How we got here (narrative)                │
│ - Key decisions & reasoning                  │
│ - What's ready/designed/possible             │
│ - Session stats                              │
└─────────────────────────────────────────────┘
```

### Key Principles

1. **Facts to Files, Narrative to Summaries**
   - Important facts: canonical file locations
   - Conversation flow: LCM summaries
   
2. **Pointers Over Duplication**
   - Daily logs: thin pointers to canonical locations
   - Never duplicate facts across files

3. **Context Bridges**
   - Session context captures: bridge between sessions
   - Decision reasoning: why we chose this approach

---

## File Organization

### Memory Directory Structure

```
memory/
├── INDEX.md                          # Master lookup
├── _HOW-TO-SAVE-INFORMATION.md       # Quick decision tree
├── YYYY-MM-DD.md                     # Daily logs (thin pointers)
├── projects/
│   └── {project-name}/
│       ├── README.md                 # Overview, status
│       ├── tools.md                  # Commands, deployment
│       ├── config.md                 # Credentials, ports, env
│       ├── infrastructure.md         # Servers, databases
│       ├── changelog.md              # Timeline of changes
│       └── team.md                   # Contacts, roles
├── infrastructure/
│   └── {service}.md                  # Cross-cutting services
│       ├── cloudflare.md
│       ├── github.md
│       ├── aws.md
│       └── services.md               # Port mappings
├── reference/
│   ├── memory-structure-knowledge.md # How to organize
│   └── tools-full.md                 # Complete tool reference
└── feedback-log.md                   # Mistakes → rules
```

### Decision Tree

**Before saving ANY information:**

```
1. Is it about a SPECIFIC PROJECT?
   YES → memory/projects/{project}/{type}.md
   │     - Overview/status → README.md
   │     - Commands → tools.md
   │     - Credentials/ports → config.md
   │     - Infrastructure → infrastructure.md
   │     - Changes → changelog.md
   
2. NO → Is it INFRASTRUCTURE (cross-cutting)?
   YES → memory/infrastructure/{service}.md
   
3. NO → Is it DAILY EVENT only?
   YES → memory/YYYY-MM-DD.md (with pointers to canonical locations)
```

---

## Pre-Compression Canonicalization

### What Is It?

Before LCM compresses a conversation, extract important facts and save them to canonical file locations.

### Why It Matters

**Without canonicalization:**
- Important facts buried in compressed summaries
- Hard to find "what's the port for X?"
- Information lost when LCM ages out old summaries

**With canonicalization:**
- Facts in canonical locations (easy to find)
- Summaries are narrative + pointers
- Nothing lost in compression

### When to Canonicalize

**Triggers:**
- Conversation about to be compressed (LCM)
- End of significant work session
- Before session end if important info learned

### The Workflow

#### Step 1: Extract Facts

Scan conversation for:
- **API tokens, keys, secrets**
- **Configuration changes** (ports, URLs, settings)
- **Deployment commands**
- **Important decisions made**
- **New project/service information**

#### Step 2: Categorize

Use decision tree:

```javascript
function categorize(fact) {
  if (isAboutSpecificProject(fact)) {
    return {
      location: `projects/${project}/${fileType}.md`,
      type: determineFileType(fact) // README, tools, config, etc.
    };
  }
  
  if (isInfrastructure(fact)) {
    return {
      location: `infrastructure/${service}.md`,
      type: 'infrastructure'
    };
  }
  
  return {
    location: `${today}.md`,
    type: 'daily-event'
  };
}
```

#### Step 3: Save to Canonical Location

```bash
# Example: GitHub token discovered
echo "Token: ghp_xxxxx" >> memory/infrastructure/github.md

# Example: New deployment command for project
echo "Deploy: npm run deploy" >> memory/projects/superhire/tools.md

# Example: Port mapping
echo "Mission Control: 3044" >> memory/infrastructure/services.md
```

#### Step 4: Create Pointer in Daily Log

```markdown
## YYYY-MM-DD

### Mission Control
- Fixed 500 error - API server wasn't running
- Created systemd service → see infrastructure/services.md
- Port 3044, auto-restarts on crash

### Daily Briefing
- Added newsletter filtering → see projects/daily-briefing/changelog.md
- Updated GitHub PR #9
```

#### Step 5: Generate Summary

After facts are saved, generate compression summary:

```markdown
Summary: Fixed Mission Control 500 error and enhanced daily briefing newsletter filtering.

Facts saved:
- Mission Control systemd service → infrastructure/services.md
- Daily briefing newsletter config → projects/daily-briefing/changelog.md
- PR #9 created for newsletter filtering

Conversation: Debugging → API server down → created systemd service → tested → working.
```

### Implementation in AGENTS.md

Add to checklist:

```markdown
## 📦 BEFORE CONVERSATION COMPRESSION (LCM)

**MANDATORY: Run this checklist BEFORE allowing LCM to compress conversation**

### Pre-Compression Canonicalization

- [ ] Extract important facts from conversation
- [ ] Categorize each fact (project/infrastructure/daily)
- [ ] Save to canonical locations
- [ ] Update INDEX.md if new project/service
- [ ] Create pointer in daily log
- [ ] Generate summary WITH POINTERS

### Quick Categorization

Project-specific?
  YES → `memory/projects/{project}/{type}.md`
  
Infrastructure (cross-cutting)?
  YES → `memory/infrastructure/{service}.md`
  
Daily event only?
  YES → `memory/YYYY-MM-DD.md` (with pointers)
```

---

## LCM Integration

### What Is LCM?

**Lossless Context Management** - OpenClaw's automatic conversation compression system.

- Compresses old conversation messages into summaries
- Creates summary DAG (directed acyclic graph)
- Keeps recent messages, archives old ones
- Supports expansion (drilling into compressed context)

### How It Works

```
Active Session (uncompressed)
    ↓
[Threshold reached - e.g., 10K tokens]
    ↓
LCM creates summary of oldest messages
    ↓
Summary stored, original messages archived
    ↓
New session sees: recent messages + summaries
```

### Integration with File-Based Memory

LCM handles **narrative/flow**, files handle **facts**:

| Type | Storage | Purpose |
|------|---------|---------|
| Conversation flow | LCM summaries | "We debugged X, then tried Y, ended up with Z" |
| API tokens | `infrastructure/github.md` | Quick lookup: "what's the token?" |
| Commands | `projects/app/tools.md` | "How do I deploy?" |
| Ports | `infrastructure/services.md` | "What port is X?" |
| Decisions | Session context in daily logs | "Why did we choose this approach?" |

### Using LCM Tools

**Search compacted history:**
```
lcm_grep: Search across summaries + messages
lcm_expand: Drill into specific summary
lcm_describe: Get metadata about summary
lcm_expand_query: Answer question using expanded context
```

**When to use:**
- "What did we discuss about X last week?"
- "Why did we decide Y?"
- "Find all mentions of Z"

**Full guide:** [lcm-integration.md](lcm-integration.md)

---

## Session Context Capture

### What Is It?

End-of-session narrative capturing:
- How we got here (decision flow)
- Key reasoning
- What's ready vs designed
- What might matter tomorrow

### Why It Matters

**Without context:**
- Next session: "What did we do yesterday?"
- 70% continuity - lots of re-explaining

**With context:**
- Next session: Immediate pickup
- 90%+ continuity - flow maintained

### Template

Add to end of `memory/YYYY-MM-DD.md`:

```markdown
## Session Context - YYYY-MM-DD

**Main Focus:** [What we worked on - 1 sentence]

**How We Got Here:**
[Narrative flow - numbered list showing progression]
1. Started with X
2. That led to Y
3. You asked/pushed back on Z
4. Which resulted in final approach

**Key Decisions & Reasoning:**
- **Decision 1:** Why we chose this over alternatives
- **Decision 2:** The reasoning behind it
- **Decision 3:** Trade-offs we accepted

**Tone/Flow:**
- [Productive/exploratory/debugging/frustrated?]
- [Any good pushback or course corrections]
- [Type of work: design/implementation/fixes/exploration]

**What's Ready for Production:**
- ✅ [Thing 1]
- ✅ [Thing 2]

**What's Designed (Not Implemented):**
- [Design 1] (ready when X needed)
- [Design 2] (Phase 1 in AGENTS.md)

**What Matters Tomorrow:**
- [Possible next steps - NO assumptions about priority]
- [Options, not commitments]
- (Your call)

**Things You Care About:**
[Patterns noticed about priorities/concerns]

**Session Stats:**
- Duration: X hours
- GitHub activity: X PRs, X repos
- Files: X created/updated
- Major outputs: X

**Tomorrow's Pickup:** [Expected continuity level with this context]
```

**Cost:** 2-3 minutes  
**Benefit:** Saves 10+ minutes next session + better continuity

**Full guide:** [session-context-guide.md](session-context-guide.md)

---

## Daily Operations

### Morning Routine

```bash
# 1. Read daily memory files
cat memory/$(date +%Y-%m-%d).md
cat memory/$(date -d yesterday +%Y-%m-%d).md

# 2. Check INDEX.md for project lookup
cat memory/INDEX.md

# 3. If searching for something
grep -r "keyword" memory/
```

### During Session

**Before saving information:**
1. Check decision tree: `memory/_HOW-TO-SAVE-INFORMATION.md`
2. Search if exists: `grep -r "keyword" memory/`
3. Determine canonical location
4. Save to canonical location
5. Create pointer in daily log
6. Update INDEX.md if new project

### End of Session

1. **Canonicalize facts** (if conversation will be compressed)
2. **Session context capture** (if significant work done)
3. **Update feedback log** (if mistakes/lessons learned)

---

## Optimization Workflows

### For Existing Agents

**Audit current structure:**
```bash
cd ~/clawd/memory/

# Find files that should be in projects/
find . -name "*.md" | xargs grep -l "project-specific-keyword"

# Find duplicated information
find . -name "*.md" -exec grep -H "API_KEY" {} \;

# Check daily logs size
ls -lh *.md | awk '{if ($5 > "50K") print $0}'
```

**Reorganize:**
1. Create `projects/{name}/` if missing
2. Move facts to canonical locations
3. Update daily logs to pointers
4. Update INDEX.md

**Verify:**
```bash
./scripts/verify-structure.sh agent-name
```

### For New Agents

**Bootstrap from template:**
```bash
cd ~/agent-memory-bootstrap
./scripts/bootstrap-agent.sh new-agent-name
```

**Inject knowledge:**
- Copy `knowledge/memory-structure-knowledge.md` to workspace
- Add decision tree to MEMORY.md
- Add canonicalization checklist to AGENTS.md

### Weekly Review

**Every Sunday:**
1. Review `memory/feedback-log.md`
2. Extract patterns → propose rule updates
3. Update AGENTS.md with new rules
4. Archive old lessons

---

## Integration with OpenClaw

### Workspace Context Files

These files are **automatically injected** into every session:

```
SOUL.md       # Who you are (persona, values)
USER.md       # Who you're helping
IDENTITY.md   # Your identity/background
TOOLS.md      # Quick tool reference
MEMORY.md     # Long-term memory patterns
AGENTS.md     # Task checklists
HEARTBEAT.md  # Session startup rules
BOOTSTRAP.md  # First-time setup
```

### Memory Search

OpenClaw's built-in `memory_search` tool:
- Searches `MEMORY.md` + `memory/*.md`
- Semantic search (not just grep)
- Returns snippets with file + line numbers

**Usage:**
```
Before answering questions about prior work, run memory_search
```

### LCM Tools

OpenClaw's conversation compression tools:
- `lcm_grep` - Search compacted history
- `lcm_expand` - Expand summaries
- `lcm_describe` - Get summary metadata
- `lcm_expand_query` - Answer using expanded context

---

## Best Practices

### ✅ DO

- **Write to canonical location FIRST**, then add pointer to daily log
- **Use decision tree** before saving anything
- **Search before creating** - check if file/info exists
- **Pointers in daily logs** - keep them thin
- **Session context at end** of significant work
- **Canonicalize before compression** - save facts to files

### ❌ DON'T

- **Duplicate facts** across multiple files
- **Bury important info** in daily logs
- **Skip the decision tree** - guessing locations causes chaos
- **Assume LCM will preserve facts** - it preserves narrative, not lookups
- **Skip session context** - future you will thank past you

---

## Troubleshooting

### "I can't find where I saved X"

1. Check INDEX.md
2. `grep -r "X" memory/`
3. If in daily log, check for pointer to canonical location
4. If in LCM summary, use `lcm_grep` to search

### "Information is duplicated"

1. Pick ONE canonical location
2. Update all other files to pointers
3. Add to INDEX.md which is canonical

### "Daily logs are huge"

You're saving too much detail. Convert to pointers:

**Before:**
```markdown
## 2026-03-27
GitHub token is ghp_xxxxx, port is 3044, deploy command is npm run deploy
```

**After:**
```markdown
## 2026-03-27
- Updated GitHub token → see infrastructure/github.md
- Mission Control on port 3044 → see infrastructure/services.md
- Deploy command → see projects/app/tools.md
```

---

## Examples

### Example 1: New GitHub Token

**Conversation:**
> "Updated GitHub token to ghp_new_token_xxx"

**Canonicalization:**
```bash
# Save to canonical location
echo "Token: ghp_new_token_xxx" >> memory/infrastructure/github.md
echo "Updated: 2026-03-27" >> memory/infrastructure/github.md

# Pointer in daily log
echo "- Updated GitHub token → see infrastructure/github.md" >> memory/2026-03-27.md

# Update INDEX.md
echo "GitHub: infrastructure/github.md" >> memory/INDEX.md
```

**LCM Summary:**
```
Updated GitHub token for CI/CD pipeline.
Saved to: infrastructure/github.md
```

### Example 2: New Project Deployment

**Conversation:**
> "To deploy SuperHire: git checkout main, git pull, npm run deploy"

**Canonicalization:**
```bash
# Create project structure if new
mkdir -p memory/projects/superhire

# Save to canonical location
cat >> memory/projects/superhire/tools.md << EOF
## Deploy

\`\`\`bash
git checkout main
git pull
npm run deploy
\`\`\`
EOF

# Pointer in daily log
echo "- Added SuperHire deploy command → see projects/superhire/tools.md" >> memory/2026-03-27.md

# Update INDEX
echo "SuperHire: projects/superhire/" >> memory/INDEX.md
```

**LCM Summary:**
```
Documented SuperHire deployment process.
Saved to: projects/superhire/tools.md
```

### Example 3: Session Context

**End of session:**
```markdown
## Session Context - 2026-03-27

**Main Focus:** Fixed daily briefing newsletter filtering

**How We Got Here:**
1. Briefing only caught 2 sources (BBC, Wired)
2. Newsletter source failing - wrong type in config
3. Added subject keyword filtering for flexibility
4. Tested - all 4 sources working

**Key Decisions:**
- **OR logic:** Match sender OR subject keywords
  - Reasoning: Some newsletters come from unknown senders
- **Exclude max@tulip-tech.com:** Prevent recursion
  - Reasoning: Avoid briefing including itself

**What's Ready:**
- ✅ Newsletter filtering with subject keywords
- ✅ Systemd service for daily-briefing API
- ✅ PR #9 created and pushed

**What's Designed:**
- Further newsletter customization (user-defined keywords)

**Session Stats:**
- Duration: 2 hours
- GitHub: 2 PRs created (#8, #9)
- Files: 4 modified

**Tomorrow's Pickup:** High continuity - everything documented
```

---

## Version History

**v1.0.0 (2026-03-27)**
- Initial complete guide
- Pre-compression canonicalization workflow
- LCM integration patterns
- Session context templates
- Daily operations checklists

---

## See Also

- [lcm-integration.md](lcm-integration.md) - LCM tools and workflows
- [session-context-guide.md](session-context-guide.md) - Session context capture
- [memory-structure-knowledge.md](../knowledge/memory-structure-knowledge.md) - Decision trees
- [AGENTS-example.md](AGENTS-example.md) - Complete AGENTS.md template

---

**Maintained by:** Luca Licata  
**GitHub:** https://github.com/Diomede81/agent-memory-bootstrap  
**Last Updated:** 2026-03-27
