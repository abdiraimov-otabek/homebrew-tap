cask "halo" do
  version "4.3.1"
  sha256 "a1a215bcd107e7ba304c35e1b9f7aa1344eeef0dcf8b79e6e33f383cf01cf354"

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
