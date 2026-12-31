cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.22.30"
  sha256 arm: "3899004e01bbf3f5de3ee9f8d6ebd4ed5024952cf3add1ea13d6aba4216e1efb",
         intel: "55206c32e5b90fc77f1472ccd6168381b7f5b51847f8889f038b8e8de65c8e45"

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
