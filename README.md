# shivamdevs/homebrew-tap

[Homebrew](https://brew.sh) formulas and casks for my tools.

```sh
brew tap shivamdevs/tap
```

| Install | What |
| --- | --- |
| `brew install shivamdevs/tap/alm` | [alm](https://github.com/shivamdevs/alm): permanent shell aliases and scripts, with completions, `alm serve` and `alm proxy` (macOS, Linux) |
| `brew install --cask shivamdevs/tap/tuck` | [Tuck](https://github.com/shivamdevs/tuck): keyboard-first clipboard history for macOS, with Touch ID-locked secrets |
| `brew install shivamdevs/tap/pr-dashboard` | [pr-dashboard](https://github.com/shivamdevs/pr-dashboard): a local dashboard of your GitHub pull requests across accounts. `brew services start pr-dashboard`, then open http://localhost:4280 |

Update with `brew upgrade`.

## Moving from the per-project taps

alm and tuck used to install from their own repos (`shivamdevs/alm`, `shivamdevs/tuck`). Those keep working, but new installs should use this tap:

```sh
brew uninstall alm && brew untap shivamdevs/alm && brew install shivamdevs/tap/alm
brew uninstall --cask tuck && brew untap shivamdevs/tuck && brew install --cask shivamdevs/tap/tuck
```

Your aliases (`~/.config/alm`) and clips (`~/Library/Application Support/Tuck`) are kept.

## How it stays up to date

- alm and tuck write their formula and cask in their own release workflows. The [Sync](.github/workflows/sync.yml) workflow copies them here every hour.
- pr-dashboard has no packaging of its own, so Sync writes its formula from the latest release.
- [Test](.github/workflows/test.yml) runs `brew style` and installs everything on macOS after each change.

Run a sync by hand with `scripts/sync.sh` (or `scripts/sync.sh alm`), or from Actions → Sync → Run workflow.
