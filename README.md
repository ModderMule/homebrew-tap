# Homebrew tap for eMule Qt

```sh
brew tap moddermule/tap
brew install --cask emuleqt
```

Installs `eMule Qt.app` (shown in Finder as eMule Qt, bundle `emuleqt.app`) into
`/Applications` and links the headless core as `emulecored`.

- Update: `brew upgrade --cask emuleqt` (the app's own update check works too)
- Remove: `brew uninstall --cask emuleqt`; `--zap` also deletes `~/eMuleQt/Config` and the
  app's preferences. Downloads in `~/eMuleQt/Incoming` are never touched.

The cask is bumped by the eMule Qt release workflow. Source and issues:
https://github.com/ModderMule/emule-qt
