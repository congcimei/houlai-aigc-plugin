# Houlai AIGC Plugin

Houlai AIGC connects Codex to local creative-production workflows for scripts, images, video sources, commerce assets, and video post-processing.

## Release status

The Windows x64 Companion 0.1.30 package is published on the Houlai HTTPS CDN. Installing the marketplace alone does not install the local MCP runtime; use the bootstrap command below so the runtime and local Codex registration are installed together.

The pinned Windows installation flow will:

1. download the release manifest and Windows x64 Companion installer;
2. verify the installer size and SHA-256 digest;
3. install the local Automation Host, MCP Proxy, Native Worker, and credential setup helper;
4. register the Houlai local marketplace and Plugin with Codex.

The CDN Community channel is intentionally unsigned. Windows may show an Unknown Publisher or SmartScreen warning. A future Authenticode-signed channel can use the same Plugin and MCP contract.

## Install on Windows

Ask Codex to run the following command, or run it in PowerShell yourself after reviewing `scripts/install.ps1`:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "$p=Join-Path $env:TEMP 'houlai-install.ps1'; Invoke-WebRequest -UseBasicParsing 'https://raw.githubusercontent.com/congcimei/houlai-aigc-plugin/main/scripts/install.ps1' -OutFile $p; & $p -AcceptUnsignedCommunityRelease"
```

The bootstrap downloads only the public install script from this repository. That script downloads Companion from `https://houlai.facezhuyun.com/`, verifies the published size and SHA-256, and then lets Companion register the versioned local Plugin with Codex. Start a new Codex thread after installation.

To uninstall the Companion binaries while preserving Houlai user data and OS-vault credentials:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "$p=Join-Path $env:TEMP 'houlai-install.ps1'; Invoke-WebRequest -UseBasicParsing 'https://raw.githubusercontent.com/congcimei/houlai-aigc-plugin/main/scripts/install.ps1' -OutFile $p; & $p -Action uninstall -AcceptUnsignedCommunityRelease"
```

## Repository layout

- `.agents/plugins/marketplace.json`: Codex marketplace catalog.
- `plugins/houlai-aigc/`: Plugin manifest, MCP declaration, and workflow Skills.
- `scripts/install.ps1`: HTTPS CDN manifest installer with file-size and SHA-256 verification.

## Credentials

Never paste provider API keys into chat. Houlai credentials are configured through the local secure setup flow and stored in the operating-system credential vault. This repository does not contain provider URLs or credentials.

## Source boundary

This repository contains only the public Plugin distribution surface. The Houlai desktop application, Automation Host, workers, build system, and private implementation remain in the private main product repository. Compiled Companion packages and verification manifests are delivered separately through the Houlai CDN.
