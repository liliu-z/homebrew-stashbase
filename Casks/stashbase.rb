cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.22.10"
  sha256 arm: "c7b4fd0ce277142a0d2452912b972ebc08d86be31220f4410ff0d86f0718e84d",
         intel: "d9551ed0495b6b86526fc0081e170b243aa0c07a349050ba78373016b791f2ee"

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
