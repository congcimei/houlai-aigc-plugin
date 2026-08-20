# Security

Do not report security vulnerabilities in a public issue. Use GitHub's private vulnerability reporting for this repository when enabled.

Houlai Companion installers must be downloaded from the HTTPS CDN manifest supplied by the public installation flow. The installer script accepts an explicit version and manifest URL, then verifies the downloaded file size and SHA-256 digest before execution.

The CDN Community Windows channel is not Authenticode signed. Its trust boundary is the public Plugin repository, HTTPS CDN manifest, and published release digest. Windows may report the executable as coming from an unknown publisher.

Never include API keys, cookies, account credentials, local project data, database files, or operating-system vault contents in an issue or diagnostic attachment.
