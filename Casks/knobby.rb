cask "knobby" do
  version "1.9.1"
  sha256 "b3ec2a7cd73d0c51cb712add31a93a42a230a10c4326b2960bf1bd5ae662872c"

  url "https://github.com/roeybiran/Knobby/releases/download/v#{version}/Knobby.#{version}.dmg"
  name "Knobby"
  desc "Control volume and screen brightness with Vim key bindings"
  homepage "https://github.com/roeybiran/Knobby"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Knobby.app"

  uninstall quit: "com.roeybiran.Knobby"

  zap trash: [
    "~/Library/Caches/com.roeybiran.Knobby",
    "~/Library/HTTPStorages/com.roeybiran.Knobby",
    "~/Library/Preferences/com.roeybiran.Knobby.plist",
    "~/Library/Saved Application State/com.roeybiran.Knobby.savedState",
  ]
end
