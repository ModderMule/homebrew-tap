cask "emuleqt" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.26"
  sha256 arm:   "12de7caf678e45ff54d75c373c80a909e9b6b09bd3b6a5b802089868890c9d52",
         intel: "0a1693287d19262346cd83987002ecfb4ddd5c70c4749723ab3c8ef8c813271a"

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
