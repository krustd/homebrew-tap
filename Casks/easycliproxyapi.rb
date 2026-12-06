cask "easycliproxyapi" do
  arch arm: "aarch64", intel: "amd64"

  version "0.3.134"
  sha256 arm:   "d182a51024b9576e2f8eb77f4302d223adff9cb90797e76798757eccd58de625",
         intel: "a6583645992ccc21e1a59b9d4b9660ff09ec34482214b9fe1526c48d05d65ea0"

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
