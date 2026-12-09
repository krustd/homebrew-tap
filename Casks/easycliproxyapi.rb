cask "easycliproxyapi" do
  arch arm: "aarch64", intel: "amd64"

  version "0.3.140"
  sha256 arm:   "ccd742ad67326c660e80f80b15f06f774209dcdd9b28fdd73327179da3a3493e",
         intel: "64ecafbd13b6783717b4c0489214b5d63cba28f1a846f42c43317ba4eafadc70"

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
