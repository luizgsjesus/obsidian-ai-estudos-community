$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$target = Join-Path $root 'estudos-pessoais'
if (Test-Path -LiteralPath $target) {
    $item = Get-Item -LiteralPath $target -Force
    if (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -or !(Test-Path -LiteralPath (Join-Path $target '.obsidian') -PathType Container)) { throw 'Destino existente nao reconhecido. Nada alterado.' }
    Write-Host 'Cofre existente preservado.'
} else {
    $temp = Join-Path $root ('.estudos-' + [guid]::NewGuid().ToString('N'))
    try {
        Copy-Item -LiteralPath (Join-Path $root 'modelo') -Destination $temp -Recurse -Force
        if (Test-Path -LiteralPath $target) { throw 'Destino criado por outro processo. Tente novamente.' }
        [IO.Directory]::Move($temp, $target)
    } finally { if (Test-Path -LiteralPath $temp) { Remove-Item -LiteralPath $temp -Recurse -Force } }
}
Write-Host "Abra esta pasta no Obsidian: $target"
