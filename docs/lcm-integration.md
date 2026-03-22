# LCM Integration - Pre-Compression Canonicalization

**Purpose:** Use memory structure knowledge to save important facts BEFORE compression, ensuring canonical storage.

---

## The Problem

**Current LCM behavior:**
```
Session conversation → Compress → Summary stored in LCM
```

**Issue:**
- Important facts (API tokens, config changes, deployment info) get buried in summaries
- No canonical location - just compressed narrative
- Can't easily find "what's the GitHub token?" later
- Facts trapped in conversation history

**Example:**
```
User: "GitHub token is ghp_abc123, save it to ~/.secrets/"
Agent: "Saved"
[LCM compresses this conversation]
Summary: "Discussed GitHub authentication, token saved"
```

**Problem:** The actual token value is in the summary, not in `infrastructure/github.md`

---

## The Solution

**Enhanced LCM Flow:**
```
1. Pre-Compression Hook
   ├─ Parse conversation for saveable facts
   ├─ Run facts through decision tree
   ├─ Save to canonical locations
   └─ Record what was saved
   
2. Compress Conversation
   ├─ Remove already-saved facts (reduces size)
   ├─ Keep narrative and context
   └─ Add pointers to saved facts
   
3. Store Summary
   └─ "Discussed GitHub auth → saved to infrastructure/github.md"
```

---

## Fact Extraction Patterns

### What to Extract

**Infrastructure Information:**
- API tokens/keys
- Service URLs
- Credentials
- Port numbers
- Server addresses

**Project Information:**
- Deployment commands
- Configuration changes
- New features added
- Bug fixes
- Team members

**Important Decisions:**
- Architecture choices
- Tool selections
- Process changes

### Extraction Triggers (Regex Patterns)

