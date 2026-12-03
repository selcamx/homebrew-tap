cask "enzo" do
  version "2.0.12"
  sha256 "3c10b35b35f182ecade5f9c1f417e184f1f0c73cb997348944bcd15056429082"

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
