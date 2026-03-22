# Memory Log - 22 March 2026

## Leicester Hotel Bookings - Added to Calendar

Luca forwarded two Booking.com confirmations from his Hotmail to max@tulip-tech.com and requested them be added to his calendar and trip info.

**Booking 1 (25-27 March):**
- Hotel: Ramada Encore Leicester City Centre
- Address: 86-90 Charles Street, Leicester, LE1 1GE
- Phone: +44 116 366 0150
- Check-in: Wednesday, 25 March 2026 (from 14:00)
- Check-out: Friday, 27 March 2026 (until 11:00)
- Duration: 2 nights
- Room: Family Room with a Double Bed and a Sofa Bed - Non-Smoking
- Total Price: £155.55 (pay at property)
- Confirmation: 6962060744
- PIN: 9004
- Free cancellation until: 23 March 2026 23:59 GMT
- Cancellation fee after: £84.15

**Booking 2 (30-31 March):**
- Same hotel (Ramada Encore Leicester City Centre)
- Check-in: Monday, 30 March 2026 (from 14:00)
- Check-out: Tuesday, 31 March 2026 (until 11:00)
- Duration: 1 night
- Room: Same room type
- Total Price: £62.10 (pay at property)
- Confirmation: 6706718789
- PIN: 6726
- Free cancellation until: 28 March 2026 23:59 GMT
- Cancellation fee after: £62.10 (full price)

**Important Details (both bookings):**
- Parking: NCP Rutland Street Car Park (LE1 1TQ) - validate at reception for discount, less than 50m away
- Deposit: £100 required on arrival (refunded within 14 days)
- Payment: Guaranteed by card ending 4781, but pay at property with preferred method
- Property accepts: Amex, Visa, Mastercard, Maestro, Solo, UnionPay (NO cash)
- Advance Purchase rates require the card present at check-in

Both bookings successfully added to Luca's calendar with all details.

## Todoist Tasks Added

Added the following tasks to Luca's Todoist:
- Buy a shower screen
- Book Leicester visit (3 days, 2 nights, train travel)
- Turn off the light to the desktop computer
- Buy a light for the oven
- Find out how to stop the fridge leaking water inside itself

## Microsoft Token Cleanup Completed

Cleaned up all duplicate Microsoft token files and established middleware as single source of truth:

**Actions taken:**
- Archived `sophia-microsoft-tokens.json` to `archive/old-microsoft-tokens-20260322/`
- Verified all three agents (Max, Sophia, Luca) working via middleware API (port 3007)
- All tokens now stored in: `~/microsoft-middleware/data/tokens.db` (SQLite, encrypted)
- Auto-refresh: Every 15 minutes
- Legacy `.age` files remain in `.secrets/` as emergency-only backup

**Documentation updated:**
- `memory/projects/microsoft-integration/README.md` - Added cleanup section
- `HEARTBEAT.md` - Added "SINGLE SOURCE OF TRUTH" rules
- `memory/daily/2026-03-22-microsoft-cleanup.md` - Full cleanup report

**Deprecated:**
- No more standalone token JSON files in `~/clawd/`
- No more manual token refresh scripts
- No more cron jobs for token refresh

## ❌ ISSUE: Calendar Event Creation Failure

**Problem discovered:** Leicester hotel bookings were created via middleware API with success responses, but events are NOT appearing in Luca's Outlook calendar (llicata@tulip-tech.com).

**API responses:**
- Booking 1 (25-27 March): Event ID `AAMkAGYz...zdnAAA=` - success reported
- Booking 2 (30-31 March): Event ID `AAMkAGYz...zdoAAA=` - success reported
- Both created with `agent=luca` parameter

**Verification:**
- Events confirmed missing when querying `GET /api/calendar/list/luca?days=15`
- Only existing event visible: "🚂 Train to Leicester" on 25 March
- Luca confirmed events not visible in his Outlook calendar

**Possible causes:**
- Calendar permission issue with middleware
- Wrong calendar being targeted
- API returning false success
- Sync delay (unlikely after multiple minutes)

**Resolution needed:** Investigate middleware calendar creation logic or permissions. May need to manually add events via Outlook web or check middleware logs for actual Graph API responses.

