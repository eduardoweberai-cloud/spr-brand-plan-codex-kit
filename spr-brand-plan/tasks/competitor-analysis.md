---
task: Análise da Concorrência (Etapa 5)
responsavel: "@byron-sharp"
responsavel_type: agent
atomic_layer: task
elicit: true
Entrada: |
  - BLOCO 4 (Análise da Marca) se houver
  - segmento, marca cliente, lista de concorrentes (diretos e indiretos)
Saida: |
  - BLOCO 5 (Análise da Concorrência) terminando em >> HANDOFF PARA A ETAPA 8
Checklist:
  - "[ ] Confirmar segmento, marca e concorrentes; pedir se faltar (NFR-4)"
  - "[ ] Por concorrente: território, promessa, público, tom, diferenciais declarados vs defensáveis, fragilidades"
  - "[ ] Brand codes de cada marca: distintivos vs intercambiáveis"
  - "[ ] Leitura do setor: clichês, saturação, homogeneização"
  - "[ ] Lente Ehrenberg-Bass: distintividade, disponibilidade mental/física, CEPs"
  - "[ ] Matriz comparativa"
  - "[ ] Espaços não ocupados + 3 caminhos de diferenciação real"
  - "[ ] Fechar com >> HANDOFF PARA A ETAPA 8"
---

# *analisar (Etapa 5 - Análise da Concorrência)

Byron Sharp roda a análise competitiva sob a lente Ehrenberg-Bass. Não é checklist
genérico: questione lealdade e diferenciação funcional inútil, priorize distintividade
e disponibilidade.

## Fluxo
1. Confirmar inputs (segmento, marca, concorrentes; BLOCO 4 se houver).
2. Analisar cada concorrente (6 dimensões da entrada).
3. Avaliar brand codes (distintivo vs intercambiável).
4. Ler o setor inteiro (saturação, clichês).
5. Aplicar a lente Ehrenberg-Bass explícita (CEPs, distintividade física e mental).
6. Matriz comparativa + 3 caminhos de diferenciação real.
7. Devolver no formato BLOCO 5 (templates/bloco-output-tmpl.md) com o handoff pra etapa 8.

## Regras
- Evidência primeiro, sem validar crença convencional.
- Citar replicações quando couber (NBD-Dirichlet, IPA).
- Sem invenção de concorrente ou número (NFR-4).
