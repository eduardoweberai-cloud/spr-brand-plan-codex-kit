---
workflow: Brand Plan Pipeline (SPR)
owner: "@brand-plan-chief"
phases: 3
steps: 13
checkpoints: [7, 10, 13]
---

# Brand Plan Pipeline (13 etapas, 3 fases, 3 checkpoints)

Orquestração canônica do Brand Plan da SPR. O `brand-plan-chief` (Maestro) roda esta
sequência. A regra de ouro é o CONTRATO DE ENCADEAMENTO (NFR-1): cada etapa termina
com uma seção `>> HANDOFF PARA A ETAPA <n>` que é o input literal da etapa seguinte.

## Diagrama (resumo)

```
FASE 1 - DIAGNÓSTICO
 1 intake-atendimento     -> BLOCO 1  -> 2
 2 planner-interviewer     (kick-off)
 3 planner-interviewer    -> BLOCO 2-3 -> 4
 4 mark-ritson            -> BLOCO 4  -> 5
 5 byron-sharp            -> BLOCO 5  -> 6 (ou 7 se 6 pulada)
 6 jenni-romaniuk (OPC)   -> BLOCO 6  -> 7
 7 les-binet              -> BLOCO 7  -> [CHECKPOINT 1] -> 8
FASE 2 - ESTRATÉGIA
 8 jenni-romaniuk         -> BLOCO 8  -> 9
 9 mark-ritson           -> BLOCO 9  -> 10
10 strategy-objectives    -> BLOCO 10 -> [CHECKPOINT 2] -> 11
FASE 3 - TÁTICA
11 les-binet              -> BLOCO 11 -> 12
12 peter-field            -> BLOCO 12 -> 13
13 peter-field            -> BLOCO 13 -> [CHECKPOINT 3] -> ENTREGA FINAL
```

## Execução etapa a etapa

| # | Etapa | Agente | Entrada | Saída |
|---|-------|--------|---------|-------|
| 1 | Recebimento de Infos Básicas | intake-atendimento | brief + documentos do cliente | BLOCO 1 |
| 2 | Kick-off | planner-interviewer | BLOCO 1 | (questionário) |
| 3 | Entrevistas em Profundidade | planner-interviewer | BLOCO 1 + kick-off | BLOCO 2-3 |
| 4 | Análise da Marca | mark-ritson | BLOCO 1 + BLOCO 2-3 | BLOCO 4 |
| 5 | Análise da Concorrência | byron-sharp | BLOCO 4 + lista de concorrentes | BLOCO 5 |
| 6 | Pesquisa de Marca (OPCIONAL) | jenni-romaniuk | dados de pesquisa do instituto | BLOCO 6 |
| 7 | Share of Search | les-binet | dados Google Trends da categoria | BLOCO 7 |
| | **CHECKPOINT 1 - fecha Diagnóstico** | humano | BLOCOS 1-7 | aprovar/ajustar |
| 8 | Definições Estratégicas | jenni-romaniuk | BLOCOS 4,5,6,7 | BLOCO 8 |
| 9 | Declaração de Posicionamento | mark-ritson | BLOCO 8 | BLOCO 9 |
| 10 | Objetivos de Marca | strategy-objectives | BLOCO 6 + BLOCO 8 | BLOCO 10 |
| | **CHECKPOINT 2 - fecha Estratégia** | humano | BLOCOS 8-10 | aprovar/ajustar |
| 11 | Plano Tático | les-binet | BLOCO 8 + BLOCO 10 | BLOCO 11 |
| 12 | Cronograma | peter-field | BLOCO 11 | BLOCO 12 |
| 13 | Orçamento | peter-field | BLOCO 11 + BLOCO 12 | BLOCO 13 |
| | **CHECKPOINT 3 - entrega final** | humano | BLOCOS 1-13 | aprovar entrega |

## Regras de orquestração

1. **Nunca pular fase** (DST): Diagnóstico inteiro antes de Estratégia, Estratégia antes de Tática.
2. **Checkpoint é gate humano** (NFR-3): nas etapas 7, 10 e 13 o Maestro PARA, apresenta os BLOCOS da fase e pede aprovação via pergunta (Aprovar / Ajustar etapa X / Refazer). Só avança com OK.
3. **Etapa 6 opcional** (NFR-6): o Maestro pergunta se há pesquisa de instituto. Se não houver, pula a 6 e avisa que awareness/funil na etapa 8 e 10 ficam estimados, não medidos.
4. **Handoff é o input** (NFR-1): cada agente recebe literalmente a seção `>> HANDOFF` da etapa anterior. Sem copia-e-cola manual humano.
5. **Mente certa** (NFR-2): roteamento fixo pela tabela acima (ver também data/mind-stage-map.md).
6. **Entrega final**: após o checkpoint 3, o Maestro monta o Brand Plan em formato de apresentação (templates/brand-plan-final-tmpl.md) costurando os 13 BLOCOS.

## Modo de uso no ChatGPT (export)

Quando o time não está rodando o squad no Claude e sim os Custom GPTs no ChatGPT, a
mesma sequência vale: o output `>> HANDOFF` de um GPT é colado no GPT da etapa
seguinte. Os checkpoints viram a conferência humana entre os GPTs. É o mesmo
contrato, outra superfície (NFR-5).
