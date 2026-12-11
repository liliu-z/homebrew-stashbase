cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.21.2"
  sha256 arm: "d493bcb51391abc02f63ab38ab816cfab92476920dbba02dc5603103782b1c53",
         intel: "74fcb259d2d0b22a201c71f0da1621f8be4d5641d152baf00766ffc9ee8c5b06"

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
