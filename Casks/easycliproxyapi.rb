cask "easycliproxyapi" do
  arch arm: "aarch64", intel: "amd64"

  version "0.3.165"
  sha256 arm:   "99649a05e1685ef45764b68b09d7545b779ce00f5764d0b214c1a9844c111484",
         intel: "96660ba9b8b1ee39065d6ebd0988ec5146f08021c404921ee2a7ee7099f934f5"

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
