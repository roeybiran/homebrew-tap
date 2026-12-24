cask "knobby" do
  version "1.9"
  sha256 "86fa54c4d8454cdd8c8111abff09b8a69c96e468dc17247f0a117edff79693b4"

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
