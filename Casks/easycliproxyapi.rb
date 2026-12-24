cask "easycliproxyapi" do
  arch arm: "aarch64", intel: "amd64"

  version "0.3.161"
  sha256 arm:   "87998548811c30897814d85d7fa89b4f6b88a4245832c0e9888ae8eb2f192c06",
         intel: "d457e748c72f87254b7e195d896acbd70a1f7ec0ab801a67b1c3b4768d1e6542"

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
