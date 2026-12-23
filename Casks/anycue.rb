cask "anycue" do
  version "1.0.10,21"
  sha256 "cc1cc851b231ab3a4edf5032dcd7a148846b72bf983eaf34960e8e728acd533a"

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
