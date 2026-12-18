cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.22.13"
  sha256 arm: "9f4093c8a7a35c424bb10d40cfc9ad9010f175ead10ea60a59b97652b4fa86c7",
         intel: "ebc1c1feb9c8e69cf7ed006271c299aabccc49292016fa2ff708e4e589bbda65"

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
