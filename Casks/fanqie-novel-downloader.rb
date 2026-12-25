cask "fanqie-novel-downloader" do
  arch arm: "aarch64", intel: "x64"

  version "2026.12.25-1407-r971"
  sha256 arm:   "2e95bbf371861bc2e9891278c641030eaa97e6cd63d5b4a50aed55ec4a9e639a",
         intel: "3e5d6822b3bcde74a2cbb7d3a932e02d8b8e09ea5ec5742e3cf1d6d7aa55fb66"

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
