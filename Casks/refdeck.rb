cask "refdeck" do
  version "1.0.0"
  sha256 "54cbe362c5d0c66d7212b28ef47a068107fb0c1fefadf165244f0d391c9fde49"

  url "https://github.com/sylumer/refdeck-support/releases/download/v#{version}/RefDeck.dmg",
      verified: "github.com/sylumer/refdeck-support/"
  name "RefDeck"
  desc "Menu-bar app that shows Markdown reference cards"
  homepage "https://refdeck.thoughtasylum.com/"

  auto_updates true
  depends_on macos: :sequoia

  app "RefDeck.app"

  zap trash: [
    "~/Library/Application Scripts/com.thoughtasylum.refdeck",
    "~/Library/Containers/com.thoughtasylum.refdeck",
  ]
end
