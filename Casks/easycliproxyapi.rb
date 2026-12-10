cask "easycliproxyapi" do
  arch arm: "aarch64", intel: "amd64"

  version "0.3.142"
  sha256 arm:   "46f3d0e972022eedc6ae97ee401d01e7f373fe609ccd2645a4b41ab5a56f665a",
         intel: "0dafee2d2a85e213f652fa9a3f626eb8f8cc11286596c6c6b1789855b544375b"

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
