# Security Policy

## Supported versions

Security fixes are applied to the latest release.

## Reporting a vulnerability

Please do not open a public issue for a vulnerability that could expose credentials, execute untrusted portal content, or weaken the user-consent boundary.

Report security concerns privately through GitHub's private vulnerability reporting feature for this repository. Include:

- affected version or commit
- macOS version
- reproduction steps
- expected and actual behavior
- impact assessment

Avoid including real portal credentials or sensitive network logs.

## Security boundary

This project detects suspicious connectivity state and opens a browser page. It must not submit forms, enter credentials, spoof identities, or defeat a network operator's controls.
