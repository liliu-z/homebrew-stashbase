cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.22.31"
  sha256 arm: "46db4fbea8d2ec705c724664ceb24fd1dd9c5ee676dee0403ae58e07b5578991",
         intel: "32d28a43910e47f689cb8a2eaff811df9d8cb0ff2b8e13d3a2a2f50b0ff34cbd"

  url "https://github.com/liliu-z/stashbase/releases/download/v#{version}/StashBase-#{version}-mac-#{arch}.dmg"
  name "StashBase"
  desc "An open-source, local-first writing workspace. Write with Claude and Codex, drawing on your own sources and past work."
  homepage "https://github.com/liliu-z/stashbase"
  depends_on macos: ">= :monterey"

  app "StashBase.app"

  zap trash: [
    "~/.stashbase",
    "~/Library/Application Support/StashBase",
    "~/Library/Logs/StashBase",
    "~/Library/Preferences/com.stashbase.app.plist",
    "~/Library/Saved Application State/com.stashbase.app.savedState",
  ]
end
