cask "easycliproxyapi" do
  arch arm: "aarch64", intel: "amd64"

  version "0.3.122"
  sha256 arm:   "92cef83a358c5bc3d7e8a30f1d5f7710cd35bf04970e25facfb4abc24b85f7ce",
         intel: "d3b033c12613efa99630b2b195ae31aee54e789117eeec40d8ea6cf0a44abbee"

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
