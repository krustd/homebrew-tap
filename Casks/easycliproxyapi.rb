cask "easycliproxyapi" do
  arch arm: "aarch64", intel: "amd64"

  version "0.3.159"
  sha256 arm:   "155fe1583d2d3ced592c1bac40018a53adb685ccb02df3e1109f54ecda8cea02",
         intel: "0b3b5dba219d6528074cb1e12b2f62d87e402883761b32bcc58ceab2b8e90572"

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
