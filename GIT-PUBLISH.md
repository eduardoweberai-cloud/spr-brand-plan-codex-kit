# Publicar este kit no Git

Este kit pode ir para um repositorio Git. Ele nao precisa do `C:\workspace` inteiro; publique apenas esta pasta.

## O que versionar

Versione estes itens:

- `spr-brand-plan/`
- `commands/`
- `skills/`
- `install.ps1`
- `README-INSTALACAO.md`
- `COMMANDS.md`
- `MANIFEST.md`
- `AGENTS_APPEND.md`
- `.gitignore`

Nao versione `.env`, tokens, outputs de cliente, logs ou zips.

## Criar repo local

No PowerShell:

```powershell
cd "C:\Users\duduw\Downloads\TECNOLOGIA\Planos\Projetos\2026-06-24-spr-brand-plan-install-kit"
git init
git add .
git status
git commit -m "Add SPR Brand Plan Codex install kit"
```

## Subir para GitHub

Crie um repositorio vazio no GitHub, por exemplo `spr-brand-plan-codex-kit`, e rode:

```powershell
git branch -M main
git remote add origin https://github.com/SEU-USUARIO/spr-brand-plan-codex-kit.git
git push -u origin main
```

Se for um repo privado, adicione seu colega como colaborador no GitHub.

## Como o colega instala

Ele clona o repo:

```powershell
git clone https://github.com/SEU-USUARIO/spr-brand-plan-codex-kit.git
cd spr-brand-plan-codex-kit
```

Depois instala no workspace dele:

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1 -TargetRoot C:\workspace -Force
```

Se o workspace dele estiver em outro caminho:

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1 -TargetRoot "D:\Projetos\workspace" -Force
```

Depois ele deve abrir/reabrir o Codex dentro do `TargetRoot` e procurar:

```text
$spr-brand-plan
$spr-brand-plan-byron-sharp
$spr-brand-plan-mark-ritson
```

## Atualizar depois

Quando voce alterar agentes, commands ou skills:

```powershell
git add .
git commit -m "Update SPR Brand Plan kit"
git push
```

O colega atualiza com:

```powershell
git pull
powershell -ExecutionPolicy Bypass -File .\install.ps1 -TargetRoot C:\workspace -Force
```

