cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.20.1"
  sha256 arm: "3784754e2a01bb1e05b4770bda3a2a2115e9ff83e680913ed1c6213dca78acc0",
         intel: "f1e704e7716ca73094a1fea4d6b89170484d58b93fd143886c7a941e8a69b119"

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
