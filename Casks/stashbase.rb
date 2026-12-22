cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.22.17"
  sha256 arm: "0bed9e42b2ba5fce427960710994376da4486ac0934e11a21aab3818c2835564",
         intel: "8604b74d24abce07d54b7fd7167d9be74ee23364ded63332d8faf2d5e53f64bb"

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
