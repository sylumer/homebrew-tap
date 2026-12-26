cask "merrow" do
  version "1.1.0"
  sha256 "284b97a340b4fa6dd9120d81b2237329aaaa6fe991bffdf3973fbfb691e86610"

  url "https://github.com/sylumer/merrow-support/releases/download/v#{version}/Merrow.dmg"
  name "Merrow"
  desc "Editor for Mermaid diagrams"
  homepage "https://merrow.thoughtasylum.com/"

  auto_updates true
  depends_on macos: :sonoma

  app "Merrow.app"
  binary "#{appdir}/Merrow.app/Contents/SharedSupport/bin/merrow"

  zap trash: [
    "~/Library/Application Scripts/com.thoughtasylum.merrow.quicklook",
    "~/Library/Application Support/Merrow",
    "~/Library/Caches/com.thoughtasylum.merrow",
    "~/Library/Containers/com.thoughtasylum.merrow.quicklook",
    "~/Library/HTTPStorages/com.thoughtasylum.merrow",
    "~/Library/Preferences/com.thoughtasylum.merrow.plist",
    "~/Library/Saved Application State/com.thoughtasylum.merrow.savedState",
    "~/Library/WebKit/com.thoughtasylum.merrow",
  ]
end
