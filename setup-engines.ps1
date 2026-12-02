
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

foreach ($v in @('19.0.1', '18.0.0', '17.1.0')) {
    $major = $v.Split('.')[0]
    $dest = "engines/$major"
    $temp = Join-Path $env:TEMP "movescope-stockfish-$v"

    New-Item -ItemType Directory -Force $dest | Out-Null
    New-Item -ItemType Directory -Force $temp | Out-Null

    Write-Host "Downloading Stockfish $v..."

    $meta = Invoke-RestMethod "https://registry.npmjs.org/stockfish/$v"
    $archive = Join-Path $temp "stockfish.tgz"

    Invoke-WebRequest -Uri $meta.dist.tarball -OutFile $archive -UseBasicParsing

    Write-Host "Extracting engine files..."

    tar -xzf $archive -C $temp

    $js = Get-ChildItem $temp -Recurse -File |
        Where-Object { $_.Name -match 'lite-single.*\.js$' } |
        Select-Object -First 1

    if (!$js) {
        throw "Lite engine not found for $v"
    }

    Get-ChildItem $js.DirectoryName -File |
        Where-Object {
            $_.Name.StartsWith($js.BaseName) -and
            $_.Extension -in @('.js', '.wasm')
        } |
        Copy-Item -Destination $dest -Force

    Set-Content "$dest/engine.js" "importScripts('$($js.Name)');" -Encoding ascii

    Write-Host "Installed Stockfish $v" -ForegroundColor Green
}

Write-Host "Engine setup completed." -ForegroundColor Green
