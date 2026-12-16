cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.22.3"
  sha256 arm: "a190ab0eb3300d0176ec676b08802cb11e9bb2e7e348d326e18b17e321f491d1",
         intel: "ffd01d9368ac74449827cbb04297bf5d3f52ff4fb3f9e7f16160ce0b0b9e5a2d"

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
