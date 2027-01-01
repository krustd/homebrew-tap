cask "fanqie-novel-downloader" do
  arch arm: "aarch64", intel: "x64"

  version "2027.1.1-1310-r990"
  sha256 arm:   "0be32c6c14eac5c51e4e45605e6359d25c784410dedec42dbca74c84741bf2b0",
         intel: "34339ce8bd85f6bf26eef10444b4c8acf8d37c4f8360a660205d1eb161196fe8"

  url "https://github.com/POf-L/Fanqie-novel-Downloader/releases/download/unsigned-v#{version}/FanqieNovelDownloader-tauri-darwin-#{arch}.dmg"
  name "Fanqie Novel Downloader"
  desc "Read and download Fanqie novels"
  homepage "https://github.com/POf-L/Fanqie-novel-Downloader"

  app "Fanqie Novel Downloader.app"

  caveats <<~EOS
    This upstream macOS build is not Developer ID signed or notarized.
    On first launch, allow the app in System Settings > Privacy & Security.
  EOS
end
