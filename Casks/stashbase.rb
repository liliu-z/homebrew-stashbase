cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.19.8"
  sha256 arm: "01cf548318e00e832eb5fa45ecb9d6ddfa6988bd6b37f62b62a9f55153564bfb",
         intel: "c3c15e704cc8257941a503d05e5ca1e4a7910c169bcc7f021ed21131f9e5f70d"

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
