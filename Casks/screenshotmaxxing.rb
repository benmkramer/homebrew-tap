cask "screenshotmaxxing" do
  version "2.1.0,16"
  sha256 "dbfc671684f8df250342e413353f4f83367e9796b81c5c621164dbcd5b0045b4"

  url "https://github.com/benmkramer/ScreenshotMaxxing/releases/download/v#{version.csv.first}/ScreenshotMaxxing-#{version.csv.first}.dmg"
  name "ScreenshotMaxxing"
  desc "Menu bar screenshot and screen recording utility"
  homepage "https://github.com/benmkramer/ScreenshotMaxxing"

  livecheck do
    skip "Updated by the ScreenshotMaxxing release workflow with bundle build numbers"
  end

  depends_on arch: [:arm64, :x86_64]
  depends_on macos: :tahoe

  app "ScreenshotMaxxing.app"

  caveats do
    "Requires macOS 26.2 or later. Captures and preferences are preserved on uninstall."
  end
end
