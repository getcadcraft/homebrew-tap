cask "cadcraft-studio" do
  version "0.11.0"
  sha256 "287c61d3034ee803b29e80da236d4c710806054e0e03897138ad0c16b7142aa7"

  url "https://cdn.getcadcraft.com/downloads/#{version}/CadCraft-Studio-#{version}.dmg"
  name "CadCraft Studio"
  desc "Eight CAD and BIM apps in one desktop install"
  homepage "https://getcadcraft.com/studio"

  livecheck do
    url "https://getcadcraft.com/download?os=macos"
    regex(/CadCraft-Studio-(\d+(?:\.\d+)+)\.dmg/i)
  end

  auto_updates true
  depends_on macos: :ventura

  app "CadCraft Studio.app"

  zap trash: [
    "~/Library/Application Support/com.getcadcraft.studio",
    "~/Library/Caches/com.getcadcraft.studio",
    "~/Library/Preferences/com.getcadcraft.studio.plist",
    "~/Library/WebKit/com.getcadcraft.studio",
  ]
end
