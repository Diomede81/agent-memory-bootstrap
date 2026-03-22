# Memory Structure Knowledge - Agent Onboarding

**Purpose:** This file encodes Max's file organization knowledge for injection into new agents.

---

## Core Principle: Canonical Locations

**Rule:** Every fact has ONE canonical home. Everything else is a pointer.

**Anti-Pattern:**
```
❌ memory/2026-03-22.md:
   "GitHub token is ghp_xxxx, stored in ~/.secrets/github-token.txt"

❌ memory/projects/superhire/README.md:
   "GitHub token is ghp_xxxx, stored in ~/.secrets/github-token.txt"
```

**Correct Pattern:**
```
✅ memory/infrastructure/github.md:
   "Token: ~/.secrets/github-token.txt (value: ghp_xxxx)"

✅ memory/2026-03-22.md:
   "Updated GitHub token → see infrastructure/github.md"

✅ memory/projects/superhire/README.md:
   "Uses GitHub for deployment → see infrastructure/github.md"
```

---

## Decision Tree: Where to Save Information

### Step 1: Categorize the Information

```
Is it about a SPECIFIC PROJECT (Empathika, SuperHire, etc.)?
├─ YES → Go to Step 2
└─ NO → Is it INFRASTRUCTURE (Cloudflare, AWS, GitHub)?
    ├─ YES → Save to memory/infrastructure/{service}.md
    └─ NO → Is it a DAILY EVENT (what happened today)?
        ├─ YES → Save to memory/YYYY-MM-DD.md (with pointers)
        └─ NO → Is it a PERSON/COMPANY/CONTACT?
            └─ Save to memory/contacts/ or memory/companies/
```

### Step 2: Project Information - Which File?

```
Information Type                     → File
────────────────────────────────────────────────────────
Overview, status, what is it         → README.md
Commands, scripts, how to deploy     → tools.md
Credentials, API keys, ports         → config.md
Servers, databases, architecture     → infrastructure.md
What changed when, updates           → changelog.md
Who works on it, contacts            → team.md
```

### Step 3: Save and Create Pointer

1. **Save to canonical location:**
   ```bash
   echo "## New Feature\n..." >> memory/projects/superhire/changelog.md
   ```

2. **Create pointer in daily log:**
   ```bash
   echo "- SuperHire: Added feature X → see projects/superhire/changelog.md" >> memory/2026-03-22.md
   ```

3. **Update INDEX.md if new project:**
   ```bash
   # Add row to projects table in memory/INDEX.md
   ```

---

## File Templates

### Project README.md Template

```markdown
# {Project Name}

**Status:** Active | In Development | Maintenance | Archived
**Owner:** {Person/Team}
**URL:** {if applicable}
**Port:** {if applicable}

## What Is It?

{1-2 sentence description}

## Current Status

{What's happening now, blockers, next steps}

## Key Information

- **Repository:** {GitHub URL}
- **Deployment:** {Where it runs}
- **Dependencies:** {What it needs}

## Quick Links

- [Tools & Commands](tools.md)
- [Configuration](config.md)
- [Infrastructure](infrastructure.md)
- [Changelog](changelog.md)

---
*Last updated: {date}*
```

### Project tools.md Template

```markdown
# {Project Name} - Tools & Commands

## Deployment

```bash
# How to deploy
```

## Common Commands

```bash
# Frequently used commands
```

## Scripts

```bash
# Custom scripts and their locations
```

---
*Last updated: {date}*
```

### Daily Log Template

```markdown
# Memory Log - {date}

## {Project/Topic}

{Brief description of what happened}

**Canonical location:** `memory/projects/{project}/{file}.md`

## {Another Topic}

...
```

---

## Pattern Recognition Examples

### Example 1: New Token Discovered

**Information:** "Cloudflare API token is abc123, stored in ~/.secrets/"

**Decision Process:**
1. Is it project-specific? NO (used by multiple projects)
2. Is it infrastructure? YES (Cloudflare is cross-cutting)
3. Save to: `memory/infrastructure/cloudflare.md`

**Action:**
```bash
# Add to infrastructure/cloudflare.md
echo "## API Token\nLocation: ~/.secrets/cloudflare-token.txt\nValue: abc123" >> memory/infrastructure/cloudflare.md

# Pointer in daily log
echo "- Updated Cloudflare token → see infrastructure/cloudflare.md" >> memory/2026-03-22.md
```

### Example 2: SuperHire Deployment Change

**Information:** "SuperHire now deploys to port 3005 instead of 3000"

**Decision Process:**
1. Project-specific? YES (SuperHire)
2. What type? INFRASTRUCTURE (server/port info)
3. Save to: `memory/projects/superhire/infrastructure.md`

