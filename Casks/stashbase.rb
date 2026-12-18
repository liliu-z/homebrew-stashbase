cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.22.12"
  sha256 arm: "ae983dd0de539fe1cee99a96835f6b7bba506c111e639609941607884412951c",
         intel: "cbeeb718becfb6cbe4ac4ec702a36567b2a072159eb8000de6450fbcdc1630d6"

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
