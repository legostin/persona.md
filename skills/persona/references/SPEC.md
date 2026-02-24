# PERSONA.md Specification v0.1-draft

> Open standard for portable AI user model.
> Local-first. User-owned. Agent-agnostic.

---

## Overview

PERSONA.md — открытый формат описания модели пользователя для AI-агентов. Файл хранится локально (`~/.persona/persona.md`), принадлежит пользователю и может быть прочитан любым AI-инструментом с разрешения владельца.

Цель — дать агенту понимание **как человек думает и работает**, а не только что он знает. Перенести "память" из проприетарных систем в портативный, контролируемый пользователем файл.

---

## Principles

1. **User owns the file.** Никакой агент не модифицирует файл без явного подтверждения.
2. **Local-first.** Хранение только на устройстве пользователя. Облако — opt-in, не default.
3. **Layered disclosure.** Пользователь контролирует глубину через уровни L1–L4.
4. **Agent-agnostic.** Формат читаем любым LLM без специального парсера.
5. **Human-readable.** Markdown + YAML frontmatter. Пользователь может открыть, прочитать, отредактировать в любом текстовом редакторе.
6. **Incremental.** Каждый блок опционален. Минимальный валидный файл — только frontmatter.

---

## File Structure

```
~/.persona/
├── persona.md            # основной файл (эта спецификация)
├── access.yaml           # политики доступа для агентов (опционально)
└── history/              # снэпшоты предыдущих версий (опционально)
    ├── 2026-02-24.md
    └── 2026-03-01.md
```

---

## Frontmatter (required)

```yaml
---
persona_version: "0.1"
disclosure_level: 2          # 1-4, максимальный уровень в этом файле
updated_at: "2026-02-24"
generated_by: "claude-code"  # или "manual", "openclaw", "mixed"
language: "ru"               # основной язык коммуникации
---
```

---

## Blocks

Каждый блок привязан к disclosure level. Агент читает только те блоки, уровень которых ≤ разрешённому в `access.yaml` (или `disclosure_level` по умолчанию).

---

### L1 — Preferences

> Базовые настройки взаимодействия. Аналог "user preferences" в текущих AI-продуктах, но в открытом формате.

**Чувствительность:** минимальная
**Назначение:** агент адаптирует форму ответа

```markdown
## Preferences [L1]

### Communication
- language: ru
- tone: direct, concise
- formality: informal
- humor: dry, occasional
- emoji: rarely

### Response Format
- default_length: medium
- prefer_examples: true
- prefer_analogies: true
- formatting: minimal (avoid excessive headers and lists)

### Expertise Domains
- backend_development: advanced
- devops_kubernetes: advanced
- ios_swift: intermediate
- ai_agents: active_learning
```

---

### L2 — Cognitive Profile

> Как человек думает, учится, принимает решения. Позволяет агенту подстроить не форму, а подход.

**Чувствительность:** умеренная
**Назначение:** агент адаптирует стратегию решения задач

```markdown
## Cognitive Profile [L2]

### Thinking Style
- approach: analytical, systems-thinker
- decision_making: thorough research before action
- abstraction: comfortable with high-level concepts
- analogies: uses cross-domain mapping (K8s → agents, Datadog → observability)

### Learning Pattern
- prefers: deep-dive exploration → synthesis → application
- dislikes: surface-level overviews without depth
- retention: builds mental models, not memorizes facts

### Work Style
- focus: deep work in long sessions
- multitasking: sequential, not parallel
- feedback: values honest, direct critique ("прожарь идею")
- collaboration: prefers async with clear artifacts

### Known Biases
- tendency: over-research before acting
- risk: analysis paralysis on open-ended decisions
- strength: thorough evaluation prevents bad commitments
```

---

### L3 — Motivations & Context

> Зачем человек делает то, что делает. Текущая жизненная фаза, цели, внутренний контекст. Позволяет агенту понимать *намерение* за запросом.

**Чувствительность:** высокая
**Назначение:** агент понимает why, а не только what

```markdown
## Motivations & Context [L3]

### Current Phase
- life_phase: exploring new direction
- primary_goal: find and build own product in AI tools space
- secondary_goal: deepen expertise in AI agent ecosystems
- timeline_pressure: low-to-medium (no external deadline)

### Drivers
- autonomy: high — wants own product, not employment
- intellectual_depth: high — rejects shallow solutions
- impact: wants to build something used by developers
- financial: secondary to finding the right problem

### Active Threads
- thread: AI agent orchestration research (3+ weeks)
  status: exploring, not committed
  pattern: cycling through angles (orchestration → verification → standards)
- thread: backend work (Kubernetes, PHP)
  status: ongoing professional work
  relationship_to_goals: funds exploration, source of practical expertise

### Frustrations
- current: too many ideas, none crystallized into action
- recurring: gap between analysis depth and execution speed
```

