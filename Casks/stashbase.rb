cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.20.0"
  sha256 arm: "e232de1e92b08bb0d4f1ad0becdccd5004d938395e83efc11db62a74e9ad0042",
         intel: "e937807be949a4a719161c6fdfaeee73ade15fb803ba2bfb5ad274df7aae9fc3"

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
