# The airlock desktop app. The release workflow of n2jsoft-public-org/airlock writes this cask from
# desktop/homebrew/airlock-desktop.rb, its 1.43.6 and 66e7399339e2961d4590cdb1e821d2489ba4654ef7b1c7695cd19fca1f0b07c2 filled in: edit it there.
cask "airlock-desktop" do
  version "1.43.6"
  sha256 "66e7399339e2961d4590cdb1e821d2489ba4654ef7b1c7695cd19fca1f0b07c2"

  url "https://github.com/n2jsoft-public-org/airlock/releases/download/v#{version}/airlock-desktop_v#{version}_darwin_universal.zip"
  name "airlock desktop"
  desc "Desktop dashboard of airlock: sessions, new connections and agent approvals"
  homepage "https://github.com/n2jsoft-public-org/airlock"

  livecheck do
    skip "Written on release."
  end

  # The app starts the airlock daemon with the airlock command.
  depends_on cask: "n2jsoft-public-org/tap/airlock"
  depends_on macos: :big_sur

  app "Airlock.app"

  # The app is not notarized: without this, macOS refuses to open it.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Airlock.app"]
  end

  uninstall quit: "org.n2jsoft.airlock.desktop"

  caveats <<~EOS
    Update airlock and its desktop app together, as they share the daemon:
      brew upgrade --cask airlock airlock-desktop
  EOS
end
