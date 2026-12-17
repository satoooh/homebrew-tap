cask "sutto" do
  version "1.9.1"
  sha256 "1d24db60bd3376ced2f7f37a0a4179265e06aaf1695e9b3b575914eb8a431da1"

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
