cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.22.25"
  sha256 arm: "0f62eff804c9e36645d7e884dd341157807f758fa44ff7b8f5562f1521d02443",
         intel: "1fc9591840b8022d2bf8c430512103a03a34d2226186f181e068251d5a981a75"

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
