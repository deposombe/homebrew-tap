cask "cinnamon" do
  version "1.0"
  sha256 "99a6ae609ee9815e439fdfdb34d6293ccb3905caa79cbf91a86534089e4026c7"

  url "https://github.com/deposombe/Cinnamon-releases/releases/download/v#{version}/Cinnamon-#{version}.dmg"
  name "Cinnamon"
  desc "Puts your own GIFs and files where you're typing, by short codes"
  homepage "https://deposombe.com/cinnamon/"

  livecheck do
    url "https://deposombe.com/cinnamon/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Cinnamon.app"

  zap trash: [
    "~/Library/Application Support/Cinnamon",
    "~/Library/Caches/com.deposombe.Cinnamon",
    "~/Library/HTTPStorages/com.deposombe.Cinnamon",
    "~/Library/Preferences/com.deposombe.Cinnamon.plist",
  ]
end
