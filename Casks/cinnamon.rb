cask "cinnamon" do
  version "1.0.1"
  sha256 "4804729e4e93d06801a9156867ce613e93a84cc050a42348984af6755f3748ce"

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
