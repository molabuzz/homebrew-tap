cask "anycue" do
  version "1.1.0,25"
  sha256 "e9f0ae02a4da183049a1d4751d96d966c115d35ea7333c0477872a4b57570637"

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
