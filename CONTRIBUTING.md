# Contributing

Open a PR against `main` with a conventional title such as `fix(shenan): correct Linux installation` or `ci: update workflow checks`. Only non-draft, same-repository PRs authored by `jhnlsn` qualify for automatic squash merge.

## Verify a change

Run these commands from the checkout with Ruby, curl, and actionlint installed.

```sh
for file in Formula/*.rb scripts/*.rb; do ruby -c "$file" || exit 1; done
ruby scripts/update-shenan.rb --check
actionlint
```

The checksum check downloads all four archives and their checksum files. To test installation, use a clean Homebrew environment with this checkout at `$(brew --repository)/Library/Taps/jhnlsn/homebrew-tap`. Review the tap before trusting it.

```sh
brew trust jhnlsn/tap
brew style jhnlsn/tap/shenan
brew audit --formula jhnlsn/tap/shenan
brew install --build-from-source jhnlsn/tap/shenan
brew test jhnlsn/tap/shenan
```

## Release bumps

Shenan dispatches `shenan-release` with a stable `vX.Y.Z` tag. The updater verifies the downloads, changes only the release URLs and checksums, and opens a PR. To reproduce a bump, run `ruby scripts/update-shenan.rb vX.Y.Z` with the release tag. For bot PRs, review the diff, approve pending workflow runs if prompted, and squash merge after checks pass.
