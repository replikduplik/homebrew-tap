cask "tokenglass" do
  version "0.9.1"
  sha256 "fcc4945b62cfd0d7e46812bf39495aaff5331dbaaf3ce2cd44b79b59f6b1d9f8"

  url "https://github.com/replikduplik/tokenglass/releases/download/v#{version}/Tokenglass-#{version}.dmg"
  name "Tokenglass"
  desc "Menu bar app that shows Claude Code usage"
  homepage "https://github.com/replikduplik/tokenglass"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Tokenglass.app"

  uninstall quit: "com.cagdassahin.Tokenglass"

  zap trash: [
    "~/Library/Application Support/Tokenglass",
    "~/Library/Caches/com.cagdassahin.Tokenglass",
    "~/Library/HTTPStorages/com.cagdassahin.Tokenglass",
    "~/Library/HTTPStorages/com.cagdassahin.Tokenglass.binarycookies",
    "~/Library/Preferences/com.cagdassahin.Tokenglass.plist",
  ]
end
