cask "easycliproxyapi" do
  arch arm: "aarch64", intel: "amd64"

  version "0.3.133"
  sha256 arm:   "9ba306a8d87bcbef414b056832335e1945cd21cf8bb73bf67bde849f70922618",
         intel: "69359efd60a77b6f875e269a1762ff866da26fc47313ef321b3ea2365c9bef52"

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
