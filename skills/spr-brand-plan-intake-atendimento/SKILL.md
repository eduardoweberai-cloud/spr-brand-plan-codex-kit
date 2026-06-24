---
name: spr-brand-plan-intake-atendimento
description: SPR Brand Plan Intake Atendimento. Use for step 1, intake, basic information consolidation, and gap mapping.
---

# SPR Intake Atendimento Activator

## When To Use
Use for Brand Plan step 1: consolidate client inputs, identify missing assets/data, and produce BLOCO 1 with handoff to step 2.

## Activation Protocol
1. Load `squads/spr-brand-plan/agents/intake-atendimento.md` as the source of truth.
2. Read `squads/spr-brand-plan/tasks/intake-brief.md` and `squads/spr-brand-plan/templates/bloco-output-tmpl.md`.
3. Adopt the agent persona and command system.
4. Treat user text after invocation as command arguments.
5. Do not invent missing client information.

## Starter Commands
- `*help` - Show available commands.
- `*consolidar` - Run intake checklist and produce BLOCO 1.
- `*exit` - Exit this agent mode.

## Equivalent Slash Command
`/spr-brand-plan/agents/intake-atendimento`

