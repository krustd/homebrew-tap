cask "easycliproxyapi" do
  arch arm: "aarch64", intel: "amd64"

  version "0.3.144"
  sha256 arm:   "fcd60927ce29a219fb28d94b337dce8d175462085d267baa68e28cd27bbbb007",
         intel: "41c87aab391e858143ed7251625c6cd1d904adec332881fe95bc4987cfb4d1cc"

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
