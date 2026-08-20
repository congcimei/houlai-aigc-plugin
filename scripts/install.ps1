[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidatePattern('^\d+\.\d+\.\d+(?:-[0-9A-Za-z.-]+)?$')]
    [string]$Version,

    [switch]$AcceptUnsignedCommunityRelease
)

$ErrorActionPreference = 'Stop'
$repository = 'congcimei/houlai-aigc-plugin'
$tag = "v$Version"
$releaseBase = "https://github.com/$repository/releases/download/$tag"
$temporaryRoot = Join-Path ([System.IO.Path]::GetTempPath()) "houlai-install-$([Guid]::NewGuid().ToString('N'))"

if (-not $AcceptUnsignedCommunityRelease) {
    throw 'The GitHub Community package is not Authenticode signed. Re-run with -AcceptUnsignedCommunityRelease after reviewing this repository and the Windows warning.'
}

New-Item -ItemType Directory -Path $temporaryRoot | Out-Null
try {
    $manifestPath = Join-Path $temporaryRoot 'release-manifest.json'
    Invoke-WebRequest -UseBasicParsing -Uri "$releaseBase/release-manifest.json" -OutFile $manifestPath
    $manifest = Get-Content -LiteralPath $manifestPath -Raw | ConvertFrom-Json

    if ($manifest.schemaVersion -ne 'houlai.github-release/v1') {
        throw "Unsupported release manifest schema: $($manifest.schemaVersion)"
    }
    if ($manifest.releaseStatus -notin @('github-verified-unsigned', 'platform-trusted')) {
        throw "Unsupported release status: $($manifest.releaseStatus)"
    }

    $package = @($manifest.packages) | Where-Object {
        $_.product -eq 'mcp-companion' -and $_.version -eq $Version -and $_.platform -eq 'win32' -and $_.arch -eq 'x64'
    } | Select-Object -First 1
    if (-not $package) {
        throw "The release does not contain Houlai MCP Companion $Version for Windows x64."
    }
    if ($package.filename -notmatch '^Houlai-MCP-Companion-Setup-[0-9A-Za-z.-]+-win32-x64\.exe$') {
        throw "Unsafe release filename: $($package.filename)"
    }
    if ($package.sha256 -notmatch '^[a-f0-9]{64}$' -or [Int64]$package.size -le 0) {
        throw 'The release manifest contains invalid file verification data.'
    }

    $installerPath = Join-Path $temporaryRoot $package.filename
    Invoke-WebRequest -UseBasicParsing -Uri "$releaseBase/$($package.filename)" -OutFile $installerPath
    $actualSize = (Get-Item -LiteralPath $installerPath).Length
    $actualHash = (Get-FileHash -LiteralPath $installerPath -Algorithm SHA256).Hash.ToLowerInvariant()
    if ($actualSize -ne [Int64]$package.size -or $actualHash -ne $package.sha256) {
        throw 'Downloaded installer does not match the release manifest.'
    }

    Write-Warning 'Installing the unsigned Houlai GitHub Community package. Windows may show Unknown Publisher or SmartScreen.'
    $process = Start-Process -FilePath $installerPath -ArgumentList @(
        'install',
        '--profile', 'mcp-companion',
        '--accept-unsigned-community-release',
        '--expected-package-sha256', $package.sha256
    ) -Wait -PassThru -WindowStyle Hidden
    if ($process.ExitCode -ne 0) {
        throw "Houlai Companion installer exited with code $($process.ExitCode)."
    }
    Write-Output "Houlai MCP Companion $Version installed. Start a new Codex thread before using the Plugin."
}
finally {
    Remove-Item -LiteralPath $temporaryRoot -Recurse -Force -ErrorAction SilentlyContinue
}
