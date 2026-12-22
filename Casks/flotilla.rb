cask "flotilla" do
  version "0.3.4"
  sha256 "17113f2765ea4127a6bd3adbee5eeef00110190dfea49a318eb591e0860ecc7f"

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
