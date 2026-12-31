cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.22.29"
  sha256 arm: "242a2f13b8b0c372c1fb24c79c5c9b2da39e3150d7023824b7fabab104ee80ea",
         intel: "b3f6140acf2910311c9c386bec9ced63bd13096c660b9dfbdc3f37c1b5ef92c5"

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
