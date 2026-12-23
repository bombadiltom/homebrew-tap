cask "simplecommander" do
  version "1.0.3"
  sha256 "c4f8f48645bcd3dd99802ed768f51897966182f6aca1ef2ed959e259e118f9ed"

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
