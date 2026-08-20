---
name: image-production
description: Generate or transform Houlai image artifacts from prompts or reviewed script assets while preserving revisions, sources, and canvas projection rules.
---

# Image Production

Discover current `houlai_image_*` and canvas tool schemas at runtime.

- Resolve the exact source artifact and revision before generation or transformation.
- Confirm metered generation and any explicit review requirement; local crop, annotation, split, and stitch still create new artifacts rather than replacing their source.
- Use semantic presets exposed by the schema. Do not choose custom providers, base URLs, or third-party credentials.
- Poll the created Job and report artifact IDs, revisions, sources, and behavior versions.
- Add artifacts to the canvas only when the user requests projection; the durable artifact remains the source of truth.
- If an upstream script asset changes, mark or surface downstream staleness and never regenerate silently.
