# ClearStack Homebrew tap

Homebrew casks for [ClearStack](https://clearstack.io) apps.

```bash
brew tap clearstackio/tap
brew trust clearstackio/tap   # Homebrew loads casks from other taps only once you trust them
brew install --cask clearview
```

| Cask | App |
| --- | --- |
| `clearview` | [ClearView](https://clearstackio.github.io/clearview/): see every server you run, from your menu bar |

ClearView updates itself through Sparkle, so `brew upgrade` leaves it alone unless you pass `--greedy`.
`brew uninstall --zap --cask clearview` also removes its settings, server list and history.

## Releasing a new version

Update `version` and both `sha256` values in `Casks/clearview.rb` (the SHA-256 GitHub shows for
`ClearView-apple-silicon.dmg` and `ClearView-intel.dmg` in the ClearView release), then run
`brew audit --cask --online clearstackio/tap/clearview` and `brew style Casks/clearview.rb`.
