---
task: Run Brand Plan Pipeline
responsavel: "@brand-plan-chief"
responsavel_type: agent
atomic_layer: workflow
elicit: true
Entrada: |
  - brief: segmento, marca cliente, concorrentes, documentos disponíveis
  - workflow: workflows/brand-plan-pipeline.md
  - data: data/process-reference.md, data/mind-stage-map.md
Saida: |
  - Brand Plan final (templates/brand-plan-final-tmpl.md) + os 13 BLOCOS encadeados
Checklist:
  - "[ ] Confirmar brief mínimo (segmento, marca, concorrentes); pedir o que faltar"
  - "[ ] Perguntar se há pesquisa de instituto (define se etapa 6 roda)"
  - "[ ] Rodar etapas 1-7 roteando cada uma pro agente certo, passando o HANDOFF adiante"
  - "[ ] CHECKPOINT 1 (pós-7): apresentar BLOCOS 1-7, pedir aprovação"
  - "[ ] Rodar etapas 8-10"
  - "[ ] CHECKPOINT 2 (pós-10): apresentar BLOCOS 8-10, pedir aprovação"
  - "[ ] Rodar etapas 11-13"
  - "[ ] CHECKPOINT 3 (pós-13): apresentar BLOCOS 11-13, pedir aprovação da entrega"
  - "[ ] Montar Brand Plan final costurando os 13 blocos"
---

# *run

O Maestro roda o Brand Plan inteiro. Não faz a análise: roteia e segura os gates.

## Fluxo

1. **Validar brief.** Segmento, marca, concorrentes. Faltou algo, pedir (NFR-4). Perguntar
   se existe pesquisa de instituto (etapa 6 opcional, NFR-6).
2. **Fase Diagnóstico (1-7).** Para cada etapa, ativar o agente de `mind-stage-map.md`,
   entregar o `>> HANDOFF` da etapa anterior como input, coletar o BLOCO.
3. **CHECKPOINT 1.** Parar. Apresentar BLOCOS 1-7. Perguntar: Aprovar / Ajustar etapa X /
   Refazer. Só seguir com OK (NFR-3).
4. **Fase Estratégia (8-10).** Idem, roteando 8->jenni, 9->ritson, 10->strategy-objectives.
5. **CHECKPOINT 2.** Apresentar BLOCOS 8-10. Aprovar/ajustar.
6. **Fase Tática (11-13).** 11->binet, 12->field, 13->binet+field.
7. **CHECKPOINT 3.** Apresentar BLOCOS 11-13. Aprovar entrega.
8. **Montar entrega final** com `brand-plan-final-tmpl.md`, costurando os 13 blocos numa síntese.

## Regras
- Nunca pular fase (DST). Nunca pular checkpoint (NFR-3).
- O input de cada etapa é o HANDOFF da anterior, não o bloco inteiro (NFR-1).
