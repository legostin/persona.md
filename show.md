---
description: Display current PERSONA.md and optionally summarize it
allowed-tools: Read, Bash(cat:*), Bash(ls:*)
---

# Show PERSONA.md

Read and display `~/.persona/PERSONA.md`.

If the file doesn't exist, tell the user:
"No PERSONA.md found. Run `/persona:build` to create one."

If it exists, display the full contents and add a brief summary:
- When it was last updated
- Current disclosure level
- How it was generated
- Number of [?] markers remaining (if any)
- Suggest `/persona:update` if the file is older than 30 days
