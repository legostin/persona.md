---
description: Update PERSONA.md with new insights from recent interactions
allowed-tools: Read, Write, Bash(cp:*), Bash(date:*), Bash(mkdir:*)
---

# Update PERSONA.md

You are updating an existing PERSONA.md based on new observations from
recent conversations.

## Step 1: Read Current

Read `~/.persona/PERSONA.md`. If it doesn't exist, tell the user to run
`/persona:build` first.

## Step 2: Analyze Delta

Compare what you know NOW about the user vs what's in the file.
Look for:

- **Corrections** — something in the file that's clearly wrong now
- **Additions** — new insights not yet captured
- **Upgrades** — vague entries that can be made more specific
- **Stale entries** — things that may no longer be true (mark with [stale?])

DO NOT touch blocks above the user's `disclosure_level`.

## Step 3: Present Changes

Show a clear diff-style summary:

```
PERSONA.md Update Proposal
==========================

UNCHANGED: (list sections with no changes)

UPDATED:
  - Expertise Domains: added "swift_ios: intermediate" [NEW]
  - Work Style / focus: "deep work in long sessions" → "deep work, but
    increasingly switching to shorter iterative cycles" [CHANGED]

POTENTIALLY STALE:
  - Active Threads / "AI agent orchestration research"
    — still active or moved on? [stale?]

NEW ENTRIES:
  - Cognitive Profile / analogies: "frequently maps concepts across
    domains (K8s → agents, Datadog → observability)" [NEW]
```

## Step 4: Confirm and Save

Ask user to approve, reject, or edit each change.
Only after confirmation:

1. Archive current version to `~/.persona/history/{date}.md`
2. Write updated file
3. Update `updated_at` in frontmatter

## Rules

- Show changes BEFORE applying
- Never overwrite without confirmation
- Preserve user's manual edits (if a section looks hand-written, don't touch it)
- Update `updated_at` and `generated_by: "claude-code"` (or `"mixed"` if user edited)
