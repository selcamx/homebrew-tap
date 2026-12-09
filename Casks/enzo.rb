cask "enzo" do
  version "2.0.14"
  sha256 "b283ce1c0761411b2ad953b88b57a536d7e8fe49be19b77b7a4edf4e709a784e"

  url "https://github.com/selcamx/enzo/releases/download/v#{version}/Enzo-#{version}.dmg"
  name "Enzo"
  desc "Fast on-device dictation, bot-free meeting notes, and private AI assistant"
  homepage "https://tryenzo.ai/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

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
