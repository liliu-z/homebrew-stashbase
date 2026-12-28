cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.22.24"
  sha256 arm: "7d867899f36b97ecf511696fc23f22d3b0e6baf01411ea43afabe58be3411364",
         intel: "03b3a9dd5c4b7a8234437d7c7624cdb56779d87054f439b49dbcce7573059e90"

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
