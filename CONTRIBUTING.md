# Contributing

Thanks for helping improve Captive Portal Watch.

## Scope

Good contributions are small, inspectable, and macOS-focused. Examples include:

- compatibility fixes for macOS network-interface discovery
- clearer state reporting and diagnostics
- false-positive reductions that preserve conservative detection
- documentation and test improvements

Changes that automatically submit portal forms, enter credentials, spoof identity, or evade network policy are out of scope.

## Development

1. Fork and clone the repository.
2. Create a focused branch.
3. Make the smallest change that solves the problem.
4. Run:

   ```bash
   zsh tests/test-cli.zsh
   ```

5. Describe the macOS version and network conditions used for any live testing.

## Pull requests

Include:

- the problem being solved
- why the behavior is safe
- validation performed
- known limitations or network-specific assumptions

Do not include portal credentials, private network details, access tokens, or log excerpts containing sensitive data.
