cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.22.32"
  sha256 arm: "3b05ce07301b32c8f3304b06816f5aa2a2c9624e0ae4bacdb20572da5dc8ae5c",
         intel: "2ea9d95172bc46e321bb2e53dcb1e284b535d48bf6f35de2ba97f181178adde8"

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