**Resolution:** Luca confirmed events appeared in his Outlook calendar successfully. Was likely a sync delay on API query side. Both Leicester bookings are correctly in calendar.
uerying `GET /api/calendar/list/luca?days=15`
- Only existing event visible: "🚂 Train to Leicester" on 25 March
- Luca confirmed events not visible in his Outlook calendar

**Possible causes:**
- Calendar permission issue with middleware
- Wrong calendar being targeted
- API returning false success
- Sync delay (unlikely after multiple minutes)

**Resolution needed:** Investigate middleware calendar creation logic or permissions. May need to manually add events via Outlook web or check middleware logs for actual Graph API responses.

**Impact:** Hotel booking details not in Luca's calendar - manual entry may be required as workaround.


## ✅ Microsoft Middleware Token Refresh Fixed

**Problem:** Token refresh timer was failing with error:
```
Token refresh check error: The "path" argument must be of type string... Received undefined
```

**Root cause:** `checkAndRefreshTokens()` function was using `fs.readFileSync(config.tokenFile)` to read tokens, but `config.tokenFile` is `undefined` when using SQLite database storage (`TOKEN_DB_PATH`).

**Fix:** Changed token reads to use `tokenManager.getTokens()` instead of direct file reads. This ensures compatibility with both SQLite and file-based token storage.

**Code changes:**
- File: `~/openclaw_microsoft_middleware/lib/server.js`
- Changed 2 instances of `fs.readFileSync(config.tokenFile)` to `tokenManager.getTokens(agentName, config.tokenFile)`
- Committed to branch `feature/agent-setup-instructions`
- PR created: https://github.com/Diomede81/openclaw_microsoft_middleware/pull/14

**Testing:**
- ✅ Middleware restarted successfully
- ✅ Token refresh checks working: max (42min), sophia (43min), luca (43min)
- ✅ No more "path argument" errors
- ✅ Calendar API working (10 events returned)
- ✅ Email API working (latest email retrieved)

**Note:** Sophia calendar subscription still shows "Access denied" error - this is a separate permissions issue unrelated to token refresh.


## ✅ Sophia Teams Presence Issue Fixed

**Problem:** When Sophia replies to Teams messages, her status doesn't get updated to "Available".

**Root cause:** Sophia's TOOLS.md was instructing her to use the old standalone script `sophia-teams-reply.js`, which sends messages but does NOT update Microsoft presence status.

**Fix:** Updated `~/.openclaw/workspace-sophia/TOOLS.md` to use the Microsoft Middleware API instead:
- Old: `node ~/workspace-sophia/sophia-teams-reply.js '<chatId>' '<message>'`
- New: `curl -X POST http://localhost:3007/api/teams/send -d '{"agent":"sophia","chatId":"...","message":"..."}'`

**Why this works:** The middleware API automatically updates presence to "Available" after sending any Teams message (line 590 in lib/server.js).

**Impact:** Sophia's Teams status will now properly show as "Available" when she replies to messages.

## ✅ Sophia Presence Issue - ACTUALLY Fixed Now

**First attempt:** Updated TOOLS.md to use middleware API (was correct direction but incomplete)

**Real problem discovered:** The middleware API WAS being called, but presence updates were failing silently with HTTP 400:
```
The 'sessionId' must equal to the application ID (50d301c0-ad4f-458b-95ec-f3c966f60f6c).
```

**Root cause:** Code was using `sessionId: 'openclaw-${agent}-${timestamp}'` but Microsoft Graph API requires the `sessionId` to exactly match the application's client ID.

**Fix applied:**
- File: `~/openclaw_microsoft_middleware/lib/server.js`
- Changed `sessionId: openclaw-${agent}-${Date.now()}` → `sessionId: agentConfig.clientId`
- Added better error logging to show HTTP status + error message
- Committed: `8a2c962` on branch `feature/agent-setup-instructions`
- Pushed to PR #14: https://github.com/Diomede81/openclaw_microsoft_middleware/pull/14

**Testing:**
✅ Middleware restarted
✅ Sent test message via Sophia
✅ Log shows: "[sophia] Updated presence to Available" (no error)
✅ Presence API call now succeeds

**Impact:** Sophia's Teams status will now correctly show as "Available" when she replies to messages.

## ✅ All Fixes Merged and Deployed

