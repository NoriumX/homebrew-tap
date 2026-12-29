cask "beholder" do
  arch arm: "aarch64", intel: "x64"

  version "1.9.0"
  sha256 arm:   "95f9d9199c7e0cea8c23d5095478f68b5e060a6a289617787b2f674c3b9841db",
         intel: "66aa2fe88a165e94629a4ee9d060c3fc0eb751bca611be074a11fddc138d03e7"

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
