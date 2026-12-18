cask "cadcraft-studio" do
  version "0.15.1"
  sha256 "71fbcfe5baabc86dd519c86c6093391573956c7540e52e749df84ab024f8f54c"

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
