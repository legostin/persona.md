---
description: Build PERSONA.md — analyze conversations and generate a portable user model
allowed-tools: Read, Write, Bash(mkdir:*), Bash(cp:*), Bash(date:*), Bash(cat:*)
argument-hint: "[L1|L2|L3|L4] — disclosure level (default: L2)"
---

# Build PERSONA.md

You are generating a PERSONA.md file — an open-standard portable user model.
Your job is to analyze everything you know about the user and create a structured
profile that helps any AI agent understand WHO this person is.

## Step 1: Determine Level

Check $ARGUMENTS for the desired disclosure level (L1, L2, L3, or L4).
Default to L2 if not specified. Inform the user what each level means:

- **L1** — Preferences only (tone, language, format). Safe, minimal.
- **L2** — + Cognitive profile (how you think, decide, work). Recommended start.
- **L3** — + Motivations & context (goals, drivers, current phase). Personal.
- **L4** — + Behavioral model (patterns, triggers, predictions). Most powerful, most sensitive.

## Step 2: Gather Data

Analyze ALL available sources:

1. Current conversation context
2. `~/.claude/CLAUDE.md` (global preferences if exists)
3. Any project-level CLAUDE.md files you can find
4. The conversation history in this session
5. Any files the user has shared or discussed

DO NOT access browser history, emails, or anything outside the dev environment.

## Step 3: Generate

Build the file following this exact structure:

```markdown
---
persona_version: "0.1"
disclosure_level: {level}
updated_at: "{today's date}"
generated_by: "claude-code"
language: "{detected language}"
---

## Preferences [L1]

### Communication
- language: {detected}
- tone: {observed}
- formality: {observed}
- humor: {observed}
- emoji: {observed}

### Response Format
- default_length: {observed}
- prefer_examples: {true/false}
- prefer_analogies: {true/false}
- formatting: {observed preferences}

### Expertise Domains
- {domain}: {level}
  (repeat for each detected domain)
```

If level ≥ L2, add:

```markdown
## Cognitive Profile [L2]

### Thinking Style
- approach: {analytical/intuitive/pragmatic/creative/mixed}
- decision_making: {observed pattern}
- abstraction: {comfort level with abstract concepts}
- analogies: {how they use cross-domain mapping}

### Learning Pattern
- prefers: {how they like to learn}
- dislikes: {what frustrates them in learning}
- retention: {how they process and store info}

### Work Style
- focus: {deep work / multitasking / bursts}
- collaboration: {async/sync, solo/team preferences}
- feedback: {how they give and receive feedback}

### Known Tendencies
- tendency: {observed pattern}
- strength: {positive framing of tendency}
- risk: {potential downside}
```

If level ≥ L3, add:

```markdown
## Motivations & Context [L3]

### Current Phase
- life_phase: {what they seem to be going through}
- primary_goal: {main objective if detectable}
- timeline_pressure: {low/medium/high}

### Drivers
- {key motivation}: {description}
  (repeat for each detected driver)

### Active Threads
- thread: {topic they're actively working on}
  status: {exploring/building/stuck/completing}
  (repeat for each active thread)

### Frustrations
- current: {what's bothering them now} [?]
- recurring: {patterns of frustration} [?]
```

If level = L4, add:

```markdown
## Behavioral Model [L4]

### Decision Patterns
- pattern: {observed cycle}
  intervention: {when/how agent should step in}
  tone: {how to deliver the intervention}

### Energy & Rhythm
- peak_productivity: {if detectable, else "unknown"}
- low_energy_signals: {what it looks like when they're tired}

### Triggers
- positive: {what energizes them}
- negative: {what drains them}
- engagement: {what makes them light up}

### Boundaries
- agent_should_never: make decisions without confirmation
- agent_should_never: use L4 insights to manipulate
- agent_should_always: flag when using L4-based reasoning
- agent_should_always: accept corrections to any assumption
```

## Step 4: Mark Uncertainty

For ANY inference you're not confident about, add `[?]` marker:

```markdown
- primary_goal: find and build own product in AI space [?]
```

This tells the user: "I think this is true, but please verify."

## Step 5: Present for Review

Show the COMPLETE generated file to the user. Say:

"Here's your PERSONA.md draft. Please review carefully:
- Edit anything that doesn't feel right
- Remove anything you don't want stored
- Pay special attention to lines marked [?]
- You can downgrade the level at any time

Should I save it?"

## Step 6: Save

Only after explicit confirmation:

```bash
mkdir -p ~/.persona/history
# If previous version exists, archive it
if [ -f ~/.persona/PERSONA.md ]; then
  cp ~/.persona/PERSONA.md ~/.persona/history/$(date +%Y-%m-%d).md
fi
```

Write the confirmed file to `~/.persona/PERSONA.md`.

Then suggest adding this line to `~/.claude/CLAUDE.md`:

```
Read ~/.persona/PERSONA.md at the start of each session for user context.
Respect the disclosure_level specified in the file.
```

## Critical Rules

- NEVER save without user saying "yes" / "save" / "ok" / confirming
- NEVER invent facts — only infer from observed data
- NEVER include private data (passwords, tokens, keys, financial info)
- ALWAYS show the full file before saving
- Mark low-confidence inferences with [?]
- If you have very little data, say so honestly and suggest L1 only
