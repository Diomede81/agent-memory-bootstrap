# Project Structure Process

**Purpose:** How to organize project memory files for maximum clarity and retrieval  
**Version:** 1.0.0  
**Last Updated:** 2026-03-27

---

## Overview

Every project gets its own folder in `memory/projects/{project}/` with a consistent file structure.

---

## Standard Project Structure

```
memory/projects/{project-name}/
├── README.md           # What is this project? Current status
├── tools.md            # Commands, scripts, deployment
├── config.md           # Credentials, env vars, ports, settings
├── infrastructure.md   # Servers, databases, architecture
├── changelog.md        # Timeline of changes
└── team.md             # Contacts, roles, responsibilities
```

---

## File Type Definitions

### README.md

**Purpose:** High-level overview and current status

**Contents:**
- **What:** Project description (1-2 sentences)
- **Purpose:** Why does this exist?
- **Status:** Current state (active, maintenance, archived)
- **Links:** GitHub, live URL, documentation
- **Quick start:** How to get started
- **Dependencies:** What else does this need?

**Example:**
```markdown
# SuperHire

**What:** AI-powered hiring assistant platform  
**Purpose:** Streamline recruiting with automated candidate screening  
**Status:** Active development  
**Live:** https://superhire.acuity.expert  
**GitHub:** https://github.com/Diomede81/superhire  

## Quick Start
\`\`\`bash
npm install
npm run dev
\`\`\`

## Dependencies
- Node.js 18+
- PostgreSQL 14+
- OpenAI API key
```

### tools.md

**Purpose:** Commands, scripts, deployment procedures

**Contents:**
- **Development:** How to run locally
- **Deploy:** How to deploy
- **Test:** How to test
- **Database:** Migrations, backups
- **Troubleshooting:** Common issues + fixes

**Example:**
```markdown
# SuperHire Tools

## Development
\`\`\`bash
npm run dev  # Starts on port 3000
\`\`\`

## Deploy
\`\`\`bash
git checkout main
git pull
npm run build
npm run deploy
# Triggers GitHub Actions → deploys to Vercel
\`\`\`

## Database
\`\`\`bash
# Run migrations
npm run db:migrate

# Backup
pg_dump superhire > backup.sql
\`\`\`

## Test
\`\`\`bash
npm test
npm run test:e2e
\`\`\`

## Troubleshooting
**Build fails:**
- Check Node version: `node -v` (need 18+)
- Clear cache: `rm -rf node_modules && npm install`
```

### config.md

**Purpose:** Credentials, environment variables, ports, settings

**Contents:**
- **Ports:** What ports does this use?
- **Environment variables:** Required env vars
- **Credentials:** Where are tokens/keys stored?
- **Configuration files:** Location of config files
- **URLs:** API endpoints, webhooks

**Example:**
```markdown
# SuperHire Config

## Ports
- Dev: 3000
- API: 3001
- Database: 5432

## Environment Variables
\`\`\`
OPENAI_API_KEY=sk-proj-xxx  # Token manager: OpenAI service
DATABASE_URL=postgresql://...
WEBHOOK_URL=https://superhire.acuity.expert/api/webhook
\`\`\`

## Credentials
- OpenAI: Token manager → `OpenAI` service
- GitHub: Token manager → `GitHub` service
- Database: `.env` file (git-ignored)

## Config Files
- Main: `config/app.json`
- Database: `config/database.json`
- Deploy: `vercel.json`
```

### infrastructure.md

**Purpose:** Servers, databases, architecture, technical setup

**Contents:**
- **Hosting:** Where is this hosted?
- **Database:** What database? Schema?
- **Services:** External services used
- **Architecture:** How components connect
- **Monitoring:** Logs, alerts, health checks

**Example:**
```markdown
# SuperHire Infrastructure

## Hosting
- Frontend: Vercel (auto-deploy from main branch)
- Backend: Railway
- Database: Railway PostgreSQL

## Database
- Type: PostgreSQL 14
- Schema: See `schema.sql`
- Migrations: Prisma

## External Services
- OpenAI GPT-4 (candidate screening)
- SendGrid (email notifications)
- Stripe (payments)

## Architecture
\`\`\`
User → Vercel (Next.js) → Railway (API) → PostgreSQL
                ↓
            OpenAI API
\`\`\`

## Monitoring
- Logs: Vercel dashboard + Railway logs
- Alerts: Sentry (errors)
- Health: /api/health endpoint
```

