param(
    [switch]$NoBrowser,
    [int]$Port = 0,
    [string]$Root = ''
)

# Zero-dependency local static server for the personalized Christmas tree.
# Windows PowerShell 5.1+ compatible. Uses only loopback; press Ctrl+C to stop.

$ErrorActionPreference = 'Stop'

if (-not $Root) {
    if ($PSScriptRoot) { $Root = $PSScriptRoot }
    else { $Root = Split-Path -Parent $MyInvocation.MyCommand.Path }
}
$Root = [System.IO.Path]::GetFullPath($Root)
$Root = $Root.TrimEnd('\')
$rootPrefix = $Root + '\'

if (-not (Test-Path -LiteralPath (Join-Path $Root 'index.html') -PathType Leaf)) {
    Write-Host "index.html was not found in: $Root"
    Write-Host 'Run this script from the generated site folder.'
    exit 1
}

$mimeTypes = @{
    '.html' = 'text/html; charset=utf-8'
    '.htm'  = 'text/html; charset=utf-8'
    '.js'   = 'text/javascript; charset=utf-8'
    '.mjs'  = 'text/javascript; charset=utf-8'
    '.css'  = 'text/css; charset=utf-8'
    '.json' = 'application/json; charset=utf-8'
    '.txt'  = 'text/plain; charset=utf-8'
    '.xml'  = 'application/xml; charset=utf-8'
    '.svg'  = 'image/svg+xml'
    '.png'  = 'image/png'
    '.jpg'  = 'image/jpeg'
    '.jpeg' = 'image/jpeg'
    '.webp' = 'image/webp'
    '.gif'  = 'image/gif'
    '.ico'  = 'image/x-icon'
    '.mp3'  = 'audio/mpeg'
    '.wav'  = 'audio/wav'
    '.ogg'  = 'audio/ogg'
    '.mp4'  = 'video/mp4'
    '.wasm' = 'application/wasm'
    '.data' = 'application/octet-stream'
    '.tflite' = 'application/octet-stream'
    '.binarypb' = 'application/octet-stream'
    '.woff2' = 'font/woff2'
    '.woff' = 'font/woff'
    '.ttf' = 'font/ttf'
    '.map' = 'application/json; charset=utf-8'
}

function Send-Response {
    param(
        [System.IO.Stream]$Stream,
        [int]$StatusCode,
        [string]$StatusText,
        [string]$ContentType,
        [byte[]]$Body,
        [int]$Offset = 0,
        [int]$Count = -1,
        [string]$ContentRange = '',
        [switch]$HeadersOnly
    )
    if ($null -eq $Body) { $Body = [byte[]]@() }
    if ($Count -lt 0) { $Count = $Body.Length - $Offset }
    $builder = New-Object System.Text.StringBuilder
    [void]$builder.Append("HTTP/1.1 $StatusCode $StatusText`r`n")
    [void]$builder.Append("Content-Type: $ContentType`r`n")
    [void]$builder.Append("Content-Length: $Count`r`n")
    [void]$builder.Append("Accept-Ranges: bytes`r`n")
    if ($ContentRange) { [void]$builder.Append("Content-Range: $ContentRange`r`n") }
    [void]$builder.Append("Cache-Control: no-cache, no-store, must-revalidate`r`n")
    [void]$builder.Append("Connection: close`r`n`r`n")
    $head = [System.Text.Encoding]::ASCII.GetBytes($builder.ToString())
    $Stream.Write($head, 0, $head.Length)
    if (-not $HeadersOnly -and $Count -gt 0) {
        $Stream.Write($Body, $Offset, $Count)
    }
    $Stream.Flush()
}

function Send-TextResponse {
    param(
        [System.IO.Stream]$Stream,
        [int]$StatusCode,
        [string]$StatusText,
        [string]$Text
    )
    $bytes = [System.Text.Encoding]::UTF8.GetBytes($Text)
    Send-Response -Stream $Stream -StatusCode $StatusCode -StatusText $StatusText -ContentType 'text/html; charset=utf-8' -Body $bytes
}

function Resolve-SitePath {
    param([string]$UrlPath)
    $decoded = [System.Uri]::UnescapeDataString($UrlPath)
    if (-not $decoded.StartsWith('/')) { $decoded = '/' + $decoded }
    if ($decoded -eq '/') { $decoded = '/index.html' }
    $relative = $decoded.TrimStart('/').Replace('/', '\')
    $candidate = [System.IO.Path]::GetFullPath((Join-Path $Root $relative))
    if ($candidate -ne $Root -and -not $candidate.StartsWith($rootPrefix, [System.StringComparison]::OrdinalIgnoreCase)) {
        return $null
    }
    if (Test-Path -LiteralPath $candidate -PathType Container) {
        $candidate = Join-Path $candidate 'index.html'
    }
    return $candidate
}

# Pick a free loopback port (8317, 8318, ... by default).
$ports = @()
if ($Port -gt 0) { $ports = @($Port) } else { $ports = 8317..8336 }
$listener = $null
$boundPort = 0
foreach ($candidatePort in $ports) {
    try {
        $tryListener = New-Object System.Net.Sockets.TcpListener([System.Net.IPAddress]::Loopback, $candidatePort)
        $tryListener.Start()
        $listener = $tryListener
        $boundPort = $candidatePort
        break
    } catch {
        if ($tryListener) { try { $tryListener.Stop() } catch {} }
    }
}
if (-not $listener) {
    Write-Host 'Could not bind a local port. Try closing another preview server and run this again.'
    exit 1
}

$url = "http://127.0.0.1:$boundPort/"
Write-Host ''
Write-Host '  Christmas tree preview is running:'
Write-Host "  $url"
Write-Host ''
Write-Host '  Press Ctrl+C in this window to stop.'
Write-Host ''
if (-not $NoBrowser) {
    try { Start-Process $url } catch { Write-Host 'Could not open the browser automatically. Open the URL above manually.' }
}

try {
    while ($true) {
        $client = $listener.AcceptTcpClient()
        try {
            $client.ReceiveTimeout = 8000
            $client.SendTimeout = 20000
            $stream = $client.GetStream()
            $reader = New-Object System.IO.StreamReader($stream, [System.Text.Encoding]::ASCII, $false, 8192, $true)
            $requestLine = $reader.ReadLine()
            if (-not $requestLine) { continue }
            $parts = $requestLine -split ' '
            if ($parts.Length -lt 3) {
                Send-TextResponse -Stream $stream -StatusCode 400 -StatusText 'Bad Request' -Text 'Bad request'
                continue
            }
            $method = $parts[0].ToUpperInvariant()
            $target = $parts[1]
            $headers = @{}
            $headerCount = 0
            while ($true) {
                $headerLine = $reader.ReadLine()
                if ($null -eq $headerLine -or $headerLine -eq '') { break }
                $headerCount++
                if ($headerCount -gt 200) { break }
                $colon = $headerLine.IndexOf(':')
                if ($colon -gt 0) {
                    $name = $headerLine.Substring(0, $colon).Trim().ToLowerInvariant()
                    $value = $headerLine.Substring($colon + 1).Trim()
                    $headers[$name] = $value
                }
            }
            if ($method -ne 'GET' -and $method -ne 'HEAD') {
                Send-TextResponse -Stream $stream -StatusCode 405 -StatusText 'Method Not Allowed' -Text 'Method not allowed'
                continue
            }
            $pathOnly = $target
            $queryAt = $pathOnly.IndexOf('?')
            if ($queryAt -ge 0) { $pathOnly = $pathOnly.Substring(0, $queryAt) }
            $full = $null
            try { $full = Resolve-SitePath -UrlPath $pathOnly } catch { $full = $null }
            if (-not $full) {
                Send-TextResponse -Stream $stream -StatusCode 403 -StatusText 'Forbidden' -Text 'Forbidden'
                continue
            }
            if (-not (Test-Path -LiteralPath $full -PathType Leaf)) {
                Send-TextResponse -Stream $stream -StatusCode 404 -StatusText 'Not Found' -Text 'Not found'
                continue
            }
            $ext = [System.IO.Path]::GetExtension($full).ToLowerInvariant()
            if ($mimeTypes.ContainsKey($ext)) { $contentType = $mimeTypes[$ext] } else { $contentType = 'application/octet-stream' }
            $body = [System.IO.File]::ReadAllBytes($full)
            $total = $body.Length
            $rangeHeader = $headers['range']
            if ($rangeHeader) {
                $rangeFirst = ($rangeHeader -split ',')[0].Trim()
                if ($rangeFirst -match '^bytes=(\d*)-(\d*)$') {
                    $startText = $Matches[1]
                    $endText = $Matches[2]
                    $start = [int64]0
                    $end = [int64]($total - 1)
                    $valid = $true
                    if ($startText -eq '' -and $endText -eq '') {
                        $valid = $false
                    } elseif ($startText -eq '') {
                        # suffix range: last N bytes
                        $suffix = [int64]$endText
                        if ($suffix -le 0) {
                            $valid = $false
                        } elseif ($suffix -ge $total) {
                            $start = [int64]0
                        } else {
                            $start = [int64]$total - $suffix
                        }
                    } else {
                        $start = [int64]$startText
                        if ($endText -ne '') { $end = [int64]$endText }
                        if ($start -ge $total -or $start -lt 0 -or $end -lt $start) { $valid = $false }
                        if ($end -ge $total) { $end = [int64]($total - 1) }
                    }
                    if (-not $valid) {
                        $cr = "bytes */$total"
                        $msg = [System.Text.Encoding]::ASCII.GetBytes('Range not satisfiable')
                        Send-Response -Stream $stream -StatusCode 416 -StatusText 'Range Not Satisfiable' -ContentType 'text/plain; charset=utf-8' -Body $msg -ContentRange $cr -HeadersOnly:($method -eq 'HEAD')
                        continue
                    }
                    $count = [int]($end - $start + 1)
                    $cr = "bytes $start-$end/$total"
                    Send-Response -Stream $stream -StatusCode 206 -StatusText 'Partial Content' -ContentType $contentType -Body $body -Offset ([int]$start) -Count $count -ContentRange $cr -HeadersOnly:($method -eq 'HEAD')
                    continue
                }
            }
            Send-Response -Stream $stream -StatusCode 200 -StatusText 'OK' -ContentType $contentType -Body $body -HeadersOnly:($method -eq 'HEAD')
        } catch {
            # Broken pipe / client went away: ignore and continue serving.
        } finally {
            try { $client.Close() } catch {}
        }
    }
} finally {
    try { $listener.Stop() } catch {}
}
