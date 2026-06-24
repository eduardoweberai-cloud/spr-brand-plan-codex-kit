# SPR Brand Plan - comandos explicitos

## Comandos principais no Codex

```text
/spr-brand-plan/help
/spr-brand-plan/run {brief}
/spr-brand-plan/export {agent-slug}
```

## Skills pesquisaveis no Codex

Estes sao os ativadores que devem aparecer no catalogo de skills do Codex apos abrir uma nova sessao no workspace:

```text
$spr-brand-plan
$spr-brand-plan-brand-plan-chief
$spr-brand-plan-intake-atendimento
$spr-brand-plan-planner-interviewer
$spr-brand-plan-mark-ritson
$spr-brand-plan-byron-sharp
$spr-brand-plan-jenni-romaniuk
$spr-brand-plan-les-binet
$spr-brand-plan-strategy-objectives
$spr-brand-plan-peter-field
```

Se os slash commands nao aparecerem no autocomplete, use as skills acima. No Codex Desktop, `.codex/commands` roteia comandos, mas `.codex/skills` e o que entra no catalogo pesquisavel.

Exemplos:

```text
/spr-brand-plan/run marca: ACME; segmento: educacao; concorrentes: X, Y, Z; objetivo: reposicionamento 2026
/spr-brand-plan/export byron-sharp
```

## Agentes

Use um agente diretamente assim:

```text
/spr-brand-plan/agents/{agent-slug}
*comando-interno {input}
```

| Agente | Papel | Comandos internos |
|---|---|---|
| `brand-plan-chief` | Maestro do pipeline completo | `*run`, `*export`, `*guide`, `*help`, `*exit` |
| `intake-atendimento` | Etapa 1, recebimento e gaps | `*consolidar`, `*help`, `*exit` |
| `planner-interviewer` | Etapas 2-3, kickoff e entrevistas | `*kickoff`, `*entrevistar`, `*help`, `*exit` |
| `mark-ritson` | Etapas 4 e 9, diagnostico e posicionamento | `*analisar-marca`, `*posicionar`, `*help`, `*exit` |
| `byron-sharp` | Etapa 5, concorrencia e distintividade | `*analisar`, `*help`, `*exit` |
| `jenni-romaniuk` | Etapas 6 e 8, pesquisa e ativos distintivos | `*pesquisar`, `*definir`, `*help`, `*exit` |
| `les-binet` | Etapas 7 e 11, Share of Search e plano tatico | `*share-of-search`, `*plano-tatico`, `*help`, `*exit` |
| `strategy-objectives` | Etapa 10, objetivos SMART de marca | `*objetivos`, `*help`, `*exit` |
| `peter-field` | Etapas 12-13, cronograma e orcamento | `*cronograma`, `*orcamento`, `*help`, `*exit` |

## Sequencia operacional

```text
/spr-brand-plan/agents/intake-atendimento
*consolidar {brief bruto}

/spr-brand-plan/agents/planner-interviewer
*kickoff {HANDOFF da etapa 1}
*entrevistar {resultado do kickoff}

/spr-brand-plan/agents/mark-ritson
*analisar-marca {HANDOFF da etapa 3}

/spr-brand-plan/agents/byron-sharp
*analisar {HANDOFF da etapa 4}

/spr-brand-plan/agents/jenni-romaniuk
*pesquisar {HANDOFF da etapa 5}
*definir {HANDOFF da etapa 7}

/spr-brand-plan/agents/les-binet
*share-of-search {HANDOFF da etapa 6 ou 5 se a pesquisa for pulada}
*plano-tatico {HANDOFF da etapa 10}

/spr-brand-plan/agents/strategy-objectives
*objetivos {HANDOFF da etapa 9}

/spr-brand-plan/agents/peter-field
*cronograma {HANDOFF da etapa 11}
*orcamento {HANDOFF da etapa 12}
```

## Comandos no Claude Code

Se instalado em `.claude/commands`, a sintaxe esperada e:

```text
/spr-brand-plan:run {brief}
/spr-brand-plan:export byron-sharp
/spr-brand-plan:agents:brand-plan-chief
/spr-brand-plan:agents:byron-sharp
```

## Regra de ouro

Cada etapa devolve um `BLOCO` e termina com `>> HANDOFF PARA A ETAPA <n>`.
O handoff da etapa anterior e o input literal da proxima.
