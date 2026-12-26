cask "merrow" do
  version "1.0.1"
  sha256 "0381dc989f3b8f451cb8abf0be21769cb364cd5e8db8ac4cc1a19b69d3bf4540"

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
