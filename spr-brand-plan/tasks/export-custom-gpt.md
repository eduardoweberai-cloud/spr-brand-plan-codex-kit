---
task: Exportar agente como Custom GPT (ChatGPT) / Gem (Gemini)
responsavel: "@brand-plan-chief"
responsavel_type: agent
atomic_layer: task
elicit: true
Entrada: |
  - agente alvo (id), ex: byron-sharp
  - persona do agente (este squad) + system-prompt da mente (clone_mind_minds_dir)
Saida: |
  - pacote de config do Custom GPT pronto pra colar no ChatGPT (Name, Description, Instructions, Conversation starters, Knowledge, Capabilities)
Checklist:
  - "[ ] Ler a persona do agente alvo neste squad"
  - "[ ] Montar Instructions = persona (identity + core_principles) + tarefa da etapa + formato BLOCO + HANDOFF"
  - "[ ] Gerar Name, Description e 4 conversation starters"
  - "[ ] Listar Knowledge sugerido (process-reference, brief do cliente)"
  - "[ ] Recomendar capabilities (Web Search on para etapas 5 e 7)"
  - "[ ] Salvar em Planos/Projetos/spr-brand-plan-ia/"
---

# *export {agente}

Gera, a partir de um agente do squad (fonte canônica), o pacote de Custom GPT do ChatGPT
(NFR-5). Mesma lógica porta pra Gemini Gem.

## Fluxo
1. Ler a persona do agente alvo (identity + core_principles + commands/task).
2. Compor o campo Instructions: QUEM VOCÊ É (identity) + SEU TRABALHO (etapa) + O QUE PRECISA
   RECEBER (input) + COMO ANALISAR + FORMATO DE SAÍDA (BLOCO + HANDOFF) + REGRAS.
3. Gerar Name, Description, 4 conversation starters.
4. Sugerir Knowledge (data/process-reference.md, brief do cliente) e capabilities.
5. Salvar o pacote em `C:/Users/duduw/Downloads/TECNOLOGIA/Planos/Projetos/spr-brand-plan-ia/`.

## Referência
- Exemplo pronto: o Byron Sharp etapa 5 em `01-custom-gpt-byron-sharp-etapa5.md`.
- A fonte é sempre o agente do squad; editar o agente e reexportar, nunca o contrário (NFR-5).
