cask "clearview" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.1.0"
  sha256 arm:   "e7fb4c25915ea60bf93d12d65325d5dfb86515ef96d648d7e98bbd05a2e579ad",
         intel: "d4d5420d4b2c71eb67a949218cc5f38d89ee047adfb4b365dc3cb4f7162d2510"

  url "https://github.com/clearstackio/clearview/releases/download/v#{version}/ClearView-#{arch}.dmg"
  name "ClearView"
  desc "Monitor your Mac and your servers over plain SSH, from the menu bar"
  homepage "https://clearstackio.github.io/clearview/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "ClearView.app"

  zap trash: [
    "~/Library/Application Support/ClearView",
    "~/Library/Caches/io.clearstack.clearview",
    "~/Library/Containers/io.clearstack.clearview.widget",
    "~/Library/Group Containers/7Z62LJQY3D.io.clearstack.clearview",
    "~/Library/HTTPStorages/io.clearstack.clearview",
    "~/Library/Preferences/io.clearstack.clearview.plist",
    "~/Library/Saved Application State/io.clearstack.clearview.savedState",
  ]
end
