cask "sentinel" do
  version "1.1.0"
  sha256 "312421bacb02b5a810e170b070305a11d6b2b6f6c6355c5ce7c1d6caa42d251c"

  url "https://sentinel.thoughtasylum.com/downloads/v#{version}/Sentinel.dmg"
  name "Sentinel"
  desc "Menu-bar app for running and monitoring long-lived scripts"
  homepage "https://sentinel.thoughtasylum.com"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Sentinel.app"

  zap trash: [
    "~/Library/Application Support/Sentinel",
    "~/Library/Preferences/com.thoughtasylum.sentinel.plist",
  ]
end
