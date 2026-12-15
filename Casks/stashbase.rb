cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.22.1"
  sha256 arm: "984c2db26a15545c66f996fe45ca3be7487d246c6e12cf44b90ea6b06f077942",
         intel: "02fbc28668f5f026a00d5b99cf18bccf9d69c2d2b7cbcd00367337a3a46b43f5"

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
