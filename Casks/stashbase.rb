cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.20.2"
  sha256 arm: "29e6e4962d732b7ffddcc13c1127a3c28e0cc6f968163ee5b753fc408ecb30cb",
         intel: "35191c3f7d6917524adce392d3bcc00eb53df4e7533b83d0a13ff8ce45e5911c"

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
