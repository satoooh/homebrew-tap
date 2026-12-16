cask "sutto" do
  version "1.7.1"
  sha256 "5938a74be1fb5d01a81617b9420386d85fc0061d77ad5784dbb6b3e153a3cb14"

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
