cask "sutto" do
  version "1.7.0"
  sha256 "1970dd03423179373c1a26f98605caf6de6a5363bd27b0c7e387c8b02d9a12ca"

  url "https://github.com/satoooh/sutto/releases/download/v#{version}/Sutto-#{version}-arm64.zip"
  name "Sutto"
  desc "Plain-text and Markdown editor for Apple Silicon Macs"
  homepage "https://github.com/satoooh/sutto"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Sutto.app"
  binary "#{appdir}/Sutto.app/Contents/Resources/sutto-cli", target: "sutto"

  zap trash: [
    "~/Library/Application Support/Sutto",
    "~/Library/Preferences/io.github.satoooh.Sutto.plist",
    "~/Library/Caches/io.github.satoooh.Sutto",
  ]
end
