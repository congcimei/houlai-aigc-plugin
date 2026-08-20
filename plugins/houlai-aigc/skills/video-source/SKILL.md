---
name: video-source
description: Resolve, refresh, download, analyze, transcribe, and extract commerce frames from supported video sources using Houlai free and VIP policy.
---

# Video Source

Discover current `houlai_video_*` schemas and supported platforms from MCP.

1. Resolve the URL into a versioned VideoSourceArtifact; do not treat an expiring media URL as the durable source.
2. Prefer the free resolver. Explain cost and require explicit approval before VIP resolution or another metered path.
3. Refresh an expired source through the semantic refresh capability; do not replay the original paid call blindly.
4. Download only into an approved directory grant.
5. For analysis or product search, reuse the source artifact and generated key-frame artifacts.
6. Poll the durable Job and report source platform, resolver channel, revision, expiry, and output artifacts.

Actual video generation is outside P1 and must never be offered as an exposed capability.
