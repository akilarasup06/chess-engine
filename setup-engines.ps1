$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
foreach ($v in @('18.0.0','17.1.0')) {
  $major = $v.Split('.')[0]
  $dest = "engines/$major"
  New-Item -ItemType Directory -Force $dest | Out-Null
  $meta = Invoke-RestMethod "https://data.jsdelivr.com/v1/package/npm/stockfish@$v/flat"
  $js = $meta.files | Where-Object { $_.name -match 'lite-single[^/]*\.js$' } | Select-Object -First 1
  if (!$js) { throw "No lite single-thread engine found for $v" }
  $stem = $js.name -replace '\.js$',''
  $assets = $meta.files | Where-Object { $_.name.StartsWith($stem) -and $_.name -match '\.(js|wasm)$' }
  foreach ($asset in $assets) { $name = Split-Path $asset.name -Leaf; Invoke-WebRequest "https://cdn.jsdelivr.net/npm/stockfish@$v$($asset.name)" -OutFile "$dest/$name" }
  $original = Split-Path $js.name -Leaf
  Set-Content "$dest/engine.js" "importScripts('$original');" -Encoding ascii
  Write-Host "Installed Stockfish $v"
}
