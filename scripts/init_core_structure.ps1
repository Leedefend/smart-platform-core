# ============================================
# Smart Platform Core - Repository Initializer
# ============================================
# Purpose: Create the standard folder structure for smart-platform-core
# Usage  : PowerShell ./scripts/init_core_structure.ps1
# Notes  : This script auto-switches to repo root (parent of script dir)
#          ASCII-only; no emoji; outer strings use single quotes.
# ============================================

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# --- Locate repo root (parent of script folder) ---
if (-not (Get-Variable -Name PSScriptRoot -Scope Script -ErrorAction SilentlyContinue)) {
    $Script:PSScriptRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
}
$repoRoot = Split-Path -Parent $PSScriptRoot
Push-Location $repoRoot

try {
    Write-Host 'Creating Smart Platform Core folder structure...'

    # Folders to create (relative to repo root)
    $folders = @(
        'smart_core/controllers',
        'smart_core/core',
        'smart_core/services',
        'smart_core/app_registry',
        'smart_core/utils',
        'app_config_engine/models',
        'app_config_engine/views',
        'app_config_engine/services',
        'app_config_engine/data',
        'contract_spec/schemas',
        'contract_spec/examples',
        'contract_spec/cookbook',
        'adapters/odoo17',
        'adapters/odoo18',
        'tests/unit',
        'tests/integration',
        'tests/contract_validation',
        'docs/getting-started',
        'docs/developer',
        'docs/contract',
        'docs/backend',
        'docs/ops',
        'packaging/python',
        'packaging/odoo_addons',
        'scripts'
    )

    foreach ($folder in $folders) {
        if (-not (Test-Path -LiteralPath $folder)) {
            New-Item -ItemType Directory -Force -Path $folder | Out-Null
            Write-Host ('[OK] Created: {0}' -f $folder)
        } else {
            Write-Host ('[SKIP] Exists: {0}' -f $folder)
        }
        $keepFile = Join-Path $folder '.keep'
        if (-not (Test-Path -LiteralPath $keepFile)) {
            Set-Content -Path $keepFile -Value '# placeholder' -Encoding UTF8
        }
    }

    # Compose README.md (ASCII only). Append timestamp as a separate line.
    $readmeCore = @'
# Smart Platform Core

> Contract-driven core for multi-industry intelligent project management.
> This repository provides:
> - Contract 2.0 core specification
> - App Config Engine
> - Smart Core (intent dispatcher and page assembler)
> - Standard APIs (/api/intent, /api/contract/get, etc.)

## Structure Overview
- smart_core/          Core kernel (controllers, services, dispatcher, registry)
- app_config_engine/   Config engine (contract merge, versioning, menu/view config)
- contract_spec/       Contract specifications and examples
- adapters/            Compatibility layer (Odoo 17 / 18)
- docs/                Documentation (MkDocs)
- tests/               Unit and integration tests
- packaging/           Packaging and distribution
- scripts/             Maintenance and utility scripts
'@

    $stamp = (Get-Date -Format 'yyyy-MM-dd HH:mm:ss')
    $readmeAll = @(
        $readmeCore
        ''
        ('Initialized by init_core_structure.ps1 at {0}' -f $stamp)
    )
    Set-Content -Path 'README.md' -Value $readmeAll -Encoding UTF8

    Write-Host ''
    Write-Host 'Done. Next steps:' -ForegroundColor Yellow
    Write-Host '    git add .'
    Write-Host '    git commit -m "chore: initialize core structure via script"'
    Write-Host '    git push'
    Write-Host ''

} catch {
    Write-Host ('ERROR: {0}' -f $_.Exception.Message) -ForegroundColor Red
    if ($_.ScriptStackTrace) {
        Write-Host '--- ScriptStackTrace ---'
        Write-Host $_.ScriptStackTrace
    }
    exit 1
} finally {
    Pop-Location
}
