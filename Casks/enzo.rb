cask "enzo" do
  version "2.0.11"
  sha256 "44e3e4956cb681e7247cdd9219af5c14f96a10cec4cc03904a86f53465c40242"

  url "https://github.com/selcamx/enzo/releases/download/v#{version}/Enzo-#{version}.dmg",
      verified: "github.com/selcamx/enzo/"
  name "Enzo"
  desc "Fast on-device dictation, bot-free meeting notes, and private AI assistant"
  homepage "https://tryenzo.ai/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "Enzo.app"

  uninstall quit: "selcamx.enzo"

  zap trash: [
    "~/Library/Application Support/Enzo",
    "~/Library/Application Support/Enzo Accounts",
    "~/Library/Caches/selcamx.enzo",
    "~/Library/HTTPStorages/selcamx.enzo",
    "~/Library/Preferences/selcamx.enzo.plist",
    "~/Library/Saved Application State/selcamx.enzo.savedState",
  ]
end
