# SPR Brand Plan - Kit de instalacao

Este pacote instala o squad `spr-brand-plan` em uma maquina com AIOX/Codex/Claude Code.

## O que vem no pacote

- `spr-brand-plan/` - fonte canonica do squad: manifest, agentes, tasks, workflow, templates e dados.
- `commands/spr-brand-plan/` - comandos explicitos para Codex/Claude.
- `skills/` - ativadores pesquisaveis do Codex (`$spr-brand-plan`, `$spr-brand-plan-byron-sharp`, etc.).
- `install.ps1` - instalador local para copiar o squad e registrar comandos.
- `COMMANDS.md` - cola rapida dos comandos depois de instalar.
- `AGENTS_APPEND.md` - bloco opcional para colar no `AGENTS.md` do projeto se a maquina nao tiver roteamento de comandos customizados.

## Instalar

Abra PowerShell na pasta deste kit e rode:

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1 -TargetRoot C:\workspace -Force
```

Troque `C:\workspace` pelo projeto AIOX/Codex de destino.

O instalador copia:

- `spr-brand-plan/` para `<TargetRoot>\squads\spr-brand-plan`
- comandos para `<TargetRoot>\.codex\commands\spr-brand-plan`
- skills para `<TargetRoot>\.codex\skills\spr-brand-plan*`
- comandos para `<TargetRoot>\.Codex\commands\spr-brand-plan`
- comandos para `<TargetRoot>\.claude\commands\spr-brand-plan`

## Validar instalacao

Depois de instalar, confira:

```powershell
Test-Path C:\workspace\squads\spr-brand-plan\squad.yaml
Get-ChildItem C:\workspace\.codex\commands\spr-brand-plan -Recurse
Get-ChildItem C:\workspace\.codex\skills\spr-brand-plan* -Recurse
Get-ChildItem C:\workspace\.claude\commands\spr-brand-plan -Recurse
```

Se o projeto usa AIOX completo, tambem pode validar via Squad Creator:

```text
@squad-creator
*validate-squad spr-brand-plan
```

## Usar

No Codex, use:

```text
/spr-brand-plan/run {brief da marca, segmento, concorrentes, objetivos}
```

Ou, pelo catalogo de skills do Codex:

```text
$spr-brand-plan
$spr-brand-plan-byron-sharp
$spr-brand-plan-mark-ritson
```

Para abrir um agente especifico:

```text
/spr-brand-plan/agents/byron-sharp
*analisar
```

Para exportar um agente como Custom GPT:

```text
/spr-brand-plan/export byron-sharp
```

Veja a cola completa em `COMMANDS.md`.
