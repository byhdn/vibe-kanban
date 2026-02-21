# Fork Vibe Kanban + version Codex (ChatGPT Plus/Pro)

Ce depot supporte deja nativement **OpenAI Codex**. Cette procedure vous permet de creer votre fork et de l'utiliser avec l'authentification ChatGPT Plus/Pro.

## 1) Creer le fork GitHub

```powershell
gh auth login
gh repo fork BloopAI/vibe-kanban --clone=false
```

Ensuite, depuis ce dossier local:

```powershell
cd C:\Users\allou\vibe-kanban-codex-work
git remote rename origin upstream
git remote add origin https://github.com/<VOTRE_USER>/vibe-kanban.git
git fetch upstream
git checkout -b codex-chatgpt-edition upstream/main
git push -u origin codex-chatgpt-edition
```

## 2) Authentifier Codex avec ChatGPT Plus/Pro

```powershell
cd C:\Users\allou\vibe-kanban-codex-work
powershell -ExecutionPolicy Bypass -File .\scripts\setup-codex-chatgpt.ps1
```

Le script lance `npx -y @openai/codex@0.101.0 login`.
Connectez-vous avec votre compte ChatGPT Plus/Pro dans le navigateur.

## 3) Lancer Vibe Kanban avec Codex

```powershell
pnpm install
pnpm run dev
```

Dans l'UI Vibe Kanban:
- Choisir l'agent `CODEX`
- Choisir un modele (ex: `gpt-5.3-codex`)
- Lancer une task

## Notes utiles

- Le statut de login Codex est detecte via `~/.codex/auth.json` (ou `%CODEX_HOME%`).
- Si vous utilisez un `CODEX_HOME` personnalise, exportez-le avant de lancer l'app.
- Si `gh` n'est pas connecte, la creation du fork distant echoue tant que `gh auth login` n'a pas ete fait.
