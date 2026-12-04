cask "easycliproxyapi" do
  arch arm: "aarch64", intel: "amd64"

  version "0.3.131"
  sha256 arm:   "f83363d6c1915bdeba217b0e40ad089dfc94126c50b617881bd9ff28334dc17d",
         intel: "5a4f95647a6692019e71bc294300acf12bdd686a9bc502f8ac3e60e985cbd7d8"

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
