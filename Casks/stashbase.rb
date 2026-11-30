cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.19.3"
  sha256 arm: "99eedc40ee7ac4001c216bf7d0e2a2600581da6c63b942663e08d645770c7486",
         intel: "e51b548e7b3a74eaa42277345c721c1203407148647a4d6d5a570d2593bd6ba8"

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
