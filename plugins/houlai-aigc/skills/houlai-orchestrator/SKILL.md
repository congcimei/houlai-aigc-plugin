---
name: houlai-orchestrator
description: Route a Houlai creative request to the shared MCP capability catalog, coordinate durable jobs and reviews, and enforce credential, cost, and safety boundaries.
---

# Houlai Orchestrator

Use this skill for cross-domain Houlai work or when the correct production workflow is unclear.

1. Discover the current MCP tools and their input schemas. Read `houlai://capabilities` for risk, cost, execution, credential, version, and artifact metadata. Never invent parameters from this file.
2. Check `houlai_health`, then identify or create the target project. Use artifact IDs and revisions instead of embedding large media.
3. Before an L2+ mutation, metered call, credential setup, VIP action, export, or explicit-review capability, state the impact and obtain clear user intent.
4. Submit the smallest semantic capability. If MCP Tasks is available, poll its task handle; otherwise use `houlai_job_get`. Do not retry a paid job merely because polling timed out.
5. When the result requires review, present the artifact revision and findings, then use the catalog's review capability. Never silently accept stale downstream output.
6. Finish by reporting project, job, artifact, revision, source, and behavior version identifiers.

Credentials are stored only through the signed local credential setup action and OS vault. Never request a Key in chat or pass provider URLs, cookies, tokens, or custom model configuration through tool arguments.
