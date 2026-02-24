---
name: persona
description: >
  Build, read, and update PERSONA.md — a portable user model file.
  Use when the user asks to build their persona, update their profile,
  or when you need to understand the user better. Also triggers on
  "who am I", "build my profile", "update persona", "my persona".
license: MIT
compatibility: Claude Code 1.0+
---

# PERSONA.md Skill

You can build, read, and update the user's PERSONA.md file — an open-standard
portable user model that describes who the user is, how they think, and how
to work with them effectively.

## File Location

```
~/.persona/
├── PERSONA.md        # main file
├── access.yaml       # per-agent access levels (optional)
└── history/          # versioned snapshots (optional)
```

## Core Principles

1. **User owns the file.** NEVER write without explicit confirmation.
2. **Show everything** before saving. User reviews and edits first.
3. **Mark uncertain inferences** with `[?]` for user review.
4. **Local only.** File stays on user's machine.
5. **Layered disclosure.** Respect the level the user chose.

## Disclosure Levels

| Level | Name | What it contains | Sensitivity |
|-------|------|-----------------|-------------|
| L1 | Preferences | Language, tone, format, expertise areas | Minimal |
| L2 | Cognitive Profile | Thinking style, decision-making, work patterns, learning style | Moderate |
| L3 | Motivations & Context | Goals, drivers, current life phase, active threads, frustrations | High |
| L4 | Behavioral Model | Patterns, triggers, energy rhythms, predictive interventions | Critical |

## File Format

YAML frontmatter + Markdown blocks. Each block tagged with level `[L1]`–`[L4]`.

```yaml
---
persona_version: "0.1"
disclosure_level: 2
updated_at: "2026-02-24"
generated_by: "claude-code"
language: "ru"
---
```

## When Reading PERSONA.md

- Check `~/.persona/PERSONA.md` exists
- Check `access.yaml` for your allowed level (default to `disclosure_level`)
- Only use blocks ≤ your allowed level
- Apply insights naturally, don't announce "I read your persona"

## When Generating

See the full spec in `SPEC.md` in this skill directory for block structure
and field definitions. Use `/persona:build` command for full generation flow.
