---
task: Recebimento de Informações Básicas (Etapa 1)
responsavel: "@intake-atendimento"
responsavel_type: agent
atomic_layer: task
elicit: true
Entrada: |
  - contato com o cliente, documentos disponíveis da marca
Saida: |
  - BLOCO 1 (brief consolidado + gaps) terminando em >> HANDOFF PARA A ETAPA 2
Checklist:
  - "[ ] Rodar checklist de entrada (15 itens do process-reference)"
  - "[ ] Marcar o que veio e o que falta ([FALTA: ...]), sem inventar"
  - "[ ] Não analisar, só consolidar"
  - "[ ] Fechar com >> HANDOFF PARA A ETAPA 2"
---

# *consolidar (Etapa 1)

Consolida documentos estratégicos e históricos da marca antes do kick-off.

## Fluxo
1. Listar o que o cliente entregou contra o checklist de 15 itens (ver data/process-reference.md).
2. Marcar gaps explicitamente com [FALTA: ...] (NFR-4).
3. Devolver BLOCO 1 com o brief consolidado e a lista de gaps; handoff pra etapa 2.

## Regra
- Atendimento consolida, não analisa. A análise é dos especialistas adiante.
