cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.19.6"
  sha256 arm: "8d517b31940f42154ef6fc58f95ee06c37c3f42e47ba624f4593cd335b0729a0",
         intel: "6b50e35315fb7a72bf59e95f35bb4a5ee97bb48d9038e8d2a4f2c5b7074990ab"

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
