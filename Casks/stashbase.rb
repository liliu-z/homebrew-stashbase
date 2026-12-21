cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.22.15"
  sha256 arm: "d5d4e3a7ecaa758f683bfe8bf832f87d95650b3ab9b407839791cb6f3170d2f1",
         intel: "23ee5a334fd164cc1dc2508a5867f747e7a5fb0c836b2265e4435d4f6ca04f8c"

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
