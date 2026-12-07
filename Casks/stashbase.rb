cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.19.5"
  sha256 arm: "e6f95dec0900b0f35d020b64c095c57a68ef2419bc75e33cda709a9542cc6476",
         intel: "50df97234aa3743bb87acaa901bef10f0ca38701c4fac6f3f70bb88e4cd05b6e"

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
