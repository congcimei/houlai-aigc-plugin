# Houlai AIGC Plugin

Houlai AIGC connects Codex to local creative-production workflows for scripts, images, video sources, commerce assets, and video post-processing.

## Release status

The public marketplace source is available, but the first GitHub Companion release has not been published yet. Installing the marketplace alone does not install the local MCP runtime.

When a Companion release is published, the pinned Windows installation flow will:

1. download the release manifest and Windows x64 Companion installer;
2. verify the installer size and SHA-256 digest;
3. install the local Automation Host, MCP Proxy, Native Worker, and credential setup helper;
4. register the Houlai local marketplace and Plugin with Codex.

The GitHub Community channel is intentionally unsigned. Windows may show an Unknown Publisher or SmartScreen warning. A future Authenticode-signed channel can use the same Plugin and MCP contract.

## Repository layout

- `.agents/plugins/marketplace.json`: Codex marketplace catalog.
- `plugins/houlai-aigc/`: Plugin manifest, MCP declaration, and workflow Skills.
- `scripts/install.ps1`: pinned GitHub Release installer with SHA-256 verification.

## Credentials

Never paste provider API keys into chat. Houlai credentials are configured through the local secure setup flow and stored in the operating-system credential vault. This repository does not contain provider URLs or credentials.

## Source boundary

This repository contains the public Plugin distribution surface. The Houlai desktop application, Automation Host, workers, build system, and private implementation remain in the main product repository; GitHub Releases contain only compiled distribution artifacts and their verification manifest.
