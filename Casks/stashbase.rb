cask "stashbase" do
  arch arm: "arm64", intel: "x64"
  version "2.21.0"
  sha256 arm: "089ef6330f35611bfbd93e2d84adcf2bc3c7da766781e0ac65034ddba1892812",
         intel: "761d3d8a38164fe7502032e714022a6a2d25fd1c0120ee7869687f73d95cca4f"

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
