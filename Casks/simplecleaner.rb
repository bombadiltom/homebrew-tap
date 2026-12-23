cask "simplecleaner" do
  version "1.2"
  sha256 "068dd25e353c9623db7d7112f3f6d1e8d99919187550683e3c12f35955d3764b"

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
