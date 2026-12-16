cask "sutto" do
  version "1.8.0"
  sha256 "860dd389cc2126fbfd9f14345111eb81c5be9353d7d9192b4fd3616f9b2e8078"

  url "https://github.com/satoooh/sutto/releases/download/v#{version}/Sutto-#{version}-arm64.zip"
  name "Sutto"
  desc "Plain-text and Markdown editor for Apple Silicon Macs"
  homepage "https://github.com/satoooh/sutto"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Sutto.app"
  binary "#{appdir}/Sutto.app/Contents/Resources/sutto-cli", target: "sutto"

  zap trash: [
    "~/Library/Application Support/Sutto",
    "~/Library/Preferences/io.github.satoooh.Sutto.plist",
    "~/Library/Caches/io.github.satoooh.Sutto",
  ]
end
