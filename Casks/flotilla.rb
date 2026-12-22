cask "flotilla" do
  version "0.3.6"
  sha256 "d6c39619606cfd41216133f3c65d1722de5f82c0d00a08034a20e39670748b36"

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
