cask "concertodo" do
  version "1.5"
  sha256 "b401def8842d25558caaa1e47bd2c2d228a8c8c69bcf259c1ffef59a8b4931de"

  url "https://github.com/bombadiltom/concertodo-releases/releases/download/v#{version}/ConcerTodo-#{version}.zip"
  name "ConcerTodo"
  desc "Find concerts in your cities and track the ones you want to see"
  homepage "https://www.idiotentruppe.de/apps/concertodo/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "ConcerTodo.app"

  uninstall quit: "de.idiotentruppe.concertodo"

  # Sandboxed, so its data lives in the container, which the Mac App Store
  # version of the same app shares.
  zap trash: [
    "~/Library/Application Scripts/de.idiotentruppe.concertodo",
    "~/Library/Containers/de.idiotentruppe.concertodo",
  ]
end
