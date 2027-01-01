cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.22.33"
  sha256 arm: "b0c41da4959048985037a40a33795273aa371f514cb70fd7b6c257cbb278db9e",
         intel: "daa1772352c1bd35832994ddedc4f9ca5d7422780a1547f015ebec7e222a81e7"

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
