cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.22.23"
  sha256 arm: "63476a37fbdcddf7fc4af550c9fe82bf47f869e81a52dc15590e33920c011a0e",
         intel: "0e5d8af1d2f782510b455ad1c270e6c53667c6a577a62e2e1a04321c002bcdd4"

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
