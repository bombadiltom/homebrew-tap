cask "simplecleaner" do
  version "1.0"
  sha256 "747b5feee3e87112a97548cb029327752d5081c2908272bf663a06d7807e7153"

  url "https://github.com/bombadiltom/simplecleaner-releases/releases/download/v#{version}/SimpleCleaner-#{version}.zip"
  name "SimpleCleaner"
  desc "Find and clean caches, logs and the Trash"
  homepage "https://www.idiotentruppe.de/apps/simplecleaner/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "SimpleCleaner.app"

  uninstall quit: "de.idiotentruppe.simplecleaner"

  zap trash: [
    "~/Library/Caches/de.idiotentruppe.simplecleaner",
    "~/Library/Preferences/de.idiotentruppe.simplecleaner.plist",
    "~/Library/Saved Application State/de.idiotentruppe.simplecleaner.savedState",
  ]
end
