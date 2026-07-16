# Captive Portal Watch

A conservative macOS watcher for the frustrating state where Wi-Fi still looks connected but a captive portal has intercepted internet access.

The watcher checks the Wi-Fi link, tests multiple known-response HTTP endpoints, waits for repeated evidence, sends a macOS notification, and opens a portal-discovery page. It deliberately does not click or submit portal forms.

## Why this exists

Public Wi-Fi sessions can expire while the Mac remains associated with the access point and keeps its local IP address. The menu-bar icon therefore looks healthy even though normal internet traffic is no longer usable.

Captive Portal Watch shortens the diagnostic loop:

1. Confirm that the Wi-Fi interface is still connected.
2. Probe three independent endpoints with known expected responses.
3. Require repeated failures before alerting.
4. Notify the user and open a plain HTTP discovery page.
5. Require repeated successful rounds before declaring recovery.

The human still reviews the portal and decides whether to continue.

## Requirements

- macOS
- zsh
- Built-in macOS utilities: `networksetup`, `ifconfig`, `ipconfig`, `osascript`, and `open`
- `curl`, `awk`, and `grep`

No package installation is required on a standard macOS installation.

## Quick start

Download the latest script:

```bash
curl -LO https://github.com/ncurrier/captive-portal-watch/releases/latest/download/captive-portal-watch.command
chmod +x captive-portal-watch.command
```

Run one diagnostic check without opening a browser:

```bash
./captive-portal-watch.command --once --no-open --verbose
```

Start the foreground watcher:

```bash
./captive-portal-watch.command
```

Stop it with Control-C.

## Options

```text
--once              Check once, print the result, and exit
--no-open           Detect and notify without opening a browser
--verbose           Log individual connectivity probes
--interval SECONDS  Seconds between checks
--help              Show help
```

## Configuration

Behavior can be changed with environment variables:

| Variable | Default | Purpose |
| --- | ---: | --- |
| `CHECK_INTERVAL` | `20` | Seconds between connectivity rounds |
| `FAIL_THRESHOLD` | `2` | Consecutive failed rounds before alerting |
| `RECOVERY_THRESHOLD` | `2` | Consecutive good rounds before recovery |
| `PORTAL_COOLDOWN` | `300` | Seconds before reopening a persistent portal |
| `CURL_TIMEOUT` | `7` | Maximum time for each HTTP probe |
| `LOG_FILE` | `~/Library/Logs/captive-portal-watch.log` | Log destination |

Example:

```bash
CHECK_INTERVAL=30 \
FAIL_THRESHOLD=3 \
PORTAL_COOLDOWN=600 \
./captive-portal-watch.command
```

## One-shot exit codes

The `--once` mode is suitable for shell checks and wrappers:

| Exit code | State |
| ---: | --- |
| `0` | Online |
| `3` | Uncertain |
| `4` | Intercepted or externally unreachable |
| `5` | Wi-Fi disconnected |
| `6` | Unexpected state |

Exit code `4` is intentionally conservative. It can indicate a captive portal, but it can also indicate broken DNS, a total upstream outage, filtering, or blocked probe endpoints.

## How detection works

The script uses three cleartext HTTP endpoints with known expected responses:

- Google connectivity check, expecting HTTP `204`
- Microsoft connect test, expecting HTTP `200` and an exact response body
- Apple captive-portal check, expecting HTTP `200` and an exact response body

Redirect following is disabled. A redirect, altered response, timeout, or failed request does not count as a successful probe.

The classifier uses a simple confidence rule:

- Two or three exact responses: online
- One exact response: uncertain
- Zero exact responses: intercepted or externally unreachable

This reduces dependence on any single provider while keeping the behavior inspectable.

## Logs

The watcher writes timestamped logs to:

```text
~/Library/Logs/captive-portal-watch.log
```

Follow the log:

```bash
tail -f ~/Library/Logs/captive-portal-watch.log
```

If the log directory cannot be created, the watcher falls back to `/tmp/captive-portal-watch-<uid>.log`.

## Security and policy boundary

Captive Portal Watch automates detection and navigation, not consent.

It does not:

- keep a portal session alive
- submit a login or acceptance form
- enter credentials
- spoof device identity
- evade network time limits

Portal pages are supplied by the local network. Inspect the destination before entering credentials or sensitive information, and follow the venue's terms and usage expectations.

## Limitations

- General internet outages can resemble captive interception.
- VPNs, proxies, DNS filters, and privacy tools can change probe results.
- Networks may block one or more connectivity-check providers.
- Portal implementations vary, so opening a discovery page cannot guarantee a useful redirect.
- The watcher has only been designed for macOS and zsh.

Run it in the foreground before configuring unattended startup so you can observe its assumptions on your networks.

## Background startup

For continuous use, wrap the command in a per-user macOS LaunchAgent. Keep the script path and log destination explicit, and test the foreground behavior first.

A LaunchAgent example may be added in a future release. The initial version keeps installation manual so the watcher remains easy to inspect and stop.

## Verification

Run the local checks:

```bash
zsh tests/test-cli.zsh
```

The test verifies zsh syntax, the help path, option rejection, and positive-integer validation. It does not require a live network.

## Background and design notes

The design reasoning is explained in [Connected but Offline: Building a Captive Portal Watcher for macOS](https://nat.io/blog/connected-but-offline-captive-portal-watcher-macos).

## Contributing

Bug reports and focused macOS compatibility improvements are welcome. Read [CONTRIBUTING.md](CONTRIBUTING.md) before opening a pull request.

## License

MIT License. See [LICENSE](LICENSE).
