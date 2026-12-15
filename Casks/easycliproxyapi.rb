cask "easycliproxyapi" do
  arch arm: "aarch64", intel: "amd64"

  version "0.3.149"
  sha256 arm:   "536fa78b770be0c318a2126a7d4a5464faf62faa352cb7efa90b8aed2cb266e3",
         intel: "4fe28b0154c15e35ba87cf4d5453b6513f4a173e4a915f75e8fed120d6838858"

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
