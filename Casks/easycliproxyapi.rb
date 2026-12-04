cask "easycliproxyapi" do
  arch arm: "aarch64", intel: "amd64"

  version "0.3.130"
  sha256 arm:   "483b5431da31b95ffeb4160369ba25a96778e88e3ec30a52236227bfc3608104",
         intel: "5c050742b47a36b947bca5adbfda57a5c6030b2106fb2eac6fd95c9c3dc50e3f"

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
