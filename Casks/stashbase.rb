cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.22.4"
  sha256 arm: "cda7bcc9ca02a4cab8b694d092a2df81c161deebb26812097a9a99b70771be5e",
         intel: "35fc7706c0aef69353f3deb39b672c973fd924031dfdb8c70fce84a6c934c9ed"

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
