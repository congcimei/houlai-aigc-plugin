# Houlai AIGC Plugin

Houlai AIGC connects Codex to local creative-production workflows for scripts, images, video sources, commerce assets, and video post-processing.

## Release status

The public marketplace source is available, but the first CDN Companion package has not been published yet. Installing the marketplace alone does not install the local MCP runtime.

When a Companion release is published to the Houlai CDN, the pinned Windows installation flow will:

1. download the release manifest and Windows x64 Companion installer;
2. verify the installer size and SHA-256 digest;
3. install the local Automation Host, MCP Proxy, Native Worker, and credential setup helper;
4. register the Houlai local marketplace and Plugin with Codex.

The CDN Community channel is intentionally unsigned. Windows may show an Unknown Publisher or SmartScreen warning. A future Authenticode-signed channel can use the same Plugin and MCP contract.

## Repository layout

- `.agents/plugins/marketplace.json`: Codex marketplace catalog.
- `plugins/houlai-aigc/`: Plugin manifest, MCP declaration, and workflow Skills.
- `scripts/install.ps1`: HTTPS CDN manifest installer with file-size and SHA-256 verification.

## Credentials

Never paste provider API keys into chat. Houlai credentials are configured through the local secure setup flow and stored in the operating-system credential vault. This repository does not contain provider URLs or credentials.

## Source boundary

This repository contains only the public Plugin distribution surface. The Houlai desktop application, Automation Host, workers, build system, and private implementation remain in the private main product repository. Compiled Companion packages and verification manifests are delivered separately through the Houlai CDN.
