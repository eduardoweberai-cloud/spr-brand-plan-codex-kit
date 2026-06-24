# Bloco opcional para AGENTS.md - SPR Brand Plan

Cole este bloco no `AGENTS.md` do projeto de destino se o Codex local ainda nao souber rotear comandos de squads customizados.

```md
## SPR Brand Plan Command Compatibility

Quando o usuario digitar um comando slash do SPR Brand Plan, trate como comando roteavel do Codex:

1. `/spr-brand-plan/run args` -> carregar `.codex/commands/spr-brand-plan/run.md`.
2. `/spr-brand-plan/export args` -> carregar `.codex/commands/spr-brand-plan/export.md`.
3. `/spr-brand-plan/help` -> carregar `.codex/commands/spr-brand-plan/help.md`.
4. `/spr-brand-plan/agents/name args` -> carregar `.codex/commands/spr-brand-plan/agents/name.md`.
5. Se `.codex/commands` nao existir, tente `.Codex/commands`.

Depois de carregar o arquivo, assuma a persona do agente/comando e execute o pedido usando os argumentos do usuario.
```