```javascript
const FACT_PATTERNS = {
  // Tokens/Keys
  token: /(?:token|key|api.?key|secret).*?(?:is|=|:)\s*([a-zA-Z0-9_-]+)/i,
  
  // Credentials
  password: /(?:password|pwd|pass).*?(?:is|=|:)\s*(.+)/i,
  
  // URLs
  url: /(?:url|endpoint|host).*?(?:is|=|:)\s*(https?:\/\/[^\s]+)/i,
  
  // Ports
  port: /(?:port|running on).*?(?:is|=|:)\s*(\d+)/i,
  
  // File locations
  file: /(?:saved|stored|located) (?:in|at|to)\s*([~\/][\w\/.-]+)/i,
  
  // Commands
  command: /(?:run|deploy|execute):\s*`([^`]+)`/,
  
  // Configuration
  config: /(?:set|update|change).*?(?:to|=)\s*(.+)/i
};
```

---

## Pre-Compression Hook Implementation

### Step 1: Extract Facts from Conversation

```javascript
// scripts/extract-facts.js
function extractFacts(conversation) {
  const facts = [];
  
  for (const message of conversation) {
    // Skip system messages
    if (message.role === 'system') continue;
    
    // Extract using patterns
    for (const [type, pattern] of Object.entries(FACT_PATTERNS)) {
      const matches = message.content.match(pattern);
      if (matches) {
        facts.push({
          type,
          value: matches[1],
          context: message.content,
          timestamp: message.timestamp
        });
      }
    }
  }
  
  return facts;
}
```

### Step 2: Categorize Using Decision Tree

```javascript
// scripts/categorize-facts.js
function categorizeFact(fact, conversation) {
  // Run through decision tree from memory-structure-knowledge.md
  
  // Is it project-specific?
  const projectMention = extractProjectName(conversation);
  if (projectMention) {
    return {
      location: `memory/projects/${projectMention}/${getFileType(fact.type)}.md`,
      fact
    };
  }
  
  // Is it infrastructure?
  const serviceMention = extractServiceName(conversation);
  if (serviceMention) {
    return {
      location: `memory/infrastructure/${serviceMention}.md`,
      fact
    };
  }
  
  // Default to daily log with TODO to categorize
  return {
    location: `memory/${getToday()}.md`,
    fact,
    needsCategorization: true
  };
}

function getFileType(factType) {
  const mapping = {
    token: 'config',
    password: 'config',
    url: 'infrastructure',
    port: 'infrastructure',
    file: 'config',
    command: 'tools',
    config: 'config'
  };
  return mapping[factType] || 'README';
}
```

### Step 3: Save to Canonical Locations

```javascript
// scripts/save-facts.js
function saveFacts(categorizedFacts) {
  const saved = [];
  
  for (const {location, fact} of categorizedFacts) {
    // Read existing file
    let content = fs.existsSync(location) 
      ? fs.readFileSync(location, 'utf8')
      : getTemplate(location);
    
    // Append fact to appropriate section
    content += `\n## ${fact.type.toUpperCase()}\n`;
    content += `- **Value:** ${fact.value}\n`;
    content += `- **Context:** ${fact.context}\n`;
    content += `- **Saved:** ${fact.timestamp}\n`;
    
    // Write back
    fs.writeFileSync(location, content);
    
    saved.push({
      location,
      fact: fact.type
    });
  }
  
  return saved;
}
```

### Step 4: Generate Compression Summary with Pointers

```javascript
// scripts/compress-with-pointers.js
function compressWithPointers(conversation, savedFacts) {
  // Traditional LCM compression
  const summary = compressConversation(conversation);
  
  // Add pointers to saved facts
  if (savedFacts.length > 0) {
    summary.append('\n\n**Facts saved:**\n');
    for (const {location, fact} of savedFacts) {
      summary.append(`- ${fact} → ${location}\n`);
    }
  }
  
  return summary;
}
```

---

## Integration with OpenClaw LCM

### Option 1: LCM Plugin Hook

If OpenClaw supports pre-compression hooks:

```json
// openclaw.json
{
  "lcm": {
    "preCompressionHook": "~/agent-memory-bootstrap/scripts/pre-compress-hook.sh",
    "enabled": true
  }
}
```

### Option 2: Wrapper Script

If no native hook support, wrap the compression:

```bash
# scripts/compress-with-canonicalization.sh

# 1. Extract conversation
CONVERSATION=$(openclaw lcm export --recent)

# 2. Extract and save facts
node scripts/extract-facts.js "$CONVERSATION" > /tmp/facts.json
node scripts/categorize-facts.js /tmp/facts.json > /tmp/categorized.json
SAVED=$(node scripts/save-facts.js /tmp/categorized.json)

# 3. Compress with pointers
echo "$SAVED" | openclaw lcm compress --with-metadata

# 4. Update INDEX.md if new files created
node scripts/update-index.js
```

### Option 3: Post-Session Manual Review

Simplest approach - before each compression:

```bash
# After session, before compression:
./scripts/pre-compress-review.sh

# This:
# 1. Shows extracted facts
# 2. Asks where to save each
# 3. Saves to canonical locations
# 4. Then triggers compression
```

---

## Decision Tree for Agent

### Pre-Compression Checklist

Before allowing LCM to compress:

```markdown
### Pre-Compression Canonicalization (MANDATORY)

- [ ] Extract facts from conversation using patterns
- [ ] For each fact:
  - [ ] Is it project-specific?
    - YES: Save to `projects/{project}/{type}.md`
  - [ ] Is it infrastructure?
    - YES: Save to `infrastructure/{service}.md`
  - [ ] Is it a daily event only?
    - YES: Can stay in daily log
- [ ] Update INDEX.md if new projects/services added
- [ ] Generate summary WITH POINTERS to saved facts
- [ ] THEN compress conversation
```

---

## Example Flow

### Conversation
```
User: "Update SuperHire port to 3005, token is abc123"
Agent: "Updated port and saved token"
```

### Pre-Compression Hook Runs

**1. Extract Facts:**
```json
[
  {
    "type": "port",
    "value": "3005",
    "context": "Update SuperHire port to 3005",
    "project": "superhire"
  },
  {
    "type": "token",
    "value": "abc123",
    "context": "token is abc123",
    "project": "superhire"
  }
]
```

**2. Categorize:**
```json
[
  {
    "location": "memory/projects/superhire/infrastructure.md",
    "fact": { "type": "port", "value": "3005" }
  },
  {
    "location": "memory/projects/superhire/config.md",
    "fact": { "type": "token", "value": "abc123" }
  }
]
```

**3. Save:**
```
memory/projects/superhire/infrastructure.md:
## PORT
- Value: 3005
- Updated: 2026-03-22

memory/projects/superhire/config.md:
## TOKEN
- Value: abc123
- Saved: 2026-03-22
```

**4. Compress with Pointers:**
```
Summary: Discussed SuperHire deployment configuration update.

Facts saved:
- port → projects/superhire/infrastructure.md
- token → projects/superhire/config.md
```

---

## Benefits

✅ **Facts in canonical locations** - Easy to find later  
✅ **Thinner summaries** - Less duplication  
✅ **Automatic categorization** - Decision tree enforced  
✅ **Better searchability** - `grep -r "port" memory/projects/superhire/`  
✅ **No lost information** - Everything saved before compression  

---

## Implementation Priority

### Phase 1 (Manual - Immediate)
- Add pre-compression checklist to AGENTS.md
- Agents manually review before compression
- Use decision tree to categorize

### Phase 2 (Semi-Automated - Week 1)
- Script to extract facts (regex patterns)
- Script to suggest categorization
- Agent approves before saving

### Phase 3 (Fully Automated - Week 2-3)
- Automatic extraction and categorization
- Saves to canonical locations
- Generates summary with pointers
- Hooks into LCM compression

---

## Required Files

```bash
agent-memory-bootstrap/
└── scripts/
    ├── pre-compress-hook.sh          # Main hook
    ├── extract-facts.js              # Pattern matching
    ├── categorize-facts.js           # Decision tree
    ├── save-facts.js                 # Write to canonical locations
    └── compress-with-pointers.js     # Generate summary
```

---

## Testing

```bash
# Test fact extraction
echo "GitHub token is ghp_abc123" | node scripts/extract-facts.js

# Test categorization
echo '{"type":"token","value":"ghp_abc123"}' | node scripts/categorize-facts.js

# Test full flow
./scripts/pre-compress-hook.sh --test
```

---

**Next Steps:**
1. Add pre-compression checklist to AGENTS.md
2. Create extraction scripts
3. Test on real conversation
4. Integrate with LCM

**This transforms compression from passive summarization to active canonicalization.**
