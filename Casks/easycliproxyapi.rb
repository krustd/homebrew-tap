cask "easycliproxyapi" do
  arch arm: "aarch64", intel: "amd64"

  version "0.3.163"
  sha256 arm:   "91e5a305a10ab90c818c9f9108fca3998277891b1f271e5641a6ee5559112b7f",
         intel: "fd06053bf8de4ba16c33ab50f0ab7e562c529f6e40d14458c58f80db45c4d5b8"

  url "https://github.com/router-for-me/EasyCLIProxyAPI/releases/download/v#{version}/EasyCLIProxyAPI-v#{version}-Darwin-#{arch}.dmg"
  name "EasyCLIProxyAPI"
  desc "Desktop GUI for CLIProxyAPI and AI-agent configuration"
  homepage "https://github.com/router-for-me/EasyCLIProxyAPI"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "EasyCLIProxyAPI.app"
end
