cask "halo" do
  version "4.1.2"
  sha256 "adfc3f60097dff43ba2fbd92ab6b9c77b32cc37cee438cd1cec55d76bb57eb77"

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
    Halo is not notarized yet: the first time, open it, then click Open Anyway in
    System Settings > Privacy & Security.
  EOS
end
