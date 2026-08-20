[CmdletBinding()]
param(
    [ValidatePattern('^\d+\.\d+\.\d+(?:-[0-9A-Za-z.-]+)?$')]
    [string]$Version = '0.1.30',

    [string]$ManifestUrl = 'https://houlai.facezhuyun.com/release-manifest.json',

    [ValidateSet('install', 'uninstall', 'status')]
    [string]$Action = 'install',

    [string]$InstallRoot,

    [string]$DataRoot,

    [ValidateSet('system', 'receipt')]
    [string]$IntegrationMode = 'system',

    [string]$IntegrationReceipt,

    [switch]$AcceptUnsignedCommunityRelease
)

$ErrorActionPreference = 'Stop'
$temporaryRoot = Join-Path ([System.IO.Path]::GetTempPath()) "houlai-install-$([Guid]::NewGuid().ToString('N'))"
$manifestUri = $null
if (-not [Uri]::TryCreate($ManifestUrl, [UriKind]::Absolute, [ref]$manifestUri) -or $manifestUri.Scheme -ne 'https') {
    throw 'ManifestUrl must be an absolute HTTPS URL.'
}

if (-not $AcceptUnsignedCommunityRelease) {
    throw 'The CDN Community package is not Authenticode signed. Re-run with -AcceptUnsignedCommunityRelease after reviewing the distribution warning.'
}

New-Item -ItemType Directory -Path $temporaryRoot | Out-Null
try {
    $manifestPath = Join-Path $temporaryRoot 'release-manifest.json'
    Invoke-WebRequest -UseBasicParsing -Uri $manifestUri.AbsoluteUri -OutFile $manifestPath
    $manifest = Get-Content -LiteralPath $manifestPath -Raw | ConvertFrom-Json

    if ($manifest.schemaVersion -ne 'houlai.cdn-release/v1') {
        throw "Unsupported release manifest schema: $($manifest.schemaVersion)"
    }
    if ($manifest.releaseStatus -notin @('manifest-verified-unsigned', 'platform-trusted')) {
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
    $installerUri = [Uri]::new($manifestUri, $package.filename)
    if ($installerUri.Scheme -ne 'https' -or $installerUri.Host -ne $manifestUri.Host) {
        throw 'The resolved installer URL must use the manifest HTTPS host.'
    }
    Invoke-WebRequest -UseBasicParsing -Uri $installerUri.AbsoluteUri -OutFile $installerPath
    $actualSize = (Get-Item -LiteralPath $installerPath).Length
    $actualHash = (Get-FileHash -LiteralPath $installerPath -Algorithm SHA256).Hash.ToLowerInvariant()
    if ($actualSize -ne [Int64]$package.size -or $actualHash -ne $package.sha256) {
        throw 'Downloaded installer does not match the release manifest.'
    }

    Write-Warning 'Using the unsigned Houlai CDN Community package. Windows may show Unknown Publisher or SmartScreen.'
    $installerArguments = @(
        $Action,
        '--profile', 'mcp-companion',
        '--accept-unsigned-community-release',
        '--expected-package-sha256', $package.sha256
    )
    if ($InstallRoot) { $installerArguments += @('--install-root', $InstallRoot) }
    if ($DataRoot) { $installerArguments += @('--data-root', $DataRoot) }
    $installerArguments += @('--integration-mode', $IntegrationMode)
    if ($IntegrationReceipt) { $installerArguments += @('--integration-receipt', $IntegrationReceipt) }
    if ($IntegrationMode -eq 'receipt' -and -not $IntegrationReceipt) {
        throw 'IntegrationReceipt is required when IntegrationMode is receipt.'
    }
    $process = Start-Process -FilePath $installerPath -ArgumentList $installerArguments -Wait -PassThru -WindowStyle Hidden
    if ($process.ExitCode -ne 0) {
        throw "Houlai Companion installer exited with code $($process.ExitCode)."
    }
    if ($Action -eq 'install') {
        Write-Output "Houlai MCP Companion $Version installed. Start a new Codex thread before using the Plugin."
    }
    else {
        Write-Output "Houlai MCP Companion $Version action completed: $Action."
    }
}
finally {
    Remove-Item -LiteralPath $temporaryRoot -Recurse -Force -ErrorAction SilentlyContinue
}
