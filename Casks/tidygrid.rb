cask "tidygrid" do
  version "1.4"
  sha256 "b27d5ed7dec146c680adceb1df66938fe13dc0875d9f5b86f4cb457c97b3d4d6"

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
