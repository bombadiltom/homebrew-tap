cask "simplecleaner" do
  version "1.1"
  sha256 "303f384712ef9e180890fe63eb9336087c54d089a2f809042a53f4343f2feb81"

  url "https://github.com/bombadiltom/simplecleaner-releases/releases/download/v#{version}/SimpleCleaner-#{version}.zip"
  name "SimpleCleaner"
  desc "Find and clean caches, logs and the Trash"
  homepage "https://www.idiotentruppe.de/apps/simplecleaner/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "SimpleCleaner.app"

  uninstall quit: "de.idiotentruppe.simplecleaner"

  zap trash: [
    "~/Library/Caches/de.idiotentruppe.simplecleaner",
    "~/Library/Preferences/de.idiotentruppe.simplecleaner.plist",
    "~/Library/Saved Application State/de.idiotentruppe.simplecleaner.savedState",
  ]
end
