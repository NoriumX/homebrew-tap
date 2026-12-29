cask "beholder" do
  arch arm: "aarch64", intel: "x64"

  version "1.10.0"
  sha256 arm:   "22f8bf0bb74c7dbfc9b88295b3f260705f7f9dd3fae04e2f0f4b0eb7e1025e78",
         intel: "1ad5516fd57830028d5556599a13a5673b23314a8b4b6fb72370577ce274a19c"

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
