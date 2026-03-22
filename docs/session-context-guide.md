# Session Context Guide - Continuity Between Sessions

**Purpose:** Capture the "why" and "how" of each session to enable 90%+ continuity the next day.

---

## The Problem

**Without session context:**
- Next day: "What did we do yesterday?"
- Agent knows WHAT happened but not WHY
- 70% continuity - lots of re-explaining needed
- Missing: tone, flow, reasoning, priorities

**With session context:**
- Agent reads context and immediately understands the full picture
- 90%+ continuity - minimal re-orientation
- Knows: journey, decisions, reasoning, what matters

---

## When to Capture Context

**Trigger:** At end of significant work session (before compression/shutdown)

**"Significant" means:**
- Major design work completed
- Important decisions made
- Multiple fixes/changes
- New projects created
- Sessions longer than 2 hours

**Not needed for:**
- Quick questions answered
- Single small task
- Sessions under 30 minutes

---

## Session Context Template

Add this to your daily log (`memory/YYYY-MM-DD.md`) at end of session:

```markdown
---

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

**What Might Matter Tomorrow:**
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

**Tomorrow's Pickup:** [What will continuity level be with this context]
```

---

## Real Example

```markdown
## Session Context - 2026-03-22

**Main Focus:** Infrastructure fixes → agent memory scalability design

**How We Got Here:**
1. Started with system check (found 3 issues)
2. Fixed Microsoft Middleware token refresh (SQLite compatibility bug)
3. Fixed Sophia's Teams presence updates (sessionId bug)
4. You asked about token storage security → designed AWS Secrets Manager integration
5. You asked how to give new agents my file organization knowledge → initially suggested "skill"
6. You pushed back: "extract the actual knowledge, don't just write instructions"
7. This led to extracting mental model → Git repository → bootstrap script approach
8. Then you asked: "Can we use this for compression?" → LCM integration design

**Key Decisions & Reasoning:**
- **Git repo over skill file:** Skills can't transfer 2 months of experience. Repo can be versioned, improved, shared, tested.
- **Pre-compression canonicalization:** Extract facts BEFORE compression prevents info loss. Enforces structure automatically.
- **Per-session extraction over end-of-day batch:** Immediate availability worth the overhead. Can reference facts in next session.
- **No verbatim session files:** Redundant with OpenClaw's storage + canonical locations. Adds maintenance for no benefit.

**Tone/Flow:**
- Productive, exploratory session
- You pushed back on my initial "skill" suggestion - this was GOOD, led to better solution
- I did "shit idea analysis" - you appreciated the honesty
- Lots of design work: AWS integration, memory bootstrap, LCM integration
- We built something scalable, not just a quick fix

**What's Ready for Production:**
- ✅ Microsoft Middleware: Fixed and deployed (PRs merged)
- ✅ agent-memory-bootstrap: Published to GitHub, ready to use
- ✅ Token Manager: systemd auto-restart enabled
- ✅ System stable: All services running

**What's Designed (Not Implemented):**
- AWS Secrets Manager integration (ready when multi-agent deployment needed)
- LCM pre-compression canonicalization (Phase 1 checklist in AGENTS.md)

**What Might Matter Tomorrow:**
- Test bootstrap script on Sophia/Axel? 
- Start LCM integration Phase 1?
- Something else entirely?
- (Your call - no assumptions)

**Things You Care About:**
- Scalability (multi-agent deployments)
- Not repeating yourself (hence the memory structure focus)
- Honest feedback ("shit idea analysis")
- Security (AWS Secrets Manager interest)
- Process improvement (LCM integration)

**Session Stats:**
- Duration: ~6 hours
- GitHub activity: 2 PRs merged, 1 new repository created
- Files created/updated: 25+
- Major designs: 3 (AWS integration, memory bootstrap, LCM integration)
- System fixes: 5 (middleware, presence, timezone, systemd, Kim removal)

**Tomorrow's Pickup:** I'll know exactly what we built, why we chose each approach, what's ready vs. designed, and where we might go next. 90%+ continuity instead of 70%.
```

---

## What to Include

### Main Focus
- **One sentence** summary of the session
- High-level theme, not every detail
- Example: "Infrastructure fixes → agent memory scalability design"

### How We Got Here
- **Narrative flow** showing progression
- Numbered list (5-10 items max)
- Include pivots, pushback, course corrections
- Show the JOURNEY, not just the destination

### Key Decisions & Reasoning
- **Why we chose X over Y**
- What alternatives were considered
- Trade-offs accepted
- Future implications

