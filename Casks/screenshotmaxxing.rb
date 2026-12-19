cask "screenshotmaxxing" do
  version "2.0.10,15"
  sha256 "386b329424787ade965138a615e12617858ed378d0e69b089790ca541fd77b60"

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
