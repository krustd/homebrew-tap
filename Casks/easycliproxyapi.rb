cask "easycliproxyapi" do
  arch arm: "aarch64", intel: "amd64"

  version "0.3.139"
  sha256 arm:   "48ae856f4657a6a07c8deed78096dac9e3207abc2f9f6669b093b49464f48dfa",
         intel: "23c745b8e6d346fa1cfadfc4a1fc831d06a26812f32691646022da0ab2444dac"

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
