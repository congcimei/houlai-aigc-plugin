# Security

Do not report security vulnerabilities in a public issue. Use GitHub's private vulnerability reporting for this repository when enabled.

Houlai release installers must be downloaded from this repository's GitHub Releases. The installer script accepts an explicit version, validates the release manifest, and verifies the downloaded file size and SHA-256 digest before execution.

The GitHub Community Windows channel is not Authenticode signed. Its trust boundary is the pinned GitHub repository, immutable release tag, HTTPS transport, and published release digest. Windows may report the executable as coming from an unknown publisher.

Never include API keys, cookies, account credentials, local project data, database files, or operating-system vault contents in an issue or diagnostic attachment.
