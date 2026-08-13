cask "kuiqr" do
  version "2.4.1.0"
  sha256 :no_check

  on_arm do
    url "https://github.com/LarryXu2014/Kuiqr/releases/download/v#{version}/Kuiqr-#{version}-mac-arm64.dmg"
  end
  on_intel do
    url "https://github.com/LarryXu2014/Kuiqr/releases/download/v#{version}/Kuiqr-#{version}-mac-x64.dmg"
  end

  name "Kuiqr"
  desc "Scan QR codes anywhere on your screen with a global keyboard shortcut"
  homepage "https://github.com/LarryXu2014/Kuiqr"

  app "Kuiqr.app"

  zap trash: [
    "~/Library/Application Support/Kuiqr",
    "~/Library/Preferences/com.kuiqr.app.plist",
  ]
end
