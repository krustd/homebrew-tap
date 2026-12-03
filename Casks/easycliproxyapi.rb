cask "easycliproxyapi" do
  arch arm: "aarch64", intel: "amd64"

  version "0.3.128"
  sha256 arm:   "4ad05c6973178ca212025eb23d7422d325af9e58b5c6781bb4442521c8fe8dc1",
         intel: "575046f9576cad991df3993e8ebe87da6cbaba1e60d4793866f42b81d31d325b"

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
