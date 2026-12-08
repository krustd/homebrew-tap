cask "fanqie-novel-downloader" do
  arch arm: "aarch64", intel: "x64"

  version "2026.12.8-841-r904"
  sha256 arm:   "239705eb053507dc805f1b95673d3bda324bafa97b2c9991c136255d948aec18",
         intel: "fea5bb2bf9303a0c7c339d6dc050f556549f9ab21faa940b015cf9887748773e"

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
