cask "fanqie-novel-downloader" do
  arch arm: "aarch64", intel: "x64"

  version "2026.12.17-1020-r930"
  sha256 arm:   "67af427cba66b34863d3ffea6b289db2a93b3027423b4976aa14c5093bcb8320",
         intel: "5f9367d99feb49b988d185864f5f838c54d1da415206006e912f321449cf0040"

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
