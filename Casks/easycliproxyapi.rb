cask "easycliproxyapi" do
  arch arm: "aarch64", intel: "amd64"

  version "0.3.162"
  sha256 arm:   "cc82cead59d8f10672a6ff418ef680400bc1aedf694f55f7134e97bd15f6259a",
         intel: "5ce9bed417f31c712155e2e10bbf8abd79ef9199539e997c7e612149cbf9c299"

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