### changelog.md

**Purpose:** Timeline of changes, decisions, updates

**Contents:**
- **Date-ordered entries** (newest first)
- **What changed**
- **Why** (if not obvious)
- **Impact**

**Format:**
```markdown
## YYYY-MM-DD - [Change Title]

**What:** [Description]
**Why:** [Reasoning]
**Impact:** [Who/what is affected]

**Technical details:**
- [Detail 1]
- [Detail 2]
```

**Example:**
```markdown
# SuperHire Changelog

## 2026-03-27 - Switched to OpenAI GPT-4

**What:** Upgraded candidate screening from GPT-3.5 to GPT-4
**Why:** Better accuracy in resume parsing (85% → 95%)
**Impact:** All new screenings use GPT-4, old ones unchanged

**Technical details:**
- Updated `lib/screening.ts`
- Added model parameter to config
- Cost increase: $0.03 → $0.12 per screening

## 2026-03-20 - Added Stripe Integration

**What:** Payment processing for premium features
**Why:** Monetization strategy
**Impact:** Users can now upgrade to pro plan

**Technical details:**
- Stripe API v2023-10-16
- Webhook endpoint: /api/stripe/webhook
- Test mode enabled initially
```

### team.md

**Purpose:** Who works on this? Contact info

**Contents:**
- **Owner/maintainer**
- **Contributors**
- **External contacts** (clients, partners)
- **Roles**
- **Communication channels**

**Example:**
```markdown
# SuperHire Team

## Owner
**Luca Licata**
- Email: llicata@tulip-tech.com
- Phone: +447402268975
- GitHub: @Diomede81

## Contributors
**Max (AI Assistant)**
- Email: max@tulip-tech.com
- Role: Development, deployment, maintenance

## Client
**Stretchsense**
- Contact: Philip Jamison
- Email: philip.jamison@stretchsense.com
- Phone: +44 7514 4389
- Project sponsor

## Communication
- GitHub Issues: Technical bugs
- Teams: Quick questions
- Email: Formal updates
```

---

## When to Create Each File

### README.md
**Create:** When project first created  
**Update:** When status changes (active → maintenance)

### tools.md
**Create:** When first command/script added  
**Update:** Every time a new command is needed

### config.md
**Create:** When first credential/port/env var defined  
**Update:** When configuration changes

### infrastructure.md
**Create:** When deploying to production  
**Update:** When infrastructure changes (new service, migration)

### changelog.md
**Create:** After first significant change  
**Update:** Every significant change (features, fixes, migrations)

### team.md
**Create:** When multiple people involved  
**Update:** When team changes

---

## Decision Tree for New Information

```
New piece of information about a project:

1. What TYPE of information is it?
   ├─ Overview/status → README.md
   ├─ Command/script → tools.md
   ├─ Credential/port/env var → config.md
   ├─ Server/database/architecture → infrastructure.md
   ├─ Change/update → changelog.md
   └─ Person/contact → team.md

2. Does the file exist?
   NO → Create it with template header
   YES → Append to existing file

3. Is it replacing old info?
   YES → Update in place (don't duplicate)
   NO → Append new entry
```

---

## Templates

### README.md Template
```markdown
# {Project Name}

**What:** [1-2 sentence description]
**Purpose:** [Why does this exist?]
**Status:** [Active/Maintenance/Archived]
**Live:** [URL if applicable]
**GitHub:** [Repo URL]

## Quick Start
\`\`\`bash
[Commands to get started]
\`\`\`

## Dependencies
- [Dependency 1]
- [Dependency 2]
```

### tools.md Template
```markdown
# {Project} Tools

## Development
\`\`\`bash
[Local dev commands]
\`\`\`

## Deploy
\`\`\`bash
[Deployment procedure]
\`\`\`

## Test
\`\`\`bash
[Test commands]
\`\`\`

## Troubleshooting
**[Issue]:** [Solution]
```

### config.md Template
```markdown
# {Project} Config

## Ports
- [Service]: [Port]

## Environment Variables
\`\`\`
[VAR_NAME]=[value or location]
\`\`\`

## Credentials
- [Service]: [Where stored]

## Config Files
- [Name]: [Path]
```

### infrastructure.md Template
```markdown
# {Project} Infrastructure

## Hosting
- [Component]: [Platform]

## Database
- Type: [Database type]
- Schema: [Location]

## External Services
- [Service]: [Purpose]

## Architecture
\`\`\`
[Diagram or description]
\`\`\`

## Monitoring
- Logs: [Location]
- Alerts: [System]
```

