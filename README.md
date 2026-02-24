# PERSONA.md

> Open standard for portable AI user models.
> Local-first. User-owned. Agent-agnostic.

Your AI agents know your projects (`CLAUDE.md`, `AGENTS.md`).
They don't know **you**. PERSONA.md fixes that.

## What is it?

A markdown file that describes how you think, work, and what matters to you.
You own it. It lives on your machine. Any AI agent can read it.

Switch from Claude to Cursor to OpenClaw — your persona travels with you.

## Install (Claude Code)

### Plugin (recommended)

```bash
# 1. Add marketplace
/plugin marketplace add legostin/persona-md

# 2. Install plugin
/plugin install persona@persona-md
```

Then in Claude Code:

```
/persona:build L2
```

Claude analyzes your conversation patterns and generates a profile.
You review it, edit, confirm. Done.

### Manual

```bash
git clone https://github.com/legostin/persona-md.git /tmp/persona-md
cp -r /tmp/persona-md/skills/persona/ ~/.claude/skills/persona/
cp -r /tmp/persona-md/commands/ ~/.claude/commands/persona/
```

## Commands

| Command | What it does |
|---------|-------------|
| `/persona:build [L1\|L2\|L3\|L4]` | Generate PERSONA.md from scratch |
| `/persona:update` | Update existing file with new insights |
| `/persona:show` | Display current profile |

## Disclosure Levels

You control how deep the model goes:

| Level | Contains | Use when |
|-------|----------|----------|
| **L1** | Language, tone, format preferences | You want basic personalization |
| **L2** | How you think and make decisions | You want the agent to adapt its approach |
| **L3** | Your goals, motivations, current context | You want the agent to understand *why* |
| **L4** | Behavioral patterns, predictions | You want a true AI partner |

## How it works

```
~/.persona/
├── PERSONA.md          # your profile
├── access.yaml         # who sees what (optional)
└── history/            # version snapshots (optional)
```

Add one line to `~/.claude/CLAUDE.md`:

```
Read ~/.persona/PERSONA.md for user context.
```

That's it. Next session, Claude knows you.

## Plugin Structure

```
persona-md/
├── .claude-plugin/
│   └── plugin.json          # plugin manifest
├── skills/
│   └── persona/
│       ├── SKILL.md         # main skill
│       └── references/
│           └── SPEC.md      # format specification
├── commands/
│   ├── build.md             # /persona:build
│   ├── show.md              # /persona:show
│   └── update.md            # /persona:update
├── README.md
├── LICENSE
└── CHANGELOG.md
```

## Works with

- **Claude Code** — native plugin (this repo)
- **Cursor** — add to `.cursorrules`
- **OpenClaw** — install as AgentSkill (coming soon)
- **Codex** — add to `AGENTS.md` instructions
- **Any LLM tool** — it's just a markdown file

## Principles

1. **You own the file.** No agent writes without your OK.
2. **Local-first.** Never leaves your machine unless you choose.
3. **Human-readable.** Open it in any editor, read it, change it.
4. **Agent-agnostic.** Not tied to any vendor or platform.
5. **Layered privacy.** You choose what to share and with whom.

## Example

```markdown
---
persona_version: "0.1"
disclosure_level: 2
updated_at: "2026-02-24"
generated_by: "claude-code"
language: "en"
---

## Preferences [L1]

### Communication
- language: en
- tone: direct, concise
- formality: informal
- humor: dry

### Expertise Domains
- backend_development: advanced
- react: intermediate
- ml_ops: beginner

## Cognitive Profile [L2]

### Thinking Style
- approach: systems-thinker, builds mental models
- decision_making: researches thoroughly, then commits fast
- analogies: maps across domains frequently

### Work Style
- focus: deep work in 2-3 hour blocks
- feedback: prefers direct, honest critique
- collaboration: async-first, clear artifacts over meetings
```

## Privacy & Ethics

- **No shadow profiles.** The file IS the model. Agents don't build side profiles.
- **No manipulation.** Agents must not use behavioral insights against user interests.
- **Right to delete.** Remove the file, the model is gone. No copies.
- **L4 transparency.** When using deep behavioral insights, agents must flag it.

## Spec

Full specification: [SPEC.md](./skills/persona/references/SPEC.md)

## Contributing

This is an open standard. PRs welcome for:
- Skills for other platforms (Cursor, OpenClaw, Codex, Aider)
- Spec improvements
- Translations

## License

MIT
