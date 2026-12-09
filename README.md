# Lightning AI Homebrew tap

The [Lightning AI](https://lightning.ai) CLI for Homebrew on macOS and Linux.

```bash
brew install lightning-ai/tap/lightning
```

## How the formula is updated

Don't edit `Formula/lightning.rb` by hand. Every release of
[Lightning-AI/sdk](https://github.com/Lightning-AI/sdk) attaches a `lightning.rb`
built for it, and the [Update formula](.github/workflows/update-formula.yml)
workflow copies the latest release's one here every hour. Before committing it,
the workflow checks every download in it against the release's checksums and
installs it on macOS and Linux. Pre-releases are never picked up.

To pick up a release straight away, run the workflow from the Actions tab.
