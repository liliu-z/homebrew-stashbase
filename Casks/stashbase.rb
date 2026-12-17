cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.22.9"
  sha256 arm: "016a153d61263e5162c4034d3cf2d8a65b6c9be9b44c9ddaa422b158e1fd7de1",
         intel: "2d1824777f127e1d937f72b762d7ab9a384572d1ab5a6eb867b54388628f82a0"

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
