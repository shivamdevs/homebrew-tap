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

- Each project's release workflow publishes its own formula or cask here (`scripts/publish.sh`), using a deploy key that can write only to this repo. The secret is `TAP_DEPLOY_KEY` in alm, tuck and pr-dashboard.
- alm and tuck also keep a copy in their own repos, for the older per-project taps. pr-dashboard's formula comes from its `scripts/brew-formula.sh`.
- [Test](.github/workflows/test.yml) runs `brew style` and installs everything on macOS after each change.
- If a release couldn't publish, run Actions → [Sync](.github/workflows/sync.yml) → Run workflow (or `scripts/sync.sh` locally) to rebuild everything from the latest releases.
