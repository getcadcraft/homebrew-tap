cask "cadcraft-studio" do
  version "0.14.0"
  sha256 "5057e45a06b0d85eb9f73563d63133a92f0bcf8d7e09dbf2e87dd426ffa4a93d"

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
