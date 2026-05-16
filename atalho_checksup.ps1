$target = "F:\checksup\checksup.exe"
$desktop = [Environment]::GetFolderPath("Desktop")
$shortcut = Join-Path $desktop "Checksup.lnk"

if (-not (Test-Path $target)) {
    Write-Host "Arquivo nao encontrado: $target" -ForegroundColor Yellow
    exit 1
}

$ws = New-Object -ComObject WScript.Shell
$s = $ws.CreateShortcut($shortcut)
$s.TargetPath = $target
$s.WorkingDirectory = "F:\checksup"
$s.IconLocation = "$target,0"
$s.Save()

Write-Host 'Solicitação bem sucedida' -ForegroundColor Green
