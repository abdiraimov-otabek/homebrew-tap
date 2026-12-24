cask "halo" do
  version "4.2.0"
  sha256 "f3b315fd58961f07efa4e845078e80c6935cde8f0b83448a80af741c1c7db32f"

  url "https://halo-mac.com/get/Halo-#{version}.dmg"
  name "Halo"
  desc "Dynamic Island for the notch, or any screen"
  homepage "https://halo-mac.com/"

  livecheck do
    url "https://halo-mac.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Halo.app"

  zap trash: [
    "~/Library/Application Support/Halo",
    "~/Library/Caches/com.otabek.halo",
    "~/Library/HTTPStorages/com.otabek.halo",
    "~/Library/Preferences/com.otabek.halo.plist",
  ]

  caveats <<~EOS
    Halo asks for a license key the first time it opens. Buy one at https://halo-mac.com/#buy
  EOS
end
