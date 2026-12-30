cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.22.27"
  sha256 arm: "3f8e5f6f3b5d42c7d882af76298073e10b4ef32ecf889ff000f4df496a41d60a",
         intel: "f21bc6bd8a5e3f206d158a146063b33bc3f6fd6f78984186fe5a6251520d04f2"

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
