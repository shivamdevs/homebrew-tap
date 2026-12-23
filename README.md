# shivamdevs/homebrew-tap

[Homebrew](https://brew.sh) formulas and casks for my tools.

```sh
brew tap shivamdevs/tap
```

| Install | What |
| --- | --- |
| `brew install --cask shivamdevs/tap/tuck` | [Tuck](https://github.com/shivamdevs/tuck): keyboard-first clipboard history for macOS, with Touch ID-locked secrets |
| `brew install shivamdevs/tap/pr-dashboard` | [pr-dashboard](https://github.com/shivamdevs/pr-dashboard): a local dashboard of your GitHub pull requests across accounts. `brew services start pr-dashboard`, then open http://localhost:4280 |

Update with `brew upgrade`.

alm moved to [phuzle/alm](https://github.com/phuzle/alm): `brew install phuzle/tap/alm`.

## Moving from the per-project tap

tuck used to install from its own repo (`shivamdevs/tuck`). That keeps working, but new installs should use this tap:

```sh
brew uninstall --cask tuck && brew untap shivamdevs/tuck && brew install --cask shivamdevs/tap/tuck
```

Your clips (`~/Library/Application Support/Tuck`) are kept.

## How it stays up to date

- Each project's release workflow publishes its own formula or cask here (`scripts/publish.sh`), using a deploy key that can write only to this repo. The secret is `TAP_DEPLOY_KEY` in tuck and pr-dashboard.
- tuck also keeps a copy in its own repo, for the older per-project tap. pr-dashboard's formula comes from its `scripts/brew-formula.sh`.
- [Test](.github/workflows/test.yml) runs `brew style` and installs everything on macOS after each change.
- If a release couldn't publish, run Actions → [Sync](.github/workflows/sync.yml) → Run workflow (or `scripts/sync.sh` locally) to rebuild everything from the latest releases.
