cask "beholder" do
  arch arm: "aarch64", intel: "x64"

  version "1.8.0"
  sha256 arm:   "3ccf2a4b4240dc4a8dfe943cf43cbf9729ea82aea77c447f3e415200f643566f",
         intel: "ce37c2f55d9a45610c0e04d438b79a9bc6660ba428f319bc9a008debc87a3991"

  url "https://downloads.noriumx.org/beholder/macos-v#{version}/Beholder_#{version}_#{arch}.dmg"
  name "Beholder"
  desc "Network traffic inspector for React Native apps on Android emulators"
  homepage "https://apps.noriumx.org/"

  app "Beholder.app"

  uninstall quit: "dev.beholder.app"

  zap trash: [
    "~/Library/Application Support/dev.beholder.app",
    "~/Library/Caches/dev.beholder.app",
    "~/Library/Caches/beholder",
    "~/Library/WebKit/dev.beholder.app",
    "~/Library/WebKit/beholder",
    "~/Library/Preferences/dev.beholder.app.plist",
    "~/Library/Preferences/beholder.plist",
    "~/Library/Saved Application State/dev.beholder.app.savedState",
  ]
end
