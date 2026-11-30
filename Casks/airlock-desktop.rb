# The airlock desktop app. The release workflow of n2jsoft-public-org/airlock writes this cask from
# desktop/homebrew/airlock-desktop.rb, its 1.40.1 and 29cb47e4723ba8bceaf9bfb75fe17c5e3145ce6565bdd3d5fa8f544524c1b91e filled in: edit it there.
cask "airlock-desktop" do
  version "1.40.1"
  sha256 "29cb47e4723ba8bceaf9bfb75fe17c5e3145ce6565bdd3d5fa8f544524c1b91e"

  url "https://github.com/n2jsoft-public-org/airlock/releases/download/v#{version}/airlock-desktop_v#{version}_darwin_universal.zip"
  name "airlock desktop"
  desc "Desktop dashboard of airlock: sessions, new connections and agent approvals"
  homepage "https://github.com/n2jsoft-public-org/airlock"

  livecheck do
    skip "Written on release."
  end

  # The app starts the airlock daemon with the airlock command.
  depends_on cask: "n2jsoft-public-org/tap/airlock"
  depends_on macos: ">= :big_sur"

  app "Airlock.app"

  # The app is not notarized: without this, macOS refuses to open it.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Airlock.app"]
  end

  uninstall quit: "org.n2jsoft.airlock.desktop"

  caveats <<~EOS
    Update airlock and its desktop app together, as they share the daemon:
      brew upgrade --cask airlock airlock-desktop
  EOS
end
