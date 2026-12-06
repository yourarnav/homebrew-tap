# frozen_string_literal: true

cask "vow" do
  version "1.0.29"
  sha256 "7e3f205a3163fa09a500982c1ec6664c7608714963595ba57b83eff8e127ca59"

  url "https://raw.githubusercontent.com/byarnav/offline-lock-releases/main/Vow-#{version}.dmg",
      verified: "raw.githubusercontent.com/byarnav/offline-lock-releases/"
  name "Vow"
  desc "System-level offline lock on a timer"
  homepage "https://vow.byarnav.com/"

  livecheck do
    url "https://raw.githubusercontent.com/byarnav/offline-lock-releases/main/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "Vow.app"

  uninstall quit: "com.offlinelock.app"

  zap trash: [
    "/Library/Application Support/OfflineLock",
    "~/Library/Application Support/OfflineLock",
    "~/Library/Preferences/com.offlinelock.app.plist",
  ]
end
