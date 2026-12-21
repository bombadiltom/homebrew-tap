cask "simplecommander" do
  version "1.0.0"
  sha256 "e6cc79783070f503718a85c245b6a8c3287117b25e8e015e700c9d27efb7ff08"

  url "https://github.com/bombadiltom/simplecommander/releases/download/simplecommander-#{version}/SimpleCommander-#{version}.dmg"
  name "SimpleCommander"
  desc "Dual-pane file manager in the tradition of Norton and Total Commander"
  homepage "https://www.idiotentruppe.de/apps/simplecommander/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "SimpleCommander.app"

  uninstall launchctl: "io.github.bombadiltom.SimpleCommander.PrivilegedIOHelper",
            quit:      "io.github.bombadiltom.SimpleCommander",
            delete:    [
              "/Library/LaunchDaemons/io.github.bombadiltom.SimpleCommander.PrivilegedIOHelper.plist",
              "/Library/PrivilegedHelperTools/io.github.bombadiltom.SimpleCommander.PrivilegedIOHelper",
            ]

  zap trash: [
    "~/Library/Application Support/SimpleCommander",
    "~/Library/Caches/io.github.bombadiltom.SimpleCommander",
    "~/Library/HTTPStorages/io.github.bombadiltom.SimpleCommander",
    "~/Library/Preferences/io.github.bombadiltom.SimpleCommander.plist",
    "~/Library/Saved Application State/io.github.bombadiltom.SimpleCommander.savedState",
  ]
end
