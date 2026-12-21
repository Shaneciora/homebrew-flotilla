cask "flotilla" do
  version "0.2.4"
  sha256 "dfd595e24f2b8e601193b9d380366667fb99d1a8f68409e6391818a40d5c5945"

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