**Action:**
```bash
# Update infrastructure file
echo "Port changed: 3000 → 3005 (2026-03-22)" >> memory/projects/superhire/infrastructure.md

# Also update config
sed -i 's/PORT=3000/PORT=3005/' memory/projects/superhire/config.md

# Pointer in changelog
echo "- Changed port to 3005 → see infrastructure.md" >> memory/projects/superhire/changelog.md
```

### Example 3: Meeting Notes

**Information:** "Met with Masum, discussed Tuliptech cost reduction"

**Decision Process:**
1. Is it a project update? YES (Tuliptech)
2. Is it also a meeting? YES
3. Save to BOTH places

**Action:**
```bash
# Meeting notes (narrative)
echo "## Meeting with Masum\n..." >> memory/meetings/2026-03-22-masum-tuliptech.md

# Project update (canonical)
echo "## Cost Reduction Discussion (2026-03-22)\n..." >> memory/projects/tuliptech/changelog.md

# Daily pointer
echo "- Tuliptech: Cost reduction meeting → see projects/tuliptech/changelog.md and meetings/2026-03-22-masum-tuliptech.md" >> memory/2026-03-22.md
```

---

## Anti-Patterns (What NOT to Do)

### ❌ Burying Important Info in Daily Logs

```markdown
# memory/2026-03-22.md
## Cloudflare

Cloudflare API token is abc123def456, stored in ~/.secrets/cloudflare-token.txt.
Used for DNS updates and tunnel management. Expires 2027-01-01.
```

**Why wrong:** This info will be lost when daily log is compacted. Should be in `infrastructure/cloudflare.md`.

### ❌ Duplicating Information

```markdown
# memory/projects/superhire/README.md
GitHub token: ghp_xxxx

# memory/projects/empathika/README.md  
GitHub token: ghp_xxxx

# memory/infrastructure/github.md
GitHub token: ghp_xxxx
```

**Why wrong:** Three copies = three places to update when token changes.

**Correct:**
```markdown
# memory/infrastructure/github.md (CANONICAL)
GitHub token: ghp_xxxx

# memory/projects/superhire/README.md (POINTER)
Uses GitHub for CI/CD → see infrastructure/github.md

# memory/projects/empathika/README.md (POINTER)
Uses GitHub for deployment → see infrastructure/github.md
```

### ❌ Random File Locations

```markdown
memory/github-info.md
memory/projects/superhire/github-setup.md
memory/daily/2026-03-22-github.md
memory/reference/git-commands.md
```

**Why wrong:** No pattern, can't find anything.

**Correct:** ONE location for GitHub infrastructure: `memory/infrastructure/github.md`

---

## The "Check Before Save" Checklist

Before writing ANY file:

- [ ] Did I check if this information already exists? (`grep -r "keyword" memory/`)
- [ ] Is this the canonical location or a pointer?
- [ ] If canonical, did I create pointers in daily log and related projects?
- [ ] If pointer, did I link to the canonical location?
- [ ] Did I update INDEX.md if this is a new project?
- [ ] Is the filename following the pattern? (`{topic}.md` not `{random-name}.md`)

---

## Injection Points for New Agents

To give a new agent this knowledge:

1. **Pre-populate workspace:**
   ```
   ~/.openclaw/workspace-{agent}/memory/
   ├── INDEX.md (template with examples)
   ├── projects/
   │   └── _TEMPLATE-PROJECT/
   │       ├── README.md (filled-out example)
   │       ├── tools.md (filled-out example)
   │       └── _HOW-TO-USE.md (this file's decision tree)
   ├── infrastructure/
   │   └── _TEMPLATE-SERVICE.md (example)
   └── reference/
       └── memory-structure-knowledge.md (THIS FILE)
   ```

2. **Add to MEMORY.md:**
   ```markdown
   ## How to Save Information

   **READ THIS FIRST:** memory/reference/memory-structure-knowledge.md

   Before saving anything, ask:
   1. Does this already exist? (grep it)
   2. Is this canonical or pointer?
   3. Which file type? (README/tools/config/infrastructure/changelog)
   ```

3. **Add to AGENTS.md checklist:**
   ```markdown
   ### Before Saving New Information
   - [ ] Read memory/reference/memory-structure-knowledge.md
   - [ ] Check if info already exists (grep)
   - [ ] Determine canonical location
   - [ ] Save to canonical location
   - [ ] Create pointer in daily log
   - [ ] Update INDEX.md if new project
   ```

4. **Provide worked examples in workspace**

---

*This file encodes Max's file organization mental model as of 2026-03-22.*
*Last updated: 2026-03-22*
