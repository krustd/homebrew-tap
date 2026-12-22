cask "fanqie-novel-downloader" do
  arch arm: "aarch64", intel: "x64"

  version "2026.12.21-1618-r950"
  sha256 arm:   "a70834ac8b25b534052e9fe319ed5dcf0eb1ade7f6dc715ad8e9e1047e79cad9",
         intel: "9d1a2ae2cfbd0fae219fcf638b792639ea25ab978d0b9de83db5525fdb7717f3"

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
