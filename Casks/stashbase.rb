cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.22.5"
  sha256 arm: "7d171e052b28a8334bd9d87584fb7e23d7437015df86d32f0ab95b466a0c44dd",
         intel: "fb0c4039c74fad96105324ec022fefc6d115b7a05482e979c8e3abac1432dbf3"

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
