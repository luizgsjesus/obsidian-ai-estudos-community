$ErrorActionPreference = 'Stop'
& (Join-Path $PSScriptRoot 'preparar.ps1')
if (!(Get-Command winget -ErrorAction SilentlyContinue)) { throw 'WinGet indisponivel. Consulte docs/Manual.md para instalacao oficial manual.' }
foreach ($package in @('Obsidian.Obsidian','Anthropic.ClaudeCode')) {
    if ($package -eq 'Anthropic.ClaudeCode' -and (Get-Command claude -ErrorAction SilentlyContinue)) { continue }
    & winget list --id $package --exact --accept-source-agreements
    if ($LASTEXITCODE -eq 0) { continue }
    & winget install --id $package --exact --source winget --accept-source-agreements
    if ($LASTEXITCODE -ne 0) { throw "WinGet nao concluiu $package. Consulte docs/Manual.md." }
}
Write-Host 'Preparacao concluida. Feche esta janela e abra ABRIR-OBSIDIAN.cmd e ABRIR-CLAUDE.cmd.'
