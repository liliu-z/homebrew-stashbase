cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.21.1"
  sha256 arm: "abe7763841a55127884118cc7928d4536f7b9cfa64d1bde5b51e41c133ba0a1a",
         intel: "aa5c7a9eb737c644d7791967bfbb6fcbff9c145eba783e1947c9757211047873"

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
