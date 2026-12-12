cask "easycliproxyapi" do
  arch arm: "aarch64", intel: "amd64"

  version "0.3.145"
  sha256 arm:   "3ba990cd59baad4dca76cd846fc97af7aedfc448443dddc4ab57862299cf9451",
         intel: "3b73f01120d878285008ca48f1d1d35575a22d52885dc1f2b00d868bb5e23d14"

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
