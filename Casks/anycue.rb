cask "anycue" do
  version "1.1.10,35"
  sha256 "91fb6f97def9890f6f1b62ea7089ec083d7b0ac2c698ebf1f0de1c33342c4f7b"

  url "https://anycue.dev/releases/#{version.csv.first}/b#{version.csv.second}/AnyCue-#{version.csv.first}-b#{version.csv.second}.dmg"
  name "AnyCue"
  desc "Native mobile companion for local coding agents"
  homepage "https://anycue.dev/"

  livecheck do
    url "https://anycue.dev/updates/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sonoma

  app "AnyCue.app"

  zap trash: [
    "~/Library/Application Support/AnyCue",
    "~/Library/Caches/dev.anycue.desktop",
    "~/Library/Preferences/dev.anycue.desktop.plist",
  ]
end
