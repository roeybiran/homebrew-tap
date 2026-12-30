cask "syphon" do
  version "1.14.1"
  sha256 "52805b7dbbbe1d56109c18f33e7018b46b0cd6b6c6a23946ad3def041a5a7e71"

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
