# frozen_string_literal: true

cask "vow" do
  version "1.0.31"
  sha256 "eeccaa7c8d679ce64df9b2db0be80de47381c1f726dadbaa62d56fa2972393ed"

  url "https://github.com/byarnav/offline-lock-releases/releases/download/v#{version}/Vow.dmg"
  name "Vow"
  desc "System-level offline lock on a timer"
  homepage "https://vow.byarnav.com/"

  livecheck do
    url "https://raw.githubusercontent.com/byarnav/offline-lock-releases/main/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Vow.app"

  uninstall quit: "com.offlinelock.app"

  zap trash: [
    "/Library/Application Support/OfflineLock",
    "~/Library/Application Support/OfflineLock",
    "~/Library/Preferences/com.offlinelock.app.plist",
  ]
end
