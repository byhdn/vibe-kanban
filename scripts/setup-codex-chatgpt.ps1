param(
    [switch]$SkipDependencies,
    [switch]$SkipCodexLogin,
    [switch]$StartDev
)

$ErrorActionPreference = 'Stop'

function Require-Command {
    param([string]$Name)
    if (-not (Get-Command $Name -ErrorAction SilentlyContinue)) {
        throw "Commande introuvable: $Name"
    }
}

function Ensure-Pnpm {
    if (Get-Command pnpm -ErrorAction SilentlyContinue) {
        return
    }

    if (-not (Get-Command corepack -ErrorAction SilentlyContinue)) {
        throw "pnpm introuvable et corepack indisponible. Installez pnpm puis relancez."
    }

    Write-Host "pnpm introuvable, tentative d'installation via corepack..."
    corepack enable
    corepack prepare pnpm@latest --activate

    if (-not (Get-Command pnpm -ErrorAction SilentlyContinue)) {
        throw "Impossible d'activer pnpm via corepack."
    }
}

Write-Host "[1/4] Verification des prerequis..."
Require-Command node
Require-Command npx
Ensure-Pnpm

if (-not $SkipDependencies) {
    Write-Host "[2/4] Installation des dependances pnpm..."
    pnpm install
} else {
    Write-Host "[2/4] Installation des dependances ignoree (--SkipDependencies)."
}

if (-not $SkipCodexLogin) {
    Write-Host "[3/4] Authentification Codex (ChatGPT Plus/Pro)..."
    npx -y @openai/codex@0.101.0 login
} else {
    Write-Host "[3/4] Login Codex ignore (--SkipCodexLogin)."
}

if ($StartDev) {
    Write-Host "[4/4] Demarrage de Vibe Kanban (pnpm run dev)..."
    pnpm run dev
} else {
    Write-Host "[4/4] Setup termine. Lancez ensuite: pnpm run dev"
}