### changelog.md Template
```markdown
# {Project} Changelog

## YYYY-MM-DD - [Change Title]

**What:** [Description]
**Why:** [Reasoning]
**Impact:** [Affected areas]

**Technical details:**
- [Detail 1]
- [Detail 2]
```

### team.md Template
```markdown
# {Project} Team

## Owner
**[Name]**
- Email: [email]
- Phone: [phone]
- Role: [role]

## Contributors
**[Name]**
- Role: [role]

## Communication
- [Channel]: [Purpose]
```

---

## Real-World Examples

### Example 1: Mission Control

```
memory/projects/mission-control/
├── README.md
│   └── "Agent dashboard for OpenClaw, port 3044, GitHub link"
├── tools.md
│   └── "npm start, systemd service commands"
├── config.md
│   └── "MISSION_CONTROL_TOKEN, port 3044, Cloudflare tunnel"
├── infrastructure.md
│   └── "Next.js frontend, Express backend, systemd service"
└── changelog.md
    └── "2026-03-27: Created systemd service for auto-restart"
```

### Example 2: Daily Briefing Skill

```
memory/projects/daily-briefing/
├── README.md
│   └── "AI-powered briefings, sources.md config, GitHub"
├── tools.md
│   └── "node scripts/server.js, test-sources.js, deploy"
├── config.md
│   └── "Port 3020, MIDDLEWARE_API, OpenAI token, source types"
├── infrastructure.md
│   └── "Systemd service, RSS adapters, email integration"
├── changelog.md
│   └── "2026-03-27: Added newsletter subject keyword filtering"
└── team.md (not needed - personal project)
```

### Example 3: Microsoft Integration

```
memory/projects/microsoft-integration/
├── README.md
│   └── "Email/calendar/Teams middleware, port 3007"
├── tools.md
│   └── "curl examples for API, token refresh commands"
├── config.md
│   └── "Agent tokens (luca, max, sophia), webhook URLs"
├── infrastructure.md
│   └── "SQLite token storage, webhook architecture, Graph API"
└── changelog.md
    └── "2026-03-22: Consolidated to single source of truth (middleware)"
```

---

## Maintenance

### Weekly
- Review changelog.md entries - are they up to date?
- Check if any files have duplicated information
- Update README.md status if changed

### Monthly
- Archive old changelog entries (move to `changelog-archive-YYYY.md`)
- Review team.md - is it current?
- Check for dead links

### Quarterly
- Review entire project structure
- Remove obsolete projects (move to `archived/`)
- Update templates based on new patterns

---

## Integration with INDEX.md

Every project should have an entry in `memory/INDEX.md`:

```markdown
## Projects

| Project | Location | Status | Key Info |
|---------|----------|--------|----------|
| Mission Control | projects/mission-control/ | Active | Port 3044, agent dashboard |
| Daily Briefing | projects/daily-briefing/ | Active | Port 3020, AI summaries |
| SuperHire | projects/superhire/ | Active | Hiring platform, Vercel |
```

---

## Anti-Patterns

### ❌ DON'T: Duplicate Information

**Wrong:**
```
README.md: "Deploy with: git checkout main && npm run deploy"
tools.md: "Deploy with: git checkout main && npm run deploy"
```

**Right:**
```
README.md: "See tools.md for deployment"
tools.md: "Deploy with: git checkout main && npm run deploy"
```

### ❌ DON'T: Bury Important Info

**Wrong:**
```
changelog.md:
  "2026-03-27: Fixed bug, updated config, changed port to 3044, etc..."
```

**Right:**
```
config.md: "Port: 3044"
changelog.md: "2026-03-27: Changed port from 3000 to 3044"
```

### ❌ DON'T: Vague Entries

**Wrong:**
```
"Fixed stuff"
"Updated config"
```

**Right:**
```
"Fixed newsletter filtering to support subject keywords"
"Updated config to include OPENAI_API_KEY"
```

---

## Quick Reference

| I need to... | File |
|--------------|------|
| Understand what this project does | README.md |
| Deploy to production | tools.md |
| Find API credentials | config.md |
| Understand architecture | infrastructure.md |
| See what changed recently | changelog.md |
| Contact project owner | team.md |

---

**Maintained by:** Luca Licata  
**GitHub:** https://github.com/Diomede81/agent-memory-bootstrap  
**Last Updated:** 2026-03-27
