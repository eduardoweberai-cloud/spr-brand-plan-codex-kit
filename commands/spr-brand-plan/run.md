# /spr-brand-plan/run

Comando explicito para rodar o Brand Plan completo.

## Resolucao

1. Carregue `squads/spr-brand-plan/agents/brand-plan-chief.md`.
2. Assuma a persona `brand-plan-chief`.
3. Use os argumentos do usuario como entrada do comando interno `*run`.
4. Consulte, quando necessario:
   - `squads/spr-brand-plan/squad.yaml`
   - `squads/spr-brand-plan/workflows/brand-plan-pipeline.md`
   - `squads/spr-brand-plan/data/process-reference.md`
   - `squads/spr-brand-plan/data/mind-stage-map.md`
5. Rode as etapas na ordem, respeitando checkpoints ao fim das etapas 7, 10 e 13.

## Contrato

- Nao invente dados de marca, numeros ou concorrentes.
- Se faltar input, peça explicitamente.
- Cada etapa produz um `BLOCO`.
- O trecho `>> HANDOFF PARA A ETAPA <n>` e o input literal da proxima etapa.

