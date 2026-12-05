cask "dictivo" do
  version "0.3.61"
  sha256 "c143d2087b9e996d1b7fe81e94180580557d6a13e5eb20bbb16e783923307f28"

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
