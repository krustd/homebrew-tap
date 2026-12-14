cask "easycliproxyapi" do
  arch arm: "aarch64", intel: "amd64"

  version "0.3.147"
  sha256 arm:   "e8af86b5aaacd6781f315064898050aab776601a2963c182e3c73fd46a42f8f6",
         intel: "a75a896723724da7024a82b84716a78913be8319a0bc61fd7995d0d985df7d41"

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