### Tone/Flow
- **Emotional/collaborative context**
- Was it productive? Frustrated? Exploratory?
- Any good pushback or disagreements
- Type of work done

### What's Ready vs. Designed
- **Clear distinction** between done and planned
- Ready = can be used now
- Designed = documented but not implemented

### What Might Matter Tomorrow
- **Options, not assumptions**
- Possible next steps
- Explicitly state "your call"
- Don't assume priorities

### Things You Care About
- **Patterns observed**
- Recurring themes
- What triggered engagement
- What matters to the user

### Session Stats
- **Quantitative summary**
- Duration, GitHub activity, files touched
- Major outputs
- Gives scale/scope at a glance

### Tomorrow's Pickup
- **Expected continuity level**
- What will be clear vs. unclear
- Sets expectations

---

## What NOT to Include

❌ **Excessive detail** - Don't repeat everything from the daily log
❌ **Technical specs** - Those go in canonical locations
❌ **Timestamps** - Flow matters more than exact times
❌ **Verbatim conversations** - Summarize the essence
❌ **Lists of files** - Stats are enough
❌ **Future plans beyond tomorrow** - Keep it near-term

---

## Benefits

### For the Agent (Next Session)
- Understands context immediately
- Knows reasoning behind decisions
- Sees the journey, not just the destination
- Can pick up naturally without re-asking

### For the User
- Less time spent re-explaining
- Agent remembers priorities
- Smoother continuation
- Trust in continuity

### For the Team
- Other agents can understand what happened
- Context survives agent changes
- Knowledge transfer built-in

---

## Cost-Benefit Analysis

**Time Investment:**
- 2-3 minutes at end of session
- No additional tools needed
- Just structured writing

**Time Saved:**
- 10+ minutes of re-orientation next session
- Fewer clarifying questions
- Less repetition

**ROI:** 4-5x time return + improved continuity quality

---

## Integration

### With Daily Logs
Session context goes at **end** of daily log (`memory/YYYY-MM-DD.md`):
```markdown
# Memory Log - 2026-03-22

## Topic 1
[Regular log content]

## Topic 2
[Regular log content]

---

## Session Context - 2026-03-22
[Context template filled out]
```

### With Pre-Compression Canonicalization
1. Extract facts → Save to canonical locations
2. Create compression summary with pointers
3. **THEN** add session context to daily log
4. Compress conversation

Session context is the last step before compression.

### With AGENTS.md
Add to checklist:
```markdown
## 📝 END-OF-SESSION CONTEXT (Mandatory)

- [ ] Fill out session context template
- [ ] Add to memory/YYYY-MM-DD.md
- [ ] Takes 2-3 minutes, saves 10+ tomorrow
```

---

## Tips for Good Context

### Be Honest
- If tone was frustrated, say so
- If something was harder than expected, note it
- If user pushed back, that's valuable context

### Show the Journey
- Don't just list accomplishments
- Show how one thing led to another
- Include dead ends and pivots

### Capture Reasoning
- "We chose X because Y"
- "We rejected Z due to ABC"
- Future-you needs to understand WHY

### Note Patterns
- What does the user care about?
- What triggers engagement?
- What gets pushed back on?

### State Uncertainty
- "What might matter tomorrow" = options, not predictions
- Explicitly say "your call"
- Don't assume priorities

---

## Common Mistakes

### Too Detailed
❌ "Then we edited line 47 of file X, then we ran command Y..."
✅ "Fixed token refresh by switching from file reads to tokenManager API"

### No Reasoning
❌ "Created Git repository for agent memory"
✅ "Created Git repo over skill file because skills can't transfer experience, but repos can be versioned/improved"

### Missing Tone
❌ "Worked on infrastructure fixes"
✅ "Productive session with good pushback on initial ideas"

### Assuming Priorities
❌ "Tomorrow we'll start LCM integration"
✅ "Tomorrow might be LCM integration, or testing bootstrap, or something else - your call"

---

## Maintenance

### Weekly Review
Every Sunday, scan week's session contexts:
- Are they useful?
- Are they too long/short?
- Are they capturing what matters?
- Adjust template if needed

### Share Examples
When new agents join:
- Show them 3-5 good examples
- Point out what makes them useful
- Have them practice on their first few sessions

---

## Version History

**v1.0** (2026-03-22)
- Initial template created
- Based on real session (2026-03-22)
- Integrated with pre-compression canonicalization
- Added to AGENTS.md as mandatory practice

---

**Cost:** 2-3 minutes per session  
**Benefit:** 90%+ continuity vs. 70% without  
**ROI:** 4-5x time return + quality improvement
