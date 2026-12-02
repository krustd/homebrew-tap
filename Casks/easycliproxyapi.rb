cask "easycliproxyapi" do
  arch arm: "aarch64", intel: "amd64"

  version "0.3.125"
  sha256 arm:   "613d9ff841610f59018f4fd3721ceed30b0d42e889bcd00a72de30d402c10c99",
         intel: "d6d1263a81da17c97a84abc4093c5bb369f73d615b66270e7455e52035d99e83"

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
