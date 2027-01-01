cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.22.34"
  sha256 arm: "5a358878e5fa81f731d07876ad0a9a1377e9f2af72993dd82f38ed14104cd161",
         intel: "2099b1fda19cfc3c9af443d38a9c2792dd63d7495f69740eaab4bef3004edf40"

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
