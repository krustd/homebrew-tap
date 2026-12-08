cask "easycliproxyapi" do
  arch arm: "aarch64", intel: "amd64"

  version "0.3.135"
  sha256 arm:   "6a849f9e01b2cbb798ca06a3bf55e86886f0b3e64f7748937777f86ab62d5358",
         intel: "d0b2d13b229821328a5682a026d5f9f80c6ae12aa4f41a1ab299e7100e7117cd"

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
