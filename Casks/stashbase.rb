cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.22.20"
  sha256 arm: "aeafa4a7a859d676122f20ce2267e3dd5e6454d7b0b43995cd0170c82753dc02",
         intel: "9b30c4db9f5e55b5c197c17f024b047b9011761e3c4cbaaa3b24f8782b41db98"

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
