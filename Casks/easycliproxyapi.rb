cask "easycliproxyapi" do
  arch arm: "aarch64", intel: "amd64"

  version "0.3.157"
  sha256 arm:   "c5492a48520d1d6bda7eb09a4441869d6e213e6ae650ea49baf18512fe39f4d7",
         intel: "0f41a1847910ff077013a22633a58680e8b806c433ee28d94733d3ebb0a2dd63"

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
