cask "flotilla" do
  version "0.3.5"
  sha256 "a106c2113d2701f723cc265d5df85866a0c8eef28aa92a737080172a03950c91"

  url "https://flotilla.wckd.gg/download/Flotilla-#{version}.dmg"
  name "Flotilla"
  desc "Run Claude Code agents across all your repos"
  homepage "https://flotilla.wckd.gg/"

  livecheck do
    url "https://flotilla.wckd.gg/api/latest"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Flotilla.app"

  zap trash: [
    "~/.flotilla",
    "~/Library/Application Support/Flotilla",
    "~/Library/Preferences/dev.flotilla.app.plist",
  ]
end
