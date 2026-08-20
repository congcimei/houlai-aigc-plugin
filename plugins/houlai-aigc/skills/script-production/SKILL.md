---
name: script-production
description: Produce, import, review, revise, extract, and publish Houlai scripts and their storyboard or video prompt derivatives.
---

# Script Production

Discover current `houlai_script_*` schemas before calling them.

1. Prepare requirements, including commerce-overlay product inputs when relevant.
2. Create or select a project and generate/import the script through the catalogued workflow.
3. Review the returned artifact revision before any revision, regeneration, or extraction action.
4. Apply structured patches or feedback revision; do not overwrite a reviewed revision in place.
5. Re-extract assets after upstream changes and treat dependent prompts/images as stale.
6. Generate storyboard/video prompts only from the intended reviewed revision, then publish the script reference when requested.

Poll durable jobs. A timeout is not permission to resubmit a metered call; inspect the existing Job first.
