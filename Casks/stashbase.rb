cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.22.16"
  sha256 arm: "30a4b1ef7b27f00e2b152245619728c3e441762cb568e3d233ca0ebba62a82de",
         intel: "91c5d7c2b37dcf0c16a626aaeeaa18c9c101044ced8e85dae68b4387f9aa5f3d"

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
