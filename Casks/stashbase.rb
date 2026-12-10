cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.20.3"
  sha256 arm: "931e03c93d3310047fec5c3f9f04c760ab21bf81cd6c05eedee1a2b72624f622",
         intel: "af938cbe93a0fcd53e63e8ebfd45a6bb48a782a12ae72dc0b926ef2646d844ce"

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
