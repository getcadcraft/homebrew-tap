cask "cadcraft-studio" do
  version "0.14.2"
  sha256 "a31a7468534255e11e846340bc361852fa4e4ce7910c5cddff5b2193ceac41dd"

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
