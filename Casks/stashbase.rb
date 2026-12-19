cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.22.14"
  sha256 arm: "844e5905e258d376432ec37592e5e1dc1daa7e869415f5c8a16a1a94d65d97ee",
         intel: "7225ba438dd7e77551c5e50306b7bea268c4bba933008b078d223f76fe738455"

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
