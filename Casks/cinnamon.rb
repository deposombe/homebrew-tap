cask "cinnamon" do
  version "1.0.2"
  sha256 "b73395fffa998aaf309fb9d884741abf836969eb1b8882277f0dc55578909cf0"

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
