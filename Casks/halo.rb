cask "halo" do
  version "4.3.0"
  sha256 "471eb27901ac1148e76d872aef44a932262d6a5bb804b3248f2e925857ed8c9a"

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
