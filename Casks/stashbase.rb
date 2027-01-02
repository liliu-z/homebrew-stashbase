cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.22.35"
  sha256 arm: "4f7bbea1dffe971d0ec7f851eb2833e8933e8cf52994d13a470e0ea0e10693db",
         intel: "03d6eaa91b065691948c1da42449ced7db74a668ef20bdaf4663a58051dc51da"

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
