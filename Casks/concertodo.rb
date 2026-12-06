cask "concertodo" do
  version "1.6"
  sha256 "efeba42ea2d7b4cbd49dd7f5a356577a6fbfc73a21fccc6268b3a2989a9badfa"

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
