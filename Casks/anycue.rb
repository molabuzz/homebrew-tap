cask "anycue" do
  version "1.0.8,19"
  sha256 "12142759884b2e483feadbfb7652f9024c39d3a9559deead9b7da534083882a7"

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
