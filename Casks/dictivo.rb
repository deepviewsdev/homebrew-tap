cask "dictivo" do
  version "0.3.60"
  sha256 "2d1e88b03dc472ac8c74aee955ee9becb7e406caff1b5f46417f3956dabbccc7"

  url "https://downloads.dictivo.app/v#{version}/Dictivo_#{version}_universal.dmg"
  name "Dictivo"
  desc "Offline dictation that pastes your speech into any app"
  homepage "https://dictivo.app/"

  livecheck do
    url "https://dictivo.app/downloads.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on :macos

  app "Dictivo.app"

  uninstall quit: "com.dictivo.desktop"

  zap trash: [
    "~/Library/Application Support/com.dictivo.desktop",
    "~/Library/Application Support/Dictivo",
    "~/Library/Caches/com.dictivo.desktop",
    "~/Library/Preferences/com.dictivo.desktop.plist",
    "~/Library/WebKit/com.dictivo.desktop",
  ]
end
