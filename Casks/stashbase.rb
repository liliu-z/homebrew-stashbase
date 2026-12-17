cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.22.8"
  sha256 arm: "11f57da9f14c61b7259684cfb195790efac3ad09906ba139e589b7a5afb7ade5",
         intel: "84dd204d0d30a29d7a23a0f435e1ae16d9e386d8950de8f973dfc4c6c2727345"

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
