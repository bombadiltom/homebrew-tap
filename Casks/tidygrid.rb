cask "tidygrid" do
  version "1.3"
  sha256 "c84acbc6871f708733ab63e9077d0b0a24dacfa415f72375b8417bf9d97e5798"

  url "https://github.com/bombadiltom/tidygrid/releases/download/v#{version}/TidyGrid-#{version}.zip"
  name "TidyGrid"
  desc "Drag a window onto a pop-up layout icon to snap it into place"
  homepage "https://github.com/bombadiltom/tidygrid"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "TidyGrid.app"

  uninstall quit: "de.idiotentruppe.tidygrid"

  zap trash: [
    "~/Library/Logs/TidyGrid-selftest.log",
    "~/Library/Preferences/app.tidygrid.TidyGrid.plist",
    "~/Library/Preferences/de.idiotentruppe.tidygrid.plist",
  ]
end
