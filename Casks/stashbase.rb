cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.22.2"
  sha256 arm: "820139302f3aed53e73fcb6426bdfc649186f9a64082bfa2c384faf2651cd801",
         intel: "ea70c30672f3f2bf69b21346fcf7aa4b826bf5a86b0878412caabbfeb5372ee5"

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
