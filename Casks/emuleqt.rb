cask "emuleqt" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.20"
  sha256 arm:   "54bae207143f1ad6274b4b4af1a17e0f24ad30a55c4d536fbb8ae6f37d320d8f",
         intel: "a9c6944acdf4efd50ba35f0b7499e2149104de701cc0bdd4d6d14b12b8627a7c"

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
