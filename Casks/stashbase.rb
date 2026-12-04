cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.19.4"
  sha256 arm: "dea5eeb16f7295b97fe7c4670b920ecfa70582e341365135c02e07597021a392",
         intel: "c6e4341ecbef4b1b762cab8001f9fdb1f02e3d2a5e2f8b8772aea51efaac834a"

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
