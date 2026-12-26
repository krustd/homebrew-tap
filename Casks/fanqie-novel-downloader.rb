cask "fanqie-novel-downloader" do
  arch arm: "aarch64", intel: "x64"

  version "2026.12.26-326-r975"
  sha256 arm:   "7e2e8b3f00125988b4036650da69eedc8ec1d6a9ad965ed4ead2c2896069e51d",
         intel: "5937eb186326d880a0df5f9d04233c44e290d4e795f3fa1c6922cbbd59f86f09"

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
