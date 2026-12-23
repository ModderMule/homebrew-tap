cask "emuleqt" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.27"
  sha256 arm:   "d1cfb9e3069e52be06627579bd300de0f34925da6159727749ad13e2cd811c00",
         intel: "94beffd5bd7b04a1455d43ea964c083adc06243abd4853f82d030381416ff94c"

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
