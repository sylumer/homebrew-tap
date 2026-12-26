cask "merrow" do
  version "1.0.0"
  sha256 "baf4e7e856040e4ff9c54e965627c8271100c9bd8bf63d8314ad0cecb3924d39"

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
