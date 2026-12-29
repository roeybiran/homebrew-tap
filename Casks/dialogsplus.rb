cask "dialogsplus" do
  version "0.1"
  sha256 :no_check

  url "https://github.com/roeybiran/DialogsPlus/releases/download/v#{version}/DialogsPlus.#{version}.dmg"
  name "DialogsPlus"
  desc "Enhancements for Open & Save dialogs"
  homepage "https://github.com/roeybiran/DialogsPlus"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sequoia"

  app "DialogsPlus.app"

  uninstall quit: "com.roeybiran.DialogsPlus"

  zap trash: [
    "~/Library/Caches/com.roeybiran.DialogsPlus",
    "~/Library/HTTPStorages/com.roeybiran.DialogsPlus",
    "~/Library/Preferences/com.roeybiran.DialogsPlus.plist",
    "~/Library/Saved Application State/com.roeybiran.DialogsPlus.savedState",
  ]
end
