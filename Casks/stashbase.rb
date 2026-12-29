cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.22.26"
  sha256 arm: "3fa2f4559dee0ecf29a16e038b85c90ac752256d75751fc8fb1ac25bbc1ebf2d",
         intel: "c70eb99fec8066f7afa6c3cf43b7357b4271a1cc3bb549477572846e354558e8"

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
