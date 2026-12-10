$ErrorActionPreference = 'Stop'

$base = Split-Path -Parent $MyInvocation.MyCommand.Path
$recordsPath = Join-Path $base 'playersMineRecords.json'
$namesPath   = Join-Path $base 'playersUuidToName.json'
$outPath     = Join-Path $base 'players.json'

if (-not (Test-Path -LiteralPath $recordsPath)) {
    throw "playersMineRecords.json not found: $recordsPath"
}
if (-not (Test-Path -LiteralPath $namesPath)) {
    throw "playersUuidToName.json not found: $namesPath"
}

if (Test-Path -LiteralPath $outPath) {
    Copy-Item -LiteralPath $outPath -Destination "$outPath.bak" -Force
    Write-Host "[INFO] Backed up players.json to players.json.bak"
}

$records = Get-Content -LiteralPath $recordsPath -Raw -Encoding UTF8 | ConvertFrom-Json
$names   = Get-Content -LiteralPath $namesPath   -Raw -Encoding UTF8 | ConvertFrom-Json

$players = [ordered]@{}
$now = [DateTimeOffset]::UtcNow.ToUnixTimeMilliseconds()
$kept = 0
$skipped = 0

foreach ($p in $records.PSObject.Properties) {
    $uuid  = $p.Name
    $count = [int64]$p.Value

    if ($count -le 0) {
        $skipped++
        continue
    }

    $name = $uuid
    $nameProp = $names.PSObject.Properties[$uuid]
    if ($null -ne $nameProp -and $nameProp.Value) {
        $name = [string]$nameProp.Value
    }

    $blocks = [ordered]@{}
    $blocks['minecraft:stone'] = $count

    $players[$uuid] = [ordered]@{
        name          = $name
        total         = $count
        lastMined     = $now
        sidebarHidden = $false
        blocks        = $blocks
    }

    $kept++
}

$result = [ordered]@{
    version = 1
    players = $players
}

$json = $result | ConvertTo-Json -Depth 10
[System.IO.File]::WriteAllText($outPath, $json, (New-Object System.Text.UTF8Encoding($false)))

Write-Host "[OK] Generated: $outPath"
Write-Host "[INFO] Kept: $kept, Skipped (count <= 0): $skipped"