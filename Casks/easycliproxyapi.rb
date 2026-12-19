cask "easycliproxyapi" do
  arch arm: "aarch64", intel: "amd64"

  version "0.3.155"
  sha256 arm:   "e5c0ae9113fc61e98acdc5c6170672b05ed11b524e8ae91a16afa0123eb7b07d",
         intel: "8f53f0b0b7e46fa6d4e27a49613a2ee6b2633d4be35418475ec9be526c3019d1"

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
