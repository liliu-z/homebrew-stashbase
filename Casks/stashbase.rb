cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.22.28"
  sha256 arm: "27557b86e9025b86e1ab16e0cf6d877d0ed6ccf8687ef786e1940de4b38321b9",
         intel: "d04af3c68ede0577b7384ae347af328b55d67f8b6f50229697cb9860fad54211"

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
