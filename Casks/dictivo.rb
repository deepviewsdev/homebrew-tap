cask "dictivo" do
  version "0.3.62"
  sha256 "73d6c4fdaa6d6b89f4fc16e0dd89296f4c08f9db665d44672e0de7527bf48b89"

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
