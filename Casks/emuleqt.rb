cask "emuleqt" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.23"
  sha256 arm:   "dffd259629639bbc0b5ebdc2c497a0bf877eac249369572b77f370e6ab257cfb",
         intel: "308eef072876736ae04f9aac104c6d1872ace0eaa5e7e76b1f2b65de97879395"

  url "https://github.com/ModderMule/emule-qt/releases/download/v#{version}/eMuleQt-v#{version}-macOS-#{arch}.dmg",
      verified: "github.com/ModderMule/emule-qt/"
  name "eMule Qt"
  desc "File sharing client for ED2K/Kad that also fetches BitTorrent and Usenet"
  homepage "https://emule-qt.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "emuleqt.app"
  binary "#{appdir}/emuleqt.app/Contents/MacOS/emulecored"

  # Ad-hoc signed, not notarized: Gatekeeper kills it (even emulecored) while quarantined
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/emuleqt.app"]
  end

  uninstall launchctl: "org.emule.emuleqt",
            quit:      "org.emule.emuleqt"

  # ~/eMuleQt also holds Incoming/Temp downloads: only the config folder is zapped
  zap trash: [
    "~/eMuleQt/Config",
    "~/Library/Caches/eMuleQt",
    "~/Library/LaunchAgents/org.emule.emuleqt.plist",
    "~/Library/Preferences/com.emule.eMule Qt.plist",
    "~/Library/Preferences/eMule/eMule Qt",
    "~/Library/Preferences/org.emule.emuleqt.plist",
    "~/Library/Saved Application State/org.emule.emuleqt.savedState",
  ]

  caveats <<~EOS
    Headless core: emulecored (see `emulecored --help`).
    The app also has its own update check; `brew upgrade --cask emuleqt` works too.
  EOS
end
