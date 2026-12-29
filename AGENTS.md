# Working on the tap

- Keep formulae in `Formula/`. Preserve Shenan's Intel and ARM archives for both macOS and Linux.
- Use `ruby scripts/update-shenan.rb vX.Y.Z` for a release. Keep the `shenan-release` dispatch and its `client_payload.tag` compatible with the upstream repository.
- Follow the checks in [CONTRIBUTING.md](CONTRIBUTING.md). Pin Actions to full commit SHAs with version comments. Keep required job names in sync with the main ruleset.
- Keep the auto-merge job checkout-free. Never run PR code with a write token.
