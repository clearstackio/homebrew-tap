cask "clearview" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.1.1"
  sha256 arm:   "30ab75f2249ced8c31033fb850056f5fed7c578f39b4e88c89564e85de6fd953",
         intel: "f1c47d7ab92c48e283afcbeb444c5a9b046cabb96563dd5221f6712d3e1bd656"

  url "https://github.com/clearstackio/clearview/releases/download/v#{version}/ClearView-#{arch}.dmg"
  name "ClearView"
  desc "Server and local machine monitor over plain SSH, from the menu bar"
  homepage "https://clearstackio.github.io/clearview/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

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
