cask "glance" do
  version "1.0.0"
  sha256 "PLACEHOLDER_SHA256"

  url "https://github.com/dongeui/Glance/releases/download/v#{version}/Glance-#{version}.dmg"
  name "Glance"
  desc "macOS menu bar app that tracks active app usage time and generates share cards"
  homepage "https://oovelo.com/glance"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "Glance.app"

  zap trash: [
    "~/Library/Application Support/Glance",
    "~/Library/Caches/com.oovelo.glance",
    "~/Library/LaunchAgents/com.oovelo.glance.plist",
    "~/Library/Preferences/com.oovelo.glance.plist",
    "~/Library/Saved Application State/com.oovelo.glance.savedState",
  ]
end
