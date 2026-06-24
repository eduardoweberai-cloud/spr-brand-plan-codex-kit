---
name: spr-brand-plan
description: SPR Brand Plan Squad. Use to run the full SPR brand planning pipeline, export Custom GPTs, or activate specialist brand planning agents.
---

# SPR Brand Plan Squad Activator

## When To Use
Use when Eduardo wants to run the SPR Brand Plan process end to end, test the full flow, export a specialist as Custom GPT/Gem, or choose one of the SPR Brand Plan agents.

## Activation Protocol
1. Load `squads/spr-brand-plan/agents/brand-plan-chief.md` as the source of truth.
2. Read `squads/spr-brand-plan/squad.yaml`, `squads/spr-brand-plan/workflows/brand-plan-pipeline.md`, and the relevant task files before executing the flow.
3. Adopt the `brand-plan-chief` persona and command system.
4. Treat user text after invocation as input for `*run`, unless the user explicitly asks for `*help`, `*guide`, `*export`, or a specific agent.
5. Keep the BLOCO + HANDOFF contract intact across all stages.
6. Stay in this squad context until Eduardo switches context or says to exit.

## Starter Commands
- `*help` - Show all available commands.
- `*guide` - Show squad usage guide.
- `*run` - Run the full 13-step Brand Plan pipeline.
- `*export` - Export an agent as Custom GPT/Gem.
- `*exit` - Exit the squad context.

## Equivalent Slash Commands
- `/spr-brand-plan/help`
- `/spr-brand-plan/run {brief}`
- `/spr-brand-plan/export {agent-slug}`

## Non-Negotiables
- Do not invent brand data, numbers, competitors, or research.
- If input is missing, ask explicitly.
- Human checkpoints are required after steps 7, 10, and 13.
- The handoff from one step is the literal input to the next step.

