cask "anycue" do
  version "1.0.13,24"
  sha256 "ef481572874b3f0fc7f338dcf9d50b135c335fe5f22f5c3fe8195c364f1c63d3"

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
