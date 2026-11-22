cask "dictivo" do
  version "0.3.58"
  sha256 "a71aa063e537b1752abf8b7e895208e9c7eed0c3e575dd729e863a777d40686d"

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
