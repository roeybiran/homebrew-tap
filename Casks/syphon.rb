cask "syphon" do
  version "1.13"
  sha256 "42a428a6cad71987499225494d53782f3117055ee879fff5163b71cf95942f54"

  url "https://www.syphonapp.com/Syphon%20#{version}.dmg"
  name "Syphon"
  desc "Application and window switcher"
  homepage "https://www.syphonapp.com/"

  livecheck do
    url "https://www.syphonapp.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Syphon.app"

  uninstall quit: "com.roeybiran.Syphon"

  zap trash: [
    "~/Library/Application Support/com.roeybiran.Syphon",
    "~/Library/Caches/com.roeybiran.Syphon",
    "~/Library/HTTPStorages/com.roeybiran.Syphon",
    "~/Library/Preferences/com.roeybiran.Syphon.plist",
  ]
end
