---
name: video-studio
description: Run Houlai Video Studio M2 processing, M3 transcription or polishing, and M4 TTS as a resumable artifact pipeline.
---

# Video Studio

Discover current `houlai_video_studio_*` schemas before execution.

1. Select versioned input artifacts and an approved output directory grant.
2. Run only requested stages: M2 media processing, M3 transcription/polish, and M4 TTS.
3. Prefer local runtime paths where the schema and runtime status allow them. Explain metered Houlai or Volcengine use before submitting.
4. Missing Houlai or Volcengine TTS credentials must produce the signed local setup action; never collect secrets in chat.
5. Poll the pipeline Job and resume the same durable Job after a client or Host restart.
6. Report per-item results, skipped items, checkpoints, output artifacts, revisions, and partial-success status.

Do not expose actual video generation or a custom provider route.
