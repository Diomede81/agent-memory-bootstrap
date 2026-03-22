# Agent Memory Structure Injection Guide

**Created:** 2026-03-22  
**Purpose:** How to give new agents Max's file organization knowledge

---

## What We're Injecting

Max's file structure knowledge resides in:

1. **Mental model** (decision trees, patterns)
2. **Worked examples** (good vs. bad)
3. **Templates** (pre-filled structures)

These are now isolated in:
- `memory/reference/memory-structure-knowledge.md` (8KB - the brain dump)
- `scripts/bootstrap-agent-memory.sh` (5KB - the injection script)

---

## How to Bootstrap a New Agent

### Method 1: Automatic (Recommended)

```bash
# Run bootstrap script
~/clawd/scripts/bootstrap-agent-memory.sh sophia

# This creates:
~/.openclaw/workspace-sophia/memory/
├── INDEX.md                              ← Master lookup
├── _HOW-TO-SAVE-INFORMATION.md          ← Quick decision tree
├── reference/
│   └── memory-structure-knowledge.md     ← Max's full mental model
├── projects/
│   └── _EXAMPLE-PROJECT/                 ← Worked example
│       ├── README.md
│       ├── tools.md
│       ├── config.md
│       ├── infrastructure.md
│       └── changelog.md
├── infrastructure/
│   └── _EXAMPLE-SERVICE.md               ← Template
└── 2026-03-22.md                        ← Today's log (template)
```

### Method 2: Manual

If you need to add to an existing agent workspace:

```bash
# Copy knowledge file
cp ~/clawd/memory/reference/memory-structure-knowledge.md \
   ~/.openclaw/workspace-{agent}/memory/reference/

# Copy INDEX template
cp ~/clawd/memory/INDEX.md \
   ~/.openclaw/workspace-{agent}/memory/

# Create quick guide
cat > ~/.openclaw/workspace-{agent}/memory/_HOW-TO-SAVE.md << 'EOF'
Before saving: check memory/reference/memory-structure-knowledge.md
EOF
```

---

## What Gets Injected

### 1. Decision Tree (Mental Model)

The `memory-structure-knowledge.md` file contains:

- **Decision tree:** Where to save each type of info
- **File type mapping:** README vs tools vs config vs infrastructure
- **Pattern recognition:** Real examples of categorization
- **Anti-patterns:** What NOT to do
- **Checklist:** Steps before saving

This is Max's actual thought process extracted into rules.

### 2. Worked Examples

The `_EXAMPLE-PROJECT/` folder shows:
- Properly structured README.md
- tools.md with deployment commands
- config.md with credential references
- infrastructure.md with architecture
- changelog.md with dated entries

New agents can copy this structure.

### 3. Quick Reference

The `_HOW-TO-SAVE-INFORMATION.md` is a 1-page cheat sheet:
- Decision tree (condensed)
- Common scenarios
- Link to full knowledge file

Agents check this first, then drill down if needed.

---

## What This Solves

**Before:**
- New agent doesn't know where to save things
- Creates random files: `github-stuff.md`, `notes.md`, `temp-info.md`
- Duplicates information
- Can't find things later

**After:**
- Agent follows decision tree
- Saves to canonical locations
- Creates pointers in daily logs
- Maintains INDEX.md

---

## What This DOESN'T Solve

**Still requires:**
- Judgment (is this worth saving?)
- Discipline (actually follow the rules)
- Practice (pattern recognition improves over time)

**Mitigation:**
- Feedback loop skill (log mistakes → create rules)
- Regular reviews (check if files in correct locations)
- Max as mentor (other agents can ask Max where to save things)

---

## Testing the Injection

After bootstrapping an agent:

```bash
# Check structure exists
ls -la ~/.openclaw/workspace-{agent}/memory/

# Verify knowledge file
grep -i "decision tree" ~/.openclaw/workspace-{agent}/memory/reference/memory-structure-knowledge.md

# Check templates
ls ~/.openclaw/workspace-{agent}/memory/projects/_EXAMPLE-PROJECT/
```

---

## Integration with MEMORY.md

Add to agent's `MEMORY.md`:

```markdown
## Memory Structure

**CRITICAL:** Before saving ANY information, check the decision tree.

1. Read: `memory/_HOW-TO-SAVE-INFORMATION.md` (quick guide)
2. Full details: `memory/reference/memory-structure-knowledge.md`
3. Examples: `memory/projects/_EXAMPLE-PROJECT/`

**Rule:** Every fact has ONE canonical home. Daily logs are pointers.

**Master index:** `memory/INDEX.md` - check this FIRST for existing projects.
```

---

## Updating the Knowledge

When Max learns new patterns:

1. Update `~/clawd/memory/reference/memory-structure-knowledge.md`
2. Re-run bootstrap script for existing agents (updates reference file)
3. Announce to agents: "Memory structure updated, re-read reference file"

---

## Alternative: Structured API (Future Enhancement)

Instead of relying on agents to follow the decision tree, enforce it:

```javascript
// Instead of agent calling Write() directly:
await memory.save({
  type: 'project-config',
  project: 'superhire',
  content: 'PORT=3005'
});

// API enforces:
// - Saves to memory/projects/superhire/config.md
// - Updates INDEX.md
// - Adds pointer to daily log
// - Validates structure
```

This would make it impossible to save to wrong location, but requires building the API.

---

## Cost-Benefit Analysis

**Effort to create:**
- ✅ Extract mental model: 2 hours (done)
- ✅ Create bootstrap script: 1 hour (done)
- ✅ Document process: 30 mins (done)

**Effort to inject:**
- ✅ Run script: 10 seconds per agent
- ✅ Agent reads knowledge file: 10 minutes
- ✅ Agent references examples: ongoing

**Benefit:**
- New agents start with Max's 2-month knowledge
- Consistent file structure across all agents
- Reduced "where do I save this?" questions
- Easier knowledge sharing between agents

**ROI:** High. One-time extraction, infinite reuse.

---

## Next Steps

1. ✅ Knowledge extracted to `memory-structure-knowledge.md`
2. ✅ Bootstrap script created
3. ✅ Templates created
4. **Test:** Run bootstrap on Sophia/Axel
5. **Monitor:** Do they follow the structure?
6. **Iterate:** Update knowledge file as patterns emerge

---

**Files Created:**
- `memory/reference/memory-structure-knowledge.md` - Max's mental model
- `scripts/bootstrap-agent-memory.sh` - Injection script
- `memory/reference/agent-memory-injection-guide.md` - This file

**Ready for deployment to new agents.**
