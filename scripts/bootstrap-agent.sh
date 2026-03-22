#!/bin/bash
# Bootstrap Agent Memory Structure
# Usage: ./bootstrap-agent-memory.sh <agent-name>

set -e

AGENT=$1
if [ -z "$AGENT" ]; then
  echo "Usage: $0 <agent-name>"
  exit 1
fi

WORKSPACE=~/.openclaw/workspace-${AGENT}
MEMORY=${WORKSPACE}/memory

echo "🚀 Bootstrapping memory structure for agent: $AGENT"

# Create directory structure
mkdir -p ${MEMORY}/{projects,infrastructure,daily,reference,contacts,companies,incidents,meetings}

# Copy core knowledge files
echo "📋 Copying knowledge files..."
cp ~/clawd/memory/reference/memory-structure-knowledge.md ${MEMORY}/reference/
cp ~/clawd/memory/INDEX.md ${MEMORY}/INDEX.md

# Create template project
echo "📁 Creating example project..."
mkdir -p ${MEMORY}/projects/_EXAMPLE-PROJECT

cat > ${MEMORY}/projects/_EXAMPLE-PROJECT/README.md << 'EOF'
# Example Project

**Status:** Template
**Owner:** N/A
**Port:** N/A

## What Is It?

This is a template showing how to structure project documentation.

## Current Status

Replace this with actual project status.

## Key Information

- **Repository:** https://github.com/...
- **Deployment:** Where it runs
- **Dependencies:** What it needs

## Quick Links

- [Tools & Commands](tools.md)
- [Configuration](config.md)
- [Infrastructure](infrastructure.md)
- [Changelog](changelog.md)

---
*Created: $(date +%Y-%m-%d)*
EOF

cat > ${MEMORY}/projects/_EXAMPLE-PROJECT/tools.md << 'EOF'
# Example Project - Tools & Commands

## Deployment

```bash
# Example deployment command
npm run deploy
```

## Common Commands

```bash
# Start server
npm start

# Run tests
npm test
```

---
*Created: $(date +%Y-%m-%d)*
EOF

cat > ${MEMORY}/projects/_EXAMPLE-PROJECT/config.md << 'EOF'
# Example Project - Configuration

## Environment Variables

```bash
PORT=3000
API_KEY=see ~/.secrets/example-api-key.txt
```

## Credentials

- **API Key:** `~/.secrets/example-api-key.txt`
- **Database:** Connection string in config/database.yml

---
*Created: $(date +%Y-%m-%d)*
EOF

cat > ${MEMORY}/projects/_EXAMPLE-PROJECT/infrastructure.md << 'EOF'
# Example Project - Infrastructure

## Services

- **Server:** localhost:3000
- **Database:** PostgreSQL (local)

## Architecture

```
[Client] → [API Server] → [Database]
```

---
*Created: $(date +%Y-%m-%d)*
EOF

cat > ${MEMORY}/projects/_EXAMPLE-PROJECT/changelog.md << 'EOF'
# Example Project - Changelog

## $(date +%Y-%m-%d)

- Project created
- Initial structure set up

---
EOF

# Create example infrastructure file
cat > ${MEMORY}/infrastructure/_EXAMPLE-SERVICE.md << 'EOF'
# Example Service (Template)

**Type:** Infrastructure (cross-cutting)
**Used By:** Multiple projects

## Configuration

- **URL:** https://example.com
- **API Key:** `~/.secrets/example-service-key.txt`
- **Region:** eu-west-2

## Projects Using This

- [Example Project](../projects/_EXAMPLE-PROJECT/README.md)

---
*Created: $(date +%Y-%m-%d)*
EOF

# Create today's daily log template
TODAY=$(date +%Y-%m-%d)
cat > ${MEMORY}/${TODAY}.md << EOF
# Memory Log - ${TODAY}

## Example Entry

{Brief description of what happened}

**Canonical location:** \`memory/projects/{project}/{file}.md\`

---

**Remember:** Daily logs are THIN POINTERS to THICK CANONICAL DOCS.
Check \`memory/reference/memory-structure-knowledge.md\` for guidance.
EOF

# Create HOW-TO guide
cat > ${MEMORY}/_HOW-TO-SAVE-INFORMATION.md << 'EOF'
# How to Save Information - Quick Guide

**ALWAYS CHECK THIS BEFORE SAVING ANYTHING**

## Quick Decision Tree

1. **Does this info already exist?**
   ```bash
   grep -r "keyword" memory/
   ```
   → If yes, update existing file (don't duplicate)

2. **Is it about a SPECIFIC PROJECT?**
   → Yes: Save to `memory/projects/{project-name}/`
      - Overview/status → README.md
      - Commands/scripts → tools.md
      - Credentials/ports → config.md
      - Servers/databases → infrastructure.md
      - Changes/updates → changelog.md
   
   → No: Continue to step 3

3. **Is it INFRASTRUCTURE (used by multiple projects)?**
   → Yes: Save to `memory/infrastructure/{service}.md`
   
   → No: Continue to step 4

4. **Is it a DAILY EVENT (narrative)?**
   → Yes: Save to `memory/YYYY-MM-DD.md`
      **BUT:** Include pointer to canonical location!

## Examples

**New API token:**
→ `memory/infrastructure/{service}.md`

**Project deployment change:**
→ `memory/projects/{project}/infrastructure.md`

**Meeting notes:**
→ `memory/meetings/YYYY-MM-DD-{topic}.md`
→ **AND** pointer in `memory/YYYY-MM-DD.md`

## Full Details

See: `memory/reference/memory-structure-knowledge.md`
EOF

echo "✅ Memory structure bootstrapped for $AGENT"
echo ""
echo "Workspace: $WORKSPACE"
echo "Memory: $MEMORY"
echo ""
echo "Next steps:"
echo "1. Review ${MEMORY}/_HOW-TO-SAVE-INFORMATION.md"
echo "2. Check example project: ${MEMORY}/projects/_EXAMPLE-PROJECT/"
echo "3. Update INDEX.md with agent-specific projects"
echo ""
echo "Key files injected:"
echo "  - memory/reference/memory-structure-knowledge.md (Max's mental model)"
echo "  - memory/INDEX.md (project lookup)"
echo "  - memory/_HOW-TO-SAVE-INFORMATION.md (quick reference)"
echo "  - memory/projects/_EXAMPLE-PROJECT/ (template)"
