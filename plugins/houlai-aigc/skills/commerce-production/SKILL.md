---
name: commerce-production
description: Search and curate 1688 products, download approved assets, generate titles, and export Houlai commerce packages with resumable jobs.
---

# Commerce Production

Discover current `houlai_commerce_*` schemas at runtime.

- Search by keyword, image, parsed links, or imported text as requested; these calls may be metered and require explicit intent.
- Keep candidates in the durable project list and show enough source information for user selection.
- Download assets only for selected candidates and into approved storage.
- Reuse VideoSourceArtifact and key-frame outputs instead of duplicating download/analyze logic.
- Generate marketplace titles only from the selected product artifact revision.
- Export through the resumable package Job. Poll or resume the same Job after disconnects; do not create duplicate paid jobs.
- Report partial successes, failures, checkpoints, output directory grant, artifacts, and revisions.