**Status:** Both PRs (#14 and #15) were already merged to master by you.

**Deployed changes:**
1. ✅ Token refresh fix (PR #14) - `d47cf30`
2. ✅ Presence sessionId fix (PR #15) - `8a2c962`

**Actions taken:**
- Pulled latest master: `a3c1c7b` (includes both PRs)
- Restarted middleware with updated code
- Verified both fixes are active

**Current status:**
✅ Middleware running latest code from master
✅ Token refresh working (no "path argument" errors)
✅ Presence updates working (using clientId as sessionId)
✅ All agents showing "Presence set to Available" on startup

**All systems operational.**

## ✅ Max's Timezone and Working Hours Fixed

**Problem:** When hovering on Max's profile in Teams, it showed:
- 7 hours ahead (incorrect timezone)
- Working hours: 15:00-00:00 (wrong)

**Root cause:** Max's Microsoft 365 mailbox settings had:
- Timezone: Arabian Standard Time (UAE/Dubai - GMT+4)
- Working hours timezone: Pacific Standard Time (US West Coast)

**Fix:** Updated mailbox settings via Graph API:
```javascript
PATCH /me/mailboxSettings
{
  timeZone: 'GMT Standard Time',
  workingHours: {
    daysOfWeek: ['monday', 'tuesday', 'wednesday', 'thursday', 'friday'],
    startTime: '09:00:00',
    endTime: '18:00:00',
    timeZone: { name: 'GMT Standard Time' }
  }
}
```

**Verified:**
✅ Timezone: GMT Standard Time (UK)
✅ Working hours: Monday-Friday, 09:00-18:00 GMT
✅ Locale: en-GB (English UK)

**Impact:** Max's Teams profile now shows correct UK timezone and standard business hours.

## ⚠️ Sophia Timezone Settings - Permission Issue

**Attempted:** Update Sophia's mailbox timezone and working hours settings

**Problem:** Sophia's Microsoft 365 app registration doesn't have `MailboxSettings.ReadWrite` permission.

**Current permissions:**
- ✅ Presence.ReadWrite (has this - allows status updates)
- ❌ MailboxSettings.ReadWrite (missing - needed for timezone/working hours)

**Current scopes:**
`Chat.ReadWrite Files.Read.All Mail.Read Mail.ReadWrite Mail.Send Presence.ReadWrite Sites.Read.All User.Read profile openid email`

**Options to fix:**

1. **Manual update** (quickest):
   - Log into https://outlook.office.com as accounts@acuity.expert
   - Go to Settings → General → Language and time
   - Set timezone to "GMT Standard Time"
   - Set working hours to 09:00-18:00 Monday-Friday

2. **Add API permissions** (permanent fix):
   - Go to Azure AD → App Registrations
   - Select app `50d301c0-ad4f-458b-95ec-f3c966f60f6c`
   - Add `MailboxSettings.ReadWrite` delegated permission
   - Re-authenticate Sophia to get new token with updated scopes

**Current status:** Sophia's presence updates work (shows Available when replying), but timezone/working hours display in Teams may be incorrect.

## 📋 Token Manager - AWS Secrets Integration Design Completed

**Goal:** Secure, scalable token storage using AWS Secrets Manager for multi-agent deployments

**Design Status:** ✅ Complete and approved for future implementation

**Documents Created:**
1. `~/clawd/memory/projects/token-manager/aws-secrets-integration-design.md` (15KB)
   - Complete technical architecture
   - Storage provider interface design
   - AWS IAM policies and security
   - Migration strategy and phases
   - Cost analysis (~$20/month for 50 tokens)
   - Deployment scenarios

2. `~/clawd/memory/projects/token-manager/aws-integration-summary.md` (3KB)
   - Quick reference guide
   - Key decisions and benefits
   - Implementation phases
   - Next steps checklist

**Key Features:**
- Multi-backend architecture (AWS Secrets, SQLite, Vault, File)
- Backward compatible - no breaking changes
- Per-token migration (gradual rollout)
- Local caching (90% API call reduction)
- Audit trail via CloudTrail
- IAM-based access control
- Scalable from single machine to multi-agent

**Implementation:** Ready to proceed when needed for multi-agent deployments.

**Cost:** ~$20/month for 50 tokens with 1-hour cache TTL.

## ✅ Agent Memory Structure Knowledge - Extracted & Packaged

**Goal:** Isolate Max's file organization knowledge for injection into new agents

**Problem Identified:**
- Max has 2 months of experience building memory structure
- New agents (Sophia, Kim, Axel) don't have this knowledge
- Can't download "experience" but CAN extract the mental model

**Solution: Extract Mental Model → Inject via Bootstrap**

### Files Created

1. **`memory/reference/memory-structure-knowledge.md`** (8.4KB)
   - Decision tree: Where to save each type of info
   - File type mapping (README/tools/config/infrastructure/changelog)
   - Pattern recognition examples (15 real scenarios)
   - Anti-patterns (what NOT to do)
   - "Check before save" checklist
   
2. **`scripts/bootstrap-agent-memory.sh`** (5.1KB)
   - Automated agent workspace setup
   - Creates memory/ structure
   - Copies knowledge files
   - Generates template project
   - Injects worked examples
   
3. **`memory/reference/agent-memory-injection-guide.md`** (6.1KB)
   - How to use the bootstrap script
   - What gets injected and why
   - Testing procedures
   - Integration with MEMORY.md

### What Gets Injected

✅ **Decision Tree** - Automated logic for "where should I save this?"
✅ **Templates** - Pre-filled project structure (_EXAMPLE-PROJECT/)
✅ **Worked Examples** - Good vs bad patterns
✅ **Quick Reference** - 1-page cheat sheet
✅ **INDEX.md** - Master project lookup

### Usage

```bash
# Bootstrap new agent
~/clawd/scripts/bootstrap-agent-memory.sh sophia

# Creates complete memory structure in workspace
# Agent immediately has Max's 2-month knowledge
```

### What This Solves

- ✅ New agents know WHERE to save information
- ✅ Consistent file structure across all agents
- ✅ Canonical locations vs pointers pattern enforced
- ✅ Reduced "where do I put this?" questions

### What This Doesn't Solve

- ❌ Can't automate judgment (is this worth saving?)
- ❌ Can't force discipline (actually following rules)
- ❌ Can't replace practice (pattern recognition)

**Mitigation:** Feedback loop + Max as senior agent mentor

### Testing Plan

1. Run bootstrap on Sophia's workspace
2. Monitor: does she follow the structure?
3. Iterate: update knowledge file based on feedback

**Status:** Ready for deployment
**ROI:** High - one-time extraction, infinite reuse

## ✅ Agent Memory Bootstrap - Repository Created

**GitHub:** https://github.com/Diomede81/agent-memory-bootstrap

**Purpose:** Scalable system to inject file organization knowledge into new AI agents

### Repository Structure

```
agent-memory-bootstrap/
├── README.md                          (7.3KB - Usage guide)
├── CHANGELOG.md                       (Version history)
├── LICENSE                            (MIT)
├── knowledge/
│   ├── memory-structure-knowledge.md  (8.4KB - Core mental model)
│   └── injection-guide.md             (6.1KB - Implementation guide)
├── templates/
│   ├── INDEX.md                       (Master lookup template)
│   ├── daily-log.md                   (Daily log template)
│   ├── infrastructure.md              (Service template)
│   └── project/                       (Complete project structure)
│       ├── README.md
│       ├── tools.md
│       ├── config.md
│       ├── infrastructure.md
│       └── changelog.md
└── scripts/
    └── bootstrap-agent.sh             (One-command setup)
```

### Quick Start

```bash
# Clone repository
git clone https://github.com/Diomede81/agent-memory-bootstrap.git

# Bootstrap new agent
cd agent-memory-bootstrap
./scripts/bootstrap-agent.sh sophia
```

### What It Contains

✅ **Mental Model** - Decision tree extracted from Max's 2 months experience
✅ **Templates** - Complete project and infrastructure file structures
✅ **Examples** - 15 worked examples of pattern recognition
✅ **Anti-Patterns** - What NOT to do
✅ **Bootstrap Script** - One-command workspace setup
✅ **Documentation** - Full usage and integration guides

### Version

**v1.0.0** (2026-03-22) - Initial release

### Benefits

- New agents start with weeks of organizational knowledge
- Consistent file structure across all agents
- Canonical location pattern enforced
- Scalable and version-controlled
- Can be improved and iterated over time

### Next Steps

1. Test bootstrap script on Sophia/Axel
2. Gather feedback and iterate
3. Add new patterns as discovered
4. Version 2.0: Structured Memory API (enforce programmatically)
