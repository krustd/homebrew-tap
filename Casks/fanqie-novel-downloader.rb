cask "fanqie-novel-downloader" do
  arch arm: "aarch64", intel: "x64"

  version "2026.12.20-907-r944"
  sha256 arm:   "bb72cf0a57013757a6b615caa74a8d08a9ed228157525c1d92b77331a739a840",
         intel: "50f71260c0ccb7c1bf9831b651ee9b35493c462078fb38e25bf80ce3d43b5937"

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