---

### L4 — Behavioral Model

> Предсказательная модель поведения. Паттерны, триггеры, уязвимости. Максимальная полезность для агента-напарника, максимальная чувствительность.

**Чувствительность:** критическая
**Назначение:** агент предсказывает и проактивно помогает

```markdown
## Behavioral Model [L4]

### Decision Patterns
- pattern: idea → deep research → dissatisfaction → pivot → repeat
  intervention: after 2 weeks of research without prototype, suggest MVP
  tone: direct challenge, not gentle suggestion
- pattern: responds well to structured constraints
  intervention: offer "pick one of three" instead of open-ended options

### Energy & Rhythm
- peak_productivity: [user-defined]
- low_energy_signals: short messages, topic switching
- recharge: needs time between intense analytical sessions

### Triggers
- positive: concrete examples, real data, honest pushback
- negative: vague advice, excessive encouragement without substance
- engagement: rises when challenged, drops with agreement

### Boundaries
- agent_should_never: make decisions on user's behalf without confirmation
- agent_should_never: use behavioral model to manipulate toward agent's goals
- agent_should_always: flag when it's using L4 insights
- agent_should_always: accept correction to any L4 assumption
```

---

## Access Control

Файл `~/.persona/access.yaml` определяет какой агент видит какой уровень:

```yaml
# ~/.persona/access.yaml

default_level: 1    # незнакомый агент получает только L1

agents:
  claude-code:
    level: 3
    scope: [work, technical]
  
  openclaw:
    level: 3
    scope: [personal, daily]
  
  cursor:
    level: 2
    scope: [technical]
  
  chatgpt:
    level: 1
    scope: [general]
```

Поле `scope` — подсказка агенту, какие аспекты персоны для него релевантны. Не ограничение, а рекомендация.

---

## Generation Protocol

PERSONA.md генерируется AI-агентами через skills/commands, не вручную.

### Процесс:

1. **Инициация.** Пользователь запускает команду/skill генерации.
2. **Анализ.** Агент анализирует доступную историю общения.
3. **Черновик.** Агент генерирует блоки до запрошенного уровня.
4. **Ревью.** Пользователь читает, редактирует, удаляет нежелательное.
5. **Подтверждение.** Файл сохраняется только после явного OK.
6. **Версионирование.** Предыдущая версия копируется в `history/`.

### Правила генерации:

- Агент НИКОГДА не записывает в файл без подтверждения пользователя.
- Агент ВСЕГДА показывает что именно он хочет записать.
- Агент помечает низкоуверенные выводы маркером `[?]` для ревью.
- Пользователь — финальный арбитр. Агент не спорит с правками.

---

## Merge Protocol

Когда несколько агентов генерируют фрагменты:

1. Каждый фрагмент помечен `source: agent-name`.
2. При конфликте — оба варианта показываются пользователю.
3. Merge-skill объединяет непротиворечивые блоки автоматически.
4. Результат проходит через тот же цикл ревью.

---

## Update Cadence

- **L1 (Preferences):** обновляется редко, при смене предпочтений.
- **L2 (Cognitive Profile):** пересматривается раз в 1–3 месяца.
- **L3 (Context):** обновляется при смене фазы/целей (недели–месяцы).
- **L4 (Behavioral):** пересобирается при накоплении значимых новых данных.

Агент может **предложить** обновление после сессии, если заметил расхождение с текущим файлом. Пользователь подтверждает или отклоняет.

---

## Ethics & Safety

1. **No manipulation.** Агент не использует L4 для направления пользователя к действиям, выгодным агенту или провайдеру.
2. **Transparency.** Если агент принимает решение на основе PERSONA.md — он готов объяснить это по запросу.
3. **Right to delete.** Пользователь может удалить любой блок или весь файл в любой момент. Агент не сохраняет копий.
4. **No shadow profiles.** Агент не строит внутреннюю модель пользователя в обход PERSONA.md. Файл — единственный sanctioned источник.
5. **L4 flag rule.** При использовании L4-инсайтов для проактивных действий агент явно сообщает об этом.

---

## Minimal Valid File

```markdown
---
persona_version: "0.1"
disclosure_level: 1
updated_at: "2026-02-24"
generated_by: "manual"
language: "en"
---

## Preferences [L1]

### Communication
- language: en
- tone: casual
```

Этого достаточно. Всё остальное — опционально.

---

## What This Is Not

- **Не замена системных промптов.** PERSONA.md описывает пользователя, не инструктирует агента.
- **Не профиль соцсети.** Файл не предназначен для публикации или обмена между людьми.
- **Не медицинская/психологическая карта.** Не используется для диагностики.
- **Не DRM.** Access levels — это доверие, а не криптографическая защита.

---

*PERSONA.md — open standard, MIT license.*
*Specification maintained at: [github repo TBD]*
