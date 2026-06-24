# SPR Brand Plan Squad

Roda o processo de **Brand Plan da SPR** de ponta a ponta (13 etapas, 3 fases) usando
especialistas de marca reais **clonados** como personas dos agentes, no lugar do
"estrategista genérico" dos prompts. O squad é a **fonte canônica**: cada agente é
exportável como **Custom GPT** do ChatGPT (superfície atual do time) ou **Gemini Gem**.

## Por que existe

O processo de Brand Plan da SPR já segue, sem citar o nome, o método dos maiores
especialistas de marca do mundo. E esses especialistas já estão clonados no
clone-mind-spr. Este squad liga uma coisa na outra: a mente certa em cada etapa, com
encadeamento automático entre elas.

| Fase | Etapas | Agentes |
|------|--------|---------|
| Diagnóstico | 1-7 | intake-atendimento, planner-interviewer, mark-ritson, byron-sharp, jenni-romaniuk, les-binet |
| Estratégia | 8-10 | jenni-romaniuk, mark-ritson, strategy-objectives |
| Tática | 11-13 | les-binet, peter-field |

Maestro (`brand-plan-chief`) orquestra, segura os 3 checkpoints (fim de cada fase) e
garante o contrato de encadeamento (cada etapa devolve um BLOCO terminando em `>> HANDOFF`).

## Mentes clonadas (motor invisível)

- **byron-sharp** (etapa 5): Ehrenberg-Bass, distintividade, CEPs.
- **mark-ritson** (etapas 4, 9): DST, posicionamento, brand codes.
- **jenni-romaniuk** (etapas 6, 8): mental availability, Distinctive Brand Assets.
- **les-binet** (etapas 7, 11-13): Share of Search, 60:40, ESOV.
- **peter-field** (etapas 12-13): eficácia, cost of dull, split de verba.

Personas derivam de `C:/workspace/products/clone-mind-spr/minds/<slug>/system-prompt.txt`.

## Como usar

### No Claude (squad completo)
```
@spr-brand-plan:brand-plan-chief
*run {brief: segmento, marca, concorrentes}
```
O Maestro roda as 13 etapas com checkpoints.

### Exportar pro ChatGPT (Custom GPT)
```
@spr-brand-plan:brand-plan-chief
*export byron-sharp
```
Gera o pacote de Custom GPT (Name, Description, Instructions, starters) em
`Planos/Projetos/spr-brand-plan-ia/`. Já existe o exemplo da etapa 5 lá.

## Estrutura

```
spr-brand-plan/
├── squad.yaml                 # manifest + pipeline + handoffs + NFRs
├── agents/                    # 9 agentes (maestro + 5 mentes + 3 operacionais)
├── tasks/                     # 10 tasks (1 por agente + run-pipeline + export)
├── workflows/
│   └── brand-plan-pipeline.md # orquestração das 13 etapas + checkpoints
├── templates/
│   ├── bloco-output-tmpl.md   # contrato BLOCO + HANDOFF
│   └── brand-plan-final-tmpl.md
└── data/
    ├── process-reference.md   # as-is do processo SPR
    └── mind-stage-map.md      # roteamento mente -> etapa
```

## Contrato (NFRs)

1. Encadeamento: BLOCO + `>> HANDOFF` é o input da próxima etapa.
2. Mente certa por etapa (mind-stage-map).
3. Checkpoint humano nas etapas 7, 10, 13.
4. No invention: falta de input vira pedido, não preenchimento.
5. Fonte canônica = squad; GPT é export (editar o agente, reexportar o GPT).
6. Etapa 6 (pesquisa de instituto) é opcional.

## Referências
- Proposta: `Planos/Briefings/2026-06-18-spr-brand-plan-ia-proposta.md`
- Mapa Miro: https://miro.com/app/board/uXjVHEXVHFY=
- Memória: `[[mente-clonada-como-motor-invisivel-de-processo]]`
