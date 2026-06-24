# Template: BLOCO padronizado de etapa (contrato de encadeamento)

Todo agente do squad devolve sua etapa neste formato. É o que materializa o NFR-1
(encadeamento) e o NFR-5 (export pro Custom GPT). Sem este cabeçalho e este handoff,
a saída não é válida.

```
---
BLOCO <N> — <NOME DA ETAPA>
Marca: <nome> | Segmento: <segmento> | Data: <data> | Etapa: <N>/13

<corpo estruturado específico da etapa, em seções numeradas>

>> HANDOFF PARA A ETAPA <N+1> (<agente da próxima etapa>):
- <item 1 que a próxima etapa consome como input>
- <item 2>
- <item 3>
---
```

## Regras do bloco

1. O cabeçalho `BLOCO <N>` e a linha de identificação (marca/segmento/data/etapa) são obrigatórios.
2. O corpo segue a especificação da etapa em `data/process-reference.md`.
3. A seção `>> HANDOFF` é obrigatória e contém SÓ o que a próxima etapa precisa, já destilado
   (não repetir o bloco inteiro). É o input literal do próximo agente.
4. Se for a última etapa (13), o handoff aponta para o `brand-plan-chief` montar a entrega final.
5. Nada de invenção (NFR-4): se um input faltou, registrar `[FALTA: <o quê>]` em vez de inventar.

## Exemplo (etapa 5)

```
---
BLOCO 5 — ANÁLISE DA CONCORRÊNCIA
Marca: AcmeCar | Segmento: locação de veículos | Data: 2026-06-18 | Etapa: 5/13

1. CONCORRENTES (quadro por concorrente)
2. BRAND CODES (distintivos vs intercambiáveis)
3. LEITURA DO SETOR
4. LENTE EHRENBERG-BASS (distintividade, disponibilidade mental/física, CEPs)
5. MATRIZ COMPARATIVA
6. ESPAÇOS NÃO OCUPADOS + 3 CAMINHOS DE DIFERENCIAÇÃO

>> HANDOFF PARA A ETAPA 8 (jenni-romaniuk):
- 3 a 5 associações desejadas que o espaço competitivo sugere
- brand codes que a marca deveria possuir/reforçar para ser distintiva
- o território não ocupado mais defensável
---
```
