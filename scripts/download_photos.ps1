# Downloads free photos into assets/photos/ (one per slot in scripts/photos.json)
# and writes assets/photos/CREDITS.txt (photographer + licence for each photo).
#   Source 1: Openverse (openverse.org - free Creative Commons photos, no key needed)
#   Source 2: LoremFlickr (free Flickr CC photos by keyword) if Openverse is blocked or finds nothing
# Run from the project folder:   powershell -ExecutionPolicy Bypass -File scripts\download_photos.ps1
# Re-run any time; use -Force to replace photos that were already downloaded.
# -Only tile_tractor,wheat   re-download just those (e.g. a bad pick); -Pick 2 takes the 3rd search result instead
param([switch]$Force, [string[]]$Only, [int]$Pick = 0)

$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$root = Split-Path -Parent $PSScriptRoot
$dest = Join-Path $root 'assets\photos'
$cfg = Get-Content (Join-Path $PSScriptRoot 'photos.json') -Raw | ConvertFrom-Json
$ua = 'AgriSphere-FYP/1.0 (student project)'
$credits = @()
$done = 0; $failed = @()
New-Item -ItemType Directory -Force -Path $dest | Out-Null
$marker = Join-Path $dest '.downloaded'
$have = @{}
if ((Test-Path $marker) -and -not $Force -and -not $Only) { Get-Content $marker | ForEach-Object { $have[$_] = $true } }
$newlyDone = @()

function Test-Jpeg($file) {
    if (-not (Test-Path $file)) { return $false }
    if ((Get-Item $file).Length -lt 15000) { return $false }   # too small = error page / tiny icon
    $b = [IO.File]::ReadAllBytes($file)[0..2]
    return ($b[0] -eq 0xFF -and $b[1] -eq 0xD8)                # real JPEG
}

function Get-FromOpenverse($name, $search, $file) {
    $q = [uri]::EscapeDataString($search)
    $api = "https://api.openverse.org/v1/images/?q=$q&page_size=12&extension=jpg&aspect_ratio=wide,square&mature=false"
    $res = Invoke-RestMethod -Uri $api -UserAgent $ua -TimeoutSec 30
    foreach ($r in ($res.results | Select-Object -Skip $Pick)) {
        if ($r.width -and $r.width -lt 600) { continue }
        foreach ($url in @($r.thumbnail, $r.url)) {
            if (-not $url) { continue }
            try {
                Invoke-WebRequest -Uri $url -UserAgent $ua -OutFile $file -TimeoutSec 40 -UseBasicParsing
                if (Test-Jpeg $file) { return "$name.jpg : $($r.title) | by $($r.creator) | $($r.license) $($r.license_version) | $($r.foreign_landing_url)" }
            } catch { }
        }
    }
    throw 'no usable photo on Openverse'
}

function Get-FromLoremFlickr($name, $search, $file) {
    $tags = (($search -split ' ') | Where-Object { $_.Length -gt 2 } | Select-Object -First 2) -join ','
    $url = "https://loremflickr.com/1000/700/$([uri]::EscapeDataString($tags))/all"
    Invoke-WebRequest -Uri $url -UserAgent $ua -OutFile $file -TimeoutSec 40 -UseBasicParsing
    if (-not (Test-Jpeg $file)) { throw 'LoremFlickr returned no photo' }
    return "$name.jpg : Flickr photo for '$tags' via loremflickr.com (Creative Commons)"
}

foreach ($p in $cfg.photos.PSObject.Properties) {
    $name = $p.Name
    if ($Only -and ($Only -notcontains $name)) { continue }
    if ($have[$name]) { Write-Host "  skip  $name (already downloaded)"; continue }
    $file = Join-Path $dest "$name.jpg"
    $tmp = Join-Path $dest "$name.part"
    $credit = $null; $why = ''
    try { $credit = Get-FromOpenverse $name $p.Value.search $tmp } catch { $why = $_.Exception.Message }
    if (-not $credit) {
        try { $credit = Get-FromLoremFlickr $name $p.Value.search $tmp } catch { $why += ' / ' + $_.Exception.Message }
    }
    if ($credit) {
        Move-Item -Force $tmp $file
        $credits += $credit
        $newlyDone += $name
        $done++
        Write-Host "  ok    $name" -ForegroundColor Green
    } else {
        Remove-Item -ErrorAction SilentlyContinue $tmp
        $failed += $name
        Write-Host "  fail  $name  ($why) - placeholder kept" -ForegroundColor Yellow
    }
    Start-Sleep -Milliseconds 400
}

# write the progress list once at the end, retrying if antivirus has the file open
for ($try = 0; $try -lt 5; $try++) {
    try { ((@(if (Test-Path $marker) { Get-Content $marker }) + $newlyDone) | Select-Object -Unique) | Set-Content -Path $marker -Encoding UTF8; break }
    catch { Start-Sleep -Seconds 2 }
}
$creditFile = Join-Path $dest 'CREDITS.txt'
$old = @(); if (Test-Path $creditFile) { $old = Get-Content $creditFile | Select-Object -Skip 2 }
(@('AgriSphere photo credits - free Creative Commons photos (Openverse / Flickr).', '') + $old + $credits) | Select-Object -Unique | Set-Content -Path $creditFile -Encoding UTF8

Write-Host ""
Write-Host "Downloaded $done photo(s). Failed: $($failed.Count) $($failed -join ', ')" -ForegroundColor Cyan
