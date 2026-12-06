cask "enzo" do
  version "2.0.13"
  sha256 "62753bb8cffecedd3b31bc07035b1802c644e239c0731f7a86894ac56c9c4e84"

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
