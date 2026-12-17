cask "sutto" do
  version "1.9.2"
  sha256 "648d1c04c3df7f88f32afeaaeb4804d7eca327e2c496a7850a5c8e438cf37aa0"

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
