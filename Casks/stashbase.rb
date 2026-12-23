cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.22.21"
  sha256 arm: "07ebf0957c43050eb97e210041752bf40e2327a8a1ca3aae1712a918b93e6593",
         intel: "cf90a09193382664426374d5eb8dc1c72ea99525fc77388805749707456b5a88"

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
