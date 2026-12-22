cask "easycliproxyapi" do
  arch arm: "aarch64", intel: "amd64"

  version "0.3.158"
  sha256 arm:   "3abe7631830a7487ad03087f49591d8a94c0ab4e46857e6718e98d49062175e4",
         intel: "a331144325dc478968e9e884e1268134f8e65e83ad6492aaec70f95bad47a4e5"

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
