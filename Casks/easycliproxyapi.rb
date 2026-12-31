cask "easycliproxyapi" do
  arch arm: "aarch64", intel: "amd64"

  version "0.3.166"
  sha256 arm:   "22ccecb0b986a3c730af97574cfbf1d37cc528881c4db39ae4dea1e7d9e017af",
         intel: "619be128550ae0909d95c990f3b07b367dee1afcf270f2b0466999168f117645"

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
