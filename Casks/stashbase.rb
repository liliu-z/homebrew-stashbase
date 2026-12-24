cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.22.22"
  sha256 arm: "97599914159f690ee83653e6c65bf802f4078e420c3514e01c1a3d2c68ee6494",
         intel: "a94529f0c7fc907f3d5c5d01384a8905163c142b5f11e6c07a98e647e19b026e"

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
