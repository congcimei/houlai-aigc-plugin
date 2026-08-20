# Houlai AIGC Codex Plugin

This plugin is a thin workflow layer over the local `houlai-mcp-proxy` executable. The Houlai MCP Companion or desktop release installs the proxy and Automation Host; the plugin does not contain provider URLs, credentials, models, business schemas, or a second business implementation.

At runtime, discover tools and schemas from MCP and read `houlai://capabilities` when capability metadata is needed. Clients without the MCP Tasks extension can poll durable jobs with `houlai_job_get`.

Provider secrets are never entered into chat or stored in this repository. Credential setup is handled by the local Houlai secure setup flow and the operating-system vault.
