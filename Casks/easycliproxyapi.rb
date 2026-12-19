cask "easycliproxyapi" do
  arch arm: "aarch64", intel: "amd64"

  version "0.3.156"
  sha256 arm:   "8e5ef9809073c687cfce071ced564cd5d2c9e83cf1e59225bc1afccb72d53eb2",
         intel: "323e0691b59f7d66690c0bcee2b63e58818b7cbbb0cabc1d827bf2cb0f0c602a"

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
