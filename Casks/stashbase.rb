cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.22.0"
  sha256 arm: "be900e064544e078009668a61412b035dcfceb472feb9e2a5079d13e72521ff3",
         intel: "7c653b4946788915fe22693ae8e20e27922c31956d131dadd32ff1f66495f59c"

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
