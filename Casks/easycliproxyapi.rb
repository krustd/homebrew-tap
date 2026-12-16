cask "easycliproxyapi" do
  arch arm: "aarch64", intel: "amd64"

  version "0.3.150"
  sha256 arm:   "abb5399ccad5ac5fa8aa274c4b4dfe864f85a73a51030cca97234a983fd10b46",
         intel: "86272c2f621fda5ec2380d94167a2e4a528a6aa89e220bf2edc8d8c4d2a57d23"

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
